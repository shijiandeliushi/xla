# -*- coding: utf-8 -*-
"""
Qwen3-MoE 层的小图版本 —— 用于飞腾派(内存受限)端到端验证
在完整版基础上缩小: EXPERTS 128->8, TOP_K 8->4, SEQ 64->16, HIDDEN 2048->1024
结构完全相同(同架构), 只是尺寸缩小; 编译内存/时间大幅下降。
"""
import os
import qwen3_moe_layer as m

# 覆盖模块常量(函数体内引用的是模块级常量)
m.BATCH, m.SEQ = 1, 16
m.HIDDEN = 1024
m.HEADS, m.KV_HEADS, m.HEAD_DIM = 16, 4, 64        # 16*64=1024
m.EXPERTS, m.TOP_K = 8, 4
m.EXPERT_INTER = 768
m.OUTDIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "hlo")

import jax
import jax.numpy as jnp

if __name__ == "__main__":
    params = m.init_params(jax.random.key(0))
    x = jnp.ones((m.BATCH, m.SEQ, m.HIDDEN), jnp.float32)

    fn = jax.jit(m.qwen3_moe_layer)
    lowered = fn.lower(x, params)

    out = os.path.join(m.OUTDIR, "qwen3_moe_layer_small.before_optimizations.txt")
    hlo_text = lowered.compiler_ir("hlo").as_hlo_text()
    with open(out, "w") as f:
        f.write(hlo_text)
    print(f"[OK] 小图 HLO 已写入 {out} ({len(hlo_text.splitlines())} 行)")
    print(f"     配置: BATCH={m.BATCH} SEQ={m.SEQ} HIDDEN={m.HIDDEN} "
          f"HEADS={m.HEADS} KV={m.KV_HEADS} EXPERTS={m.EXPERTS} TOP_K={m.TOP_K}")
