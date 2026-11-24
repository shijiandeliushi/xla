# 分支A 完整调用链分析

## 入口: EmitDotThunk() 中的 switch case

```cpp
// thunk_emitter.cc:1061-1083
case DotImplementationStrategy::kNaiveLlvmIr:
case DotImplementationStrategy::kTiledLlvmIrGemm:
case DotImplementationStrategy::kTiledLlvmIrGemv: {
```

这三个策略走同一段代码（fallthrough）。`kTiledLlvmIrGemm` 是飞腾派的选择。

---

## 第1步: 创建 DotKernelEmitter

```cpp
DotKernelEmitter emitter(instruction, &buffer_assignment_,
                         &target_machine_features_);
```

**作用**: 构造矩阵乘的代码生成器。传入三个关键参数:
- `instruction` — HLO dot 指令（知道矩阵形状 M/K/N）
- `buffer_assignment_` — 每个张量在内存中的偏移和大小
- `target_machine_features_` — CPU 向量特性（NEON=128-bit → 4×f32）

---

## 第2步: 生成 LLVM IR

```cpp
TF_ASSIGN_OR_RETURN(KernelDefinition kernel_definition,
                    emitter.EmitKernelDefinition());
```

**作用**: 创建 LLVM 模块并生成分块矩阵乘的 LLVM IR 代码。内部调用链:

```
DotKernelEmitter::EmitKernelDefinition()     // dot_kernel_emitter.cc:60
  │
  ├─ 创建 LLVMContext + LLVM Module          // 准备 LLVM 基础设施
  │
  ├─ KernelApiIrBuilder::EmitKernelPrototype()
  │      // 生成 kernel 函数签名:
  │      //   void dot_kernel(f32* lhs, f32* rhs, f32* result, workgroup_id)
  │
  ├─ EmitDotOperation()                      // dot_op_emitter.cc:1477
  │     │
  │     └─ EmitNonBatchDotOperation()
  │           │
  │           └─ DotOpEmitter::Emit()        // dot_op_emitter.cc:552
  │                 │
  │                 └─ switch(strategy):
  │                       case kTiledLlvmIrGemm:
  │                         EmitTiledLlvmIrGemm()
  │
  └─ 返回 KernelDefinition(元数据 + LLVM Module)
```

### 2a: EmitTiledLlvmIrGemm() — dot_op_emitter.cc:360

**作用**: 设置分块参数，调用 EmitSmallGemm

```cpp
void EmitTiledLlvmIrGemm() {
  // 1. 解析矩阵维度 M, K, N (从 HLO shape 中取)
  // 2. 清零输出矩阵: memset(target, 0, M*N*sizeof(f32))
  // 3. 查向量宽度: vector_register_num_elements(F32) → 4 (NEON)
  // 4. 取分块大小: GetGemmTileSize() → (8,8,1) [我们的修改]
  // 5. 调用 EmitSmallGemm(M,K,N, max_vector=4, tile=(8,8,1), ...)
}
```

### 2b: EmitSmallGemm() — tiled_dot_emitter.cc:1054

**作用**: 创建 TiledSmallGemmEmitter 配置并启动 IR 生成

```cpp
void EmitSmallGemm(...) {
  TiledSmallGemmEmitter::Config config(
      scalar_type=F32, dimensions={M,K,N},
      max_vectorization_width=4,     // NEON 一次处理 4 个 f32
      max_vector_count=1,            // tile_n_in_vector_width
      min_vectorization_width=4,
      tile_size_m=8, tile_size_k=8   // [我们的修改]
  );

  // 生成 IR: 外层循环 + 分块核心
  TiledSmallGemmEmitter emitter(config, lhs, rhs, result, builder);
  emitter.Emit();
}
```

### 2c: TiledSmallGemmEmitter::Emit() — tiled_dot_emitter.cc:828

**作用**: 入口，调用 HandleResiduesOnN() 处理 N 方向的对齐

```
Emit() → HandleResiduesOnN()
           │
           处理 N 方向: 按向量宽度对齐
           512 / 4 = 128 个向量块
           │
           └─ HandleResiduesOnK()
                │
                处理 K 方向: 按 tile_k 对齐
                512 / 8 = 64 个 tile 块(+余数)
                │
                └─ HandleResiduesOnM()
                     │
                     处理 M 方向: 按 tile_m 对齐
                     512 / 8 = 64 个 tile 块(+余数)
                     │
                     └─ EmitTiledGemm()  ← 核心循环
```

### 2d: EmitTiledGemm() — tiled_dot_emitter.cc:969

**作用**: 生成分块矩阵乘的嵌套循环 LLVM IR

```cpp
void EmitTiledGemm(vsl, tile_size_k, k_start, k_end,
                   n_start, n_end, tile_size_m, m_start, m_end) {

  // 外层: M 方向循环
  ksl_.For("dot.m", m_start, m_end, tile_size_m, [&](m_i) {

    // 创建结果矩阵的 tile 视图 (M×N 方向)
    MemoryTile result_tile(vsl, result, dims.N, m_i, tile_size_m);
    MemoryTile lhs_tile(vsl, lhs, dims.K, m_i, tile_size_m);

    // 中层: N 方向循环
    ksl_.For("dot.n", n_start, n_end, vsl->vector_size(), [&](n_i) {

      // 加载 result tile 到向量寄存器
      TileVariable result_tile_var(vsl, result_tile.LoadTile(n_i));

      // 内层: K 方向循环
      ksl_.For("dot.k", k_start, k_end, tile_size_k, [&](k_i) {

        // 加载 RHS tile (tile_k 行, 每行 1 个向量 = 4×f32)
        MemoryTile rhs_tile(vsl, rhs, dims.N, k_i, tile_size_k);

        // 加载 LHS tile 并广播 (tile_m × tile_k, 每个标量广播为向量)
        vector<vector<Value*>> lhs_tile =
            lhs_tile.LoadBroadcastTile(k_i, tile_size_k);

        // 加载 RHS tile
        vector<Value*> rhs_tile = rhs_tile.LoadTile(n_i);

        // 加载当前 result
        vector<Value*> result_tile = result_tile_var.Get();

        // 核心计算: tile_m × tile_k 次 FMA
        for (int i = 0; i < tile_size_m; i++) {
          for (int j = 0; j < tile_size_k; j++) {
            // result[i] += lhs[i][j] * rhs[j]
            // 每条 = 4 个 f32 同时乘加 (NEON fmla v.4s)
            result_tile[i] = vsl->MulAdd(lhs_tile[i][j],
                                          rhs_tile[j],
                                          result_tile[i]);
          }
        }

        // 保存 result tile 到寄存器变量
        result_tile_var.Set(result_tile);
      });

      // 存回 result tile 到内存
      result_tile.StoreTile(result_tile_var.Get(), n_i);
    });
  });
}
```

---

## 第3步: 拆解 KernelDefinition

```cpp
auto kernel_spec = kernel_definition.spec();
auto kernel_source = std::move(kernel_definition).TakeSource();
```

**作用**: 把 KernelDefinition 拆为两部分
- `kernel_spec` — 元数据（名字、buffer、workgroup）
- `kernel_source` — LLVM Module（分块矩阵乘的 IR 代码本体）

---

## 第4步: 注册到内核列表

```cpp
kernels_.push_back(
    {kernel_spec.name(), std::move(kernel_source).thread_safe_module()});
```

**作用**: 将 LLVM Module 放入收集器 `kernels_`，**不立即编译**。等所有算子处理完后由 `JitCompiler` 批量 JIT 编译。

---

## 第5步: 生成执行 Thunk

```cpp
return MakeKernelThunkSequence(instruction, std::move(kernel_spec),
                               /*min_alignment=*/MinAlign());
```

**作用**: 创建 `KernelThunk` 对象。运行时 `Execute()` 时：
1. 根据 kernel 名字查 JIT 编译好的函数指针
2. 传入参数缓冲区地址
3. 调用函数指针执行矩阵乘

---

## 调用链总览

```
EmitDotThunk()
  └─ DotKernelEmitter(f32[512,512]×[512,512])
       └─ EmitKernelDefinition()
            ├─ LLVMContext + Module 创建
            ├─ KernelApiIrBuilder (函数签名)
            └─ EmitDotOperation()
                 └─ DotOpEmitter::Emit()
                      └─ EmitTiledLlvmIrGemm()
                           ├─ 查向量宽度: 4 (NEON 128-bit)
                           ├─ 取 tile: (8,8,1) [我们的修改]
                           └─ EmitSmallGemm()
                                └─ TiledSmallGemmEmitter::Emit()
                                     └─ HandleResiduesOnN()
                                          └─ HandleResiduesOnK()
                                               └─ HandleResiduesOnM()
                                                    └─ EmitTiledGemm()
                                                         生成嵌套循环 + NEON FMLA
  └─ KernelSpec + LlvmKernelSource → 注册到 kernels_
  └─ MakeKernelThunkSequence → KernelThunk (运行时调用)
```

## 关键数据流

```
HLO Sizes (M,K,N)
  → TargetMachineFeatures (向量宽度=4)
  → GetGemmTileSize (tile=8,8,1)
  → EmitTiledGemm
       ├─ 外层: for m in M step 8
       ├─ 中层: for n in N step 4 (每次处理 4 个 f32)
       ├─ 内层: for k in K step 8
       └─ 核心: 8×8 次 MulAdd (每次 = NEON fmla 4×f32)
  → LLVM Module (含所有循环 + 向量指令)
  → JIT → aarch64 机器码 → 执行
```
