# 02_reduce: reduce 算子优化

## 调用路径

```
thunk_emitter.cc:462
  case HloOpcode::kReduce:
  case HloOpcode::kReduceWindow:
    return EmitReductionKernelThunk(instruction);    // line 909
      │
      └─ EmitElementalKernelThunk(instruction);      // line 911, TODO: 未实现向量化reduce
            │
            └─ ElementalKernelEmitter(instruction, buffers, features)
                 │
                 └─ EmitKernelDefinition()           // elemental_kernel_emitter.cc:172
                       │
                       ├─ 创建 LLVMContext + LLVM Module
                       ├─ KernelApiIrBuilder::EmitKernelPrototype()
                       │     kernel 函数签名 + 参数/结果缓冲区
                       │
                       ├─ CpuElementalIrEmitter::MakeElementGenerator()
                       │     针对 reduce 生成 reduce 专用的 element generator
                       │     (内部调用 ReduceFunction → 做归约求和/求最大值)
                       │
                       └─ EmitElementalLoops()       // line 240
                             │
                             ├─ LoopEmitter / ParallelLoopEmitter
                             │     生成嵌套循环 (遍历 reduce 的输入维度)
                             │
                             └─ 循环体: 在每个坐标点调用 element_generator
                                   │
                                   └─ 归约累加: 标量 accumulator += 每个元素
                                          │
                                      无向量归约! 当前是标量累加
```

## 关键代码位置

### 1. 分发: `thunk_emitter.cc:462`

```cpp
case HloOpcode::kReduce:
case HloOpcode::kReduceWindow:
    return EmitReductionKernelThunk(instruction);
```

### 2. reduce 直接调 ElementalKernelThunk: `thunk_emitter.cc:909`

```cpp
absl::StatusOr<ThunkSequence> ThunkEmitter::EmitReductionKernelThunk(
    const HloInstruction* instruction) {
  // TODO(ezhulenev): Port vectorized reduction emitter from IrEmitter.
  return EmitElementalKernelThunk(instruction);
}
```

TODO 注释说明：reduce 的向量化还没实现。当前走通用的逐元素循环 + 标量累加。

### 3. ElementalKernelEmitter: `elemental_kernel_emitter.cc:172`

```cpp
EmitKernelDefinition()
  → EmitElementalLoops()
      → LoopEmitter(element_generator, result, &b).EmitLoop()
          生成嵌套循环 → 逐元素调用 element_generator → 标量累加
```

### 4. 水平归约: `vector_ir_builder.cc:273 AddReduce()`

当前归约使用 shuffle+add 树形分解：

```cpp
llvm::Value* VectorIrBuilder::AddReduce(llvm::Value* vector) {
  for (unsigned i = vector_size(); i != 1; i >>= 1) {
    // shuffle 一半到上半部分, add 两个半边
    half = shuffle(vector, top_half_mask)
    vector = add(vector, half)
  }
  return extract(vector, 0)  // 标量结果
}
```

NEON 128-bit (4×f32): 需要 2 步（log2(4)=2）
AVX 256-bit (8×f32): 需要 3 步（log2(8)=3）

AVX 有专门优化 `ComputeAvxOptimizedHorizontalSums()`，NEON 走通用路径。

## 优化方向

### 目标：NEON `vaddv` 单指令归约

当前: shuffle+add 树 (2 logN 步 + N 个 shuffle)
目标: NEON `vaddv_f32` 单条指令完成 4 个 f32 归约

#### LLVM IR 内建

```
// 当前生成:
%v1 = shufflevector <4 x float> %v, undef, <2,3,u,u>
%v2 = fadd <4 x float> %v, %v1
%v3 = shufflevector <4 x float> %v2, undef, <1,u,u,u>
%v4 = fadd <4 x float> %v2, %v3
%r  = extractelement <4 x float> %v4, i32 0

// 目标生成:
%r = call float @llvm.aarch64.neon.addv.f32.v4f32(<4 x float> %v)
```

#### 修改位置

`vector_ir_builder.cc:273 AddReduce()` — 检测 NEON → 生成 `llvm.aarch64.neon.addv` 内建

#### 预期收益

LayerNorm 中 reduce 占约 30-50%，Softmax 中 reduce(最大/求和) 占约 20-30%。
改为单指令后，reduce 部分可加速 2-4×。

## HLO 测试文件

```hlo
// 沿列求和: f32[128,128] → f32[128]
HloModule reduce_sum_128_128

ENTRY main {
  input = f32[128,128] parameter(0)
  init = f32[] constant(0)
  ROOT sum = f32[128] reduce(input, init), dimensions={1}, to_apply={
    x = f32[] parameter(0)
    y = f32[] parameter(1)
    ROOT add = f32[] add(x, y)
  }
}
```
