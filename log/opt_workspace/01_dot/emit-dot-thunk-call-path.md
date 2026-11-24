# EmitDotThunk 完整调用路径

`thunk_emitter.cc:1038` → `dot_op_emitter.cc` → `tiled_dot_emitter.cc`

状态: run_hlo_module 走 ThunkEmitter 路径(新路径)，dot 默认走 kEigen 分支

```
EmitDotThunk(thunk_emitter.cc:1038)
  │
  ├─ 取 lhs/rhs, 检查类型 (F32/F64/S32 等)
  ├─ 检查收缩维度数 (必须=1)
  │
  ├─ GetDotImplementationStrategy(dot_op_emitter.cc:1411)
  │     allow_runtime_calls = true   ← ThunkEmitter 传的
  │     │
  │     └─ GetNonBatchDotImplementationStrategy(dot_op_emitter.cc:168)
  │           │
  │           ├─ M=1 或 N=1 → kTiledLlvmIrGemv    (矩阵×向量, 支持 bias 融合)
  │           ├─ M≤3 或 K≤3 → kNaiveLlvmIr        (极小矩阵)
  │           │
  │           ├─ AlignedGemm? → 进入 CanEmitTiledLlvmIrGemm
  │           │   │             检查: rank=2, row-major, 类型匹配
  │           │   │
  │           │   ├─ xla_force_enable_experimental_llvm_ir_gemm?
  │           │   │   YES → 跳过 small_gemm 检查 → kTiledLlvmIrGemm
  │           │   │   NO  → 检查 small_gemm:
  │           │   │          K≤128 && (M≤32 || N≤32)?
  │           │   │            YES → kTiledLlvmIrGemm
  │           │   │            NO  → false → 回退到外部库
  │           │   │
  │           │   └─ false + allow_runtime_calls=true → kEigen
  │           │      false + allow_runtime_calls=false → kNaiveLlvmIr
  │           │
  │           └─ 都不是 → kNaiveLlvmIr (兜底)
  │
  └─ switch(strategy):
        │
        ├── 分支A ───────────────────────────────────────────┐
        │  kNaiveLlvmIr / kTiledLlvmIrGemm / kTiledLlvmIrGemv │
        │                                                     │
        │ DotKernelEmitter(instruction, buffers, features)     │
        │   │                                                 │
        │   └─ EmitKernelDefinition()(dot_kernel_emitter.cc:60)│
        │         │                                            │
        │         ├─ LLVMContext + LLVM Module 创建             │
        │         ├─ KernelApiIrBuilder::EmitKernelPrototype() │
        │         │    kernel 函数签名 + 参数缓冲区绑定           │
        │         │                                            │
        │         └─ EmitDotOperation()(dot_op_emitter.cc:1477) │
        │               │                                       │
        │               └─ EmitNonBatchDotOperation()           │
        │                     │                                 │
        │                     └─ DotOpEmitter::Emit()(line 552) │
        │                           │                           │
        │                           └─ switch(strategy):        │
        │                                 │                     │
        │                    kNaiveLlvmIr → EmitNaiveLlvmIrGemm(632)
        │                    │   三重循环 + 逐元素标量 FMA        │
        │                    │                                  │
        │                    kTiledLlvmIrGemv → EmitTiledLlvmIrGemv(409)
        │                    │   分块 M×V + 内层向量 FMA          │
        │                    │                                  │
        │                    kTiledLlvmIrGemm → EmitTiledLlvmIrGemm(360)
        │                         │                             │
        │                         ├─ 查向量宽度:                 │
        │                         │   vector_register_num_elements(F32)
        │                         │   NEON → 4, AVX → 8         │
        │                         │                             │
        │                         ├─ ★ GetGemmTileSize() [我们的修改]
        │                         │   NEON (128-bit)→ (8,8,1)   │
        │                         │   x86  (256-bit)→ (11,9,1)  │
        │                         │                             │
        │                         └─ EmitSmallGemm(tiled_dot_emitter.cc)
        │                              分块嵌套循环 + NEON FMLA 向量指令
        │                              每次处理 4×f32 (NEON 128-bit)
        │                              // kernel 就是编译产物中的执行函数
        │
        └── 分支B ───────────────────────────┐
           kEigen                              │
                                              │
           #ifdef XLA_YNNPACK → EmitYnnFusionThunk()  ← 内部版,跳过
           xla_cpu_use_xnnpack → XnnDotThunk
           默认 → DotThunk (Eigen)           ← 飞腾派走这条
                  编译时链接 Eigen 模板库
                  运行时调 Eigen::Contraction 引擎
                  // 矩阵乘不在 XLA 生成的 LLVM IR 中
                  // 走的是 Eigen 预编译的算法
```

## 两条分支的根本区别

| | 分支A (LLVM IR) | 分支B (Eigen) |
|---|---|---|
| 谁生成机器码 | XLA → EmitSmallGemm → LLVM → aarch64 | Eigen 模板库(g++编译时展开) |
| 我们的 tile 修改 | 生效 (改 GetGemmTileSize) | 不生效 (Eigen 用自己的分块) |
| 适用矩阵大小 | 默认只限 small_gemm | 所有矩阵 |
| 如何启用大矩阵 | +force_enable_experimental_llvm_ir_gemm | 默认 |

## 当前矩阵走哪条

| 矩阵 | M | K | N | small_gemm? | 策略 | 走分支 |
|------|---|---|---|------------|------|:--:|
| f32[32,128]×[128,128] | 32 | 128 | 128 | ✅ M=32≤32 | kTiledLlvmIrGemm | A |
| f32[128,128]×[128,128] | 128 | 128 | 128 | ❌ | kEigen | B |
| f32[256,256]×[256,256] | 256 | 256 | 256 | ❌ | kEigen | B |
| f32[512,512]×[512,512] | 512 | 512 | 512 | ❌ | kEigen | B |
| f32[128,256]×[256,64] | 128 | 256 | 64 | ❌ K=256>128 | kEigen | B |
| +force_enable 任意大 | — | — | — | 强制 | kTiledLlvmIrGemm | A ✅ |

## 结论

之前测试的 128³ 和 512³ GEMM 都走了 **分支B (Eigen)**，我们修改的 `GetGemmTileSize()` 在分支A 中未被调用。需要加 `xla_force_enable_experimental_llvm_ir_gemm` 才能迫使大矩阵走分支A 使用我们改的 tile 参数。
