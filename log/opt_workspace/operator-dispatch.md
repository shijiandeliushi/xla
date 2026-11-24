# XLA CPU 后端算子分发机制

## 分发入口

`/xla/service/cpu/thunk_emitter.cc:289`

一个巨大的 `switch(instruction->opcode())`，根据 HLO 指令类型路由到不同的 Emit 函数。

## 完整分发表

```
switch (instruction->opcode()) {

    // ===== 无操作 (不需要生成代码) =====
    case HloOpcode::kBitcast:
    case HloOpcode::kGetTupleElement:
    case HloOpcode::kParameter:
    case HloOpcode::kTuple:
    case HloOpcode::kAfterAll:
    case HloOpcode::kAddDependency:
    case HloOpcode::kDomain:
    case HloOpcode::kOptimizationBarrier:
    case HloOpcode::kConstant:
      return ThunkSequence::Empty();

    // ===== dot 算子 (矩阵乘法) 【✅ 01_dot: GEMM tile 已优化】=====
    case HloOpcode::kDot:                          → EmitDotThunk()
         └─ DotKernelEmitter
              └─ dot_op_emitter.cc
                   ├─ GetDotImplementationStrategy() — 4种策略选1
                   ├─ GetGemmTileSize() — 分块大小 (11,9,1→8,8,1)
                   └─ EmitSmallGemm() — 生成分块向量 IR

    // ===== 逐元素算子 (~100 种) =====
    case HloOpcode::kAdd:
    case HloOpcode::kMultiply:
    case HloOpcode::kSubtract:
    case HloOpcode::kDivide:
    case HloOpcode::kMaximum:    // relu
    case HloOpcode::kTanh:       // 【⏳ 03_tanh: NEON 多项式加速】
    case HloOpcode::kSqrt:       // 【⏳ 04_rsqrt: NEON frsqrte】
    case HloOpcode::kExp:
    case HloOpcode::kLog:
    case HloOpcode::kSin:
    case HloOpcode::kCos:
    case HloOpcode::kNegate:
    case HloOpcode::kAbs:
    case HloOpcode::kBroadcast:
    case HloOpcode::kTranspose:  // 【⏳ 05_transpose: NEON 块转置】
    case HloOpcode::kReshape:
    case HloOpcode::kSlice:      // LLM: KV cache
    case HloOpcode::kPad:
    case HloOpcode::kConvert:
    case HloOpcode::kClamp:
    case HloOpcode::kSelect:
    case HloOpcode::kCompare:
    case HloOpcode::kRoundNearestAfz:
    case HloOpcode::kRoundNearestEven:
    case HloOpcode::kIsFinite:
    case HloOpcode::kSign:
    case HloOpcode::kCopy:
    case HloOpcode::kIota:
    case HloOpcode::kReal:
    case HloOpcode::kImag:
    case HloOpcode::kComplex:
    case HloOpcode::kConj:
    case HloOpcode::kReducePrecision:
    case HloOpcode::kPopulationCount:
    case HloOpcode::kNot:
    case HloOpcode::kOr:
    case HloOpcode::kXor:
    case HloOpcode::kShiftLeft:
    case HloOpcode::kShiftRightArithmetic:
    case HloOpcode::kShiftRightLogical:
    case HloOpcode::kCbrt:
    ... （更多逐元素 op）
      → EmitElementalKernelThunk(instruction);
           └─ ElementalKernelEmitter
                └─ elemental_kernel_emitter.cc
                     └─ EmitElementalLoops() — 生成循环 + 向量 load/store

    // ===== reduce 算子 【⏳ 02_reduce: NEON vaddv 水平归约】=====
    case HloOpcode::kReduce:
    case HloOpcode::kReduceWindow:
      → EmitReductionKernelThunk(instruction);
           └─ ElementalKernelEmitter (内部处理 reduce 模式)
                └─ VectorIrBuilder::ComputeHorizontalSums()
                     └─ AddReduce() — shuffle+add 树形归约 → 改 vaddv

    // ===== concatenate 算子 【⏳ 06_concat: NEON 批量拷贝】=====
    case HloOpcode::kConcatenate:
      → EmitConcatenateKernelThunk(instruction);
           └─ ConcatenateKernelEmitter
                └─ fallback 到 ElementalKernelEmitter (逐元素 copy)
                     → 改为 NEON ldp/stp 128-bit 批量拷贝

    // ===== 卷积 =====
    case HloOpcode::kConvolution:
      → EmitConvolutionThunk(instruction);

    // ===== fusion (融合算子) =====
    case HloOpcode::kFusion:
      → EmitFusionThunk(instruction);
           └─ 内部逐子算子分派到 DotKernel / Elemental / ...

    // ===== 特殊 =====
    case HloOpcode::kSort:          → EmitSortThunk()
    case HloOpcode::kTopK:          → Unimplemented
    case HloOpcode::kCustomCall:    → EmitCustomCallThunk()
    case HloOpcode::kRng:           → EmitRngThunk()
    case HloOpcode::kWhile:         → EmitWhileThunk()
    case HloOpcode::kConditional:   → EmitConditionalThunk()
    case HloOpcode::kCall:          → EmitCallThunk()
    case HloOpcode::kFft:           → EmitFftThunk()

    default:
      return UnimplementedError(...);
}
```

## 如何新增/修改某个算子的优化

1. 在此 switch 中找到对应 case
2. 跳转到对应的 `EmitXxxThunk()` 函数
3. 找到其中的 Emitter 类
4. 修改 Emitter 中的 IR 生成逻辑

## 我们当前已修改的文件

| 算子 | 文件 | 修改内容 |
|------|------|---------|
| dot | dot_op_emitter.cc | ARM NEON → GEMM tile (8,8,1), GEMV factor 4 |
| dot/SLP | ir_compiler.cc | SLP 禁用 (暂不在优化范围) |
| 全局 | cpu_features.cc | IsPhytiumCpu() → neoverse-n1 |

## 下一步待修改的文件

| 算子 | 文件 | 优化方向 |
|------|------|---------|
| reduce | vector_ir_builder.cc | NEON vaddv 水平归约 |
| tanh | vector_ir_builder.cc | NEON 多项式加速 |
| rsqrt | vector_ir_builder.cc | NEON frsqrte |
| transpose | 新 Emitter | NEON 块转置 |
| concat | concatenate_kernel_emitter.cc | NEON 批量拷贝 |
