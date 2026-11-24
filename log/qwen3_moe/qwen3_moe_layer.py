# -*- coding: utf-8 -*-
"""
Qwen3-MoE (Qwen3-30B-A3B) 单层架构复刻 —— 用于导出 HLO / 优化后 HLO / LLVM IR
================================================================================

架构严格对齐 Qwen3-MoE-30B-A3B 的 decoder layer:
  x -> RMSNorm -> QKV投影 -> QK-Norm -> RoPE -> GQA(32Q头/4KV头) -> 因果注意力
    -> O投影 -> 残差
  -> RMSNorm -> Router(top-8/128专家) -> 动态gather专家权重 -> 8路SwiGLU专家
    -> 门控加权求和 -> 残差

与官方 Qwen3-MoE-30B-A3B 的对应关系:
  num_layers       48      (此处只复刻 1 层: 48 层结构完全相同, 只需研究一层)
  hidden_size      2048
  num_heads        32, num_kv_heads 4  (GQA, KV 头复制 8 份)
  head_dim         64
  routed_experts   128, top_k 8, expert_intermediate 768
  vocab_size       151936 (单层不需要 embedding, 仅全模型用到)
  rope_theta       1e6, max_position 40960

用法:
  1) 直接运行 (导出编译前 HLO 文本 + 触发 XLA_FLAGS dump):
       XLA_FLAGS="--xla_dump_to=./hlo --xla_dump_hlo_as_text" \
         /home/xianghonghui/xla/xla_venv/bin/python qwen3_moe_layer.py
     dump 产物:
       *.before_optimizations.txt   编译前 HLO
       *.cpu_after_optimizations.txt 优化后 HLO
       *.ir-with-opt.ll             LLVM IR (x86 host 目标; 你的 fork 会重新编 aarch64)
  2) 调整形状: 改下方 SEQ / BATCH / EXPERT 配置即可
  3) 全模型 48 层: 用 lax.scan 包住 layer 函数 (见文件末尾注释),
     HLO 中会以 while 循环体形式只出现一份 layer, 而不是 48 份复制
"""

import os
import jax
import jax.numpy as jnp
from jax import lax

# ============================== 配置 ==============================
BATCH, SEQ = 1, 64            # batch=1, 序列 64 (可改大)
HIDDEN = 2048                 # Qwen3-30B-A3B: 2048
HEADS, KV_HEADS = 32, 4       # GQA: 32 个 Q 头 / 4 个 KV 头
HEAD_DIM = 64                 # 2048 = 32 * 64
EXPERTS, TOP_K = 128, 8       # 128 路由专家, 每 token 激活 8 个
EXPERT_INTER = 768            # 专家内部 SwiGLU 中间维度
ROPE_THETA = 1e6              # Qwen3 RoPE base
EPS = 1e-6

OUTDIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "hlo")

# ============================== 子模块 ==============================

def rms_norm(x, w):
    """RMSNorm: x / sqrt(mean(x^2)+eps) * w  (w 形状为最后一维)"""
    ms = jnp.mean(jnp.square(x.astype(jnp.float32)), axis=-1, keepdims=True)
    return (x * jax.lax.rsqrt(ms + EPS)).astype(x.dtype) * w

def rope(qk):
    """RoPE: 对 [B,T,heads,head_dim] 的 Q/K 做旋转位置编码 (theta=1e6, Qwen3 用 Qwen3RoPE)"""
    T, hd = qk.shape[1], qk.shape[-1]
    half = hd // 2
    freqs = 1.0 / (ROPE_THETA ** (jnp.arange(half, dtype=jnp.float32) / half))
    ang = jnp.arange(T, dtype=jnp.float32)[:, None] * freqs[None, :]   # [T, half]
    cos, sin = jnp.cos(ang), jnp.sin(ang)
    cos = cos[None, :, None, :]          # [1, T, 1, half] 广播到 [B,T,heads,half]
    sin = sin[None, :, None, :]
    x1, x2 = qk[..., :half], qk[..., half:]
    return jnp.concatenate([x1 * cos - x2 * sin, x1 * sin + x2 * cos], axis=-1)

def gqa_attention(q, k, v):
    """GQA: KV 头复制到 Q 头数, 因果 masked 缩放点积注意力"""
    q = q.reshape(BATCH, SEQ, HEADS, HEAD_DIM).transpose(0, 2, 1, 3)     # [B,Hq,T,d]
    k = k.reshape(BATCH, SEQ, KV_HEADS, HEAD_DIM).transpose(0, 2, 1, 3)
    v = v.reshape(BATCH, SEQ, KV_HEADS, HEAD_DIM).transpose(0, 2, 1, 3)
    k = jnp.repeat(k, HEADS // KV_HEADS, axis=1)                        # GQA 复制
    v = jnp.repeat(v, HEADS // KV_HEADS, axis=1)
    scores = jnp.einsum("bhTd,bhtd->bhTt", q, k) / jnp.sqrt(HEAD_DIM)   # QK^T / sqrt(d)
    mask = jnp.tril(jnp.ones((SEQ, SEQ), bool))                         # 因果掩码
    scores = jnp.where(mask, scores, -1e10)
    attn = jax.nn.softmax(scores, axis=-1)
    out = jnp.einsum("bhTt,bhtd->bhTd", attn, v)                        # xV
    return out.transpose(0, 2, 1, 3).reshape(BATCH, SEQ, HIDDEN)

def swiglu_expert(h, w_gate, w_up, w_down):
    """专家 = SwiGLU: down( silu(h·Wg) ⊙ (h·Wu) )"""
    gate = jnp.einsum("bth,bthe->bte", h, w_gate)
    up = jnp.einsum("bth,bthe->bte", h, w_up)
    act = jax.nn.silu(gate) * up
    return jnp.einsum("bte,bteh->bth", act, w_down)

# ============================== 单层 ==============================

def qwen3_moe_layer(x, params):
    """Qwen3-MoE decoder layer: attention 子块 + MoE 子块, 全程残差流"""
    # ---- ① Attention 子块 ----
    h = rms_norm(x, params["attn_norm_w"])
    qkv = h @ params["qkv_w"]                                  # [B,T, H + 2*KV_HEADS*HEAD_DIM]
    q, k, v = jnp.split(qkv, [HIDDEN, HIDDEN + KV_HEADS * HEAD_DIM], axis=-1)
    q = q.reshape(BATCH, SEQ, HEADS, HEAD_DIM)
    k = k.reshape(BATCH, SEQ, KV_HEADS, HEAD_DIM)
    v = v.reshape(BATCH, SEQ, KV_HEADS, HEAD_DIM)
    # QK-Norm: Qwen3 对 Q/K 再各做一次 RMSNorm (沿 head_dim, 权重按头区分)
    q = rms_norm(q, params["q_norm_w"].reshape(1, 1, HEADS, HEAD_DIM))
    k = rms_norm(k, params["k_norm_w"].reshape(1, 1, KV_HEADS, HEAD_DIM))
    q, k = rope(q), rope(k)                                             # RoPE
    attn_out = gqa_attention(q, k, v)
    x = x + attn_out @ params["o_w"]                                    # 残差

    # ---- ② MoE 子块 (Router + top-8 + 动态 gather 专家 + 加权求和) ----
    h = rms_norm(x, params["post_norm_w"])
    logits = h @ params["router_w"]                                     # [B,T,128]
    top_vals, top_idx = lax.top_k(logits, TOP_K)                        # top-8
    gate_w = jax.nn.softmax(top_vals.astype(jnp.float32), axis=-1)
    gate_w = (gate_w / gate_w.sum(-1, keepdims=True)).astype(x.dtype)   # 归一化门控权重

    out = jnp.zeros_like(x)
    for i in range(TOP_K):                                              # 8 个激活专家
        e = top_idx[..., i]                                             # [B,T] 动态专家号
        w_gate = jnp.take(params["exp_gate_w"], e, axis=0)              # gather -> HLO gather
        w_up   = jnp.take(params["exp_up_w"],   e, axis=0)
        w_down = jnp.take(params["exp_down_w"], e, axis=0)
        out += gate_w[..., i, None] * swiglu_expert(h, w_gate, w_up, w_down)
    return x + out                                                      # 残差

# ============================== 参数初始化 ==============================

def init_params(key):
    ks = jax.random.split(key, 8)
    r = jax.random.normal
    return {
        "attn_norm_w": jnp.ones(HIDDEN),
        # GQA: QKV 投影输出 = H(Q) + 2 * KV_HEADS*HEAD_DIM (K,V), 非均分 3H
        "qkv_w":       r(ks[0], (HIDDEN, HIDDEN + 2 * KV_HEADS * HEAD_DIM), jnp.float32) * 0.02,
        "q_norm_w":    jnp.ones((HEADS, HEAD_DIM)),
        "k_norm_w":    jnp.ones((KV_HEADS, HEAD_DIM)),
        "o_w":         r(ks[1], (HIDDEN, HIDDEN), jnp.float32) * 0.02,
        "post_norm_w": jnp.ones(HIDDEN),
        "router_w":    r(ks[2], (HIDDEN, EXPERTS), jnp.float32) * 0.02,
        # 128 个专家各 3 个矩阵 (第一维=专家号, 供 dynamic_index_in_dim 按 token 动态取)
        "exp_gate_w":  r(ks[3], (EXPERTS, HIDDEN, EXPERT_INTER), jnp.float32) * 0.02,
        "exp_up_w":    r(ks[4], (EXPERTS, HIDDEN, EXPERT_INTER), jnp.float32) * 0.02,
        "exp_down_w":  r(ks[5], (EXPERTS, EXPERT_INTER, HIDDEN), jnp.float32) * 0.02,
    }

# ============================== 导出 ==============================

if __name__ == "__main__":
    os.makedirs(OUTDIR, exist_ok=True)
    params = init_params(jax.random.key(0))
    x = jnp.ones((BATCH, SEQ, HIDDEN), jnp.float32)

    fn = jax.jit(qwen3_moe_layer)
    lowered = fn.lower(x, params)

    # 1) 编译前 HLO 文本
    hlo_text = lowered.compiler_ir("hlo").as_hlo_text()
    with open(os.path.join(OUTDIR, "qwen3_moe_layer.before_optimizations.txt"), "w") as f:
        f.write(hlo_text)
    print(f"[OK] 编译前 HLO 已写入 hlo/qwen3_moe_layer.before_optimizations.txt "
          f"({len(hlo_text.splitlines())} 行)")

    # 2) 实际编译执行一次, 触发 XLA_FLAGS dump (优化后 HLO + LLVM IR)
    y = fn(x, params)
    print(f"[OK] 编译执行完成, 输出形状: {y.shape}, 输出均值: {float(y.mean()):.6f}")
    print("[OK] 若带 XLA_FLAGS=--xla_dump_to=./hlo 运行, 本目录会生成: ")
    print("     *.cpu_after_optimizations.txt (优化后HLO) / *.ir-with-opt.ll (LLVM IR)")

# ============================== 全模型 48 层写法 (参考) ==============================
# 全模型 HLO 不需要把一层复制 48 份: 用 lax.scan 包住 layer, HLO 里只出现一份
# while 循环体 (层数只是循环次数, 图大小不变):
#
#   def scan_body(carry, params_layer):            # params_layer: 每层独立权重
#       return qwen3_moe_layer(carry, params_layer), None
#   @jax.jit
#   def full_model(params_48, x):
#       x, _ = lax.scan(scan_body, x, params_48)   # params_48 沿第 0 维堆 48 层
#       return x
#
# 加上 embedding / final rms_norm / lm_head 即完整 Qwen3-MoE 前向。
