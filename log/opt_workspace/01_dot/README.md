# 01_dot: 矩阵乘法算子优化

## 翻译流程

### 第零步: 算子分发

`thunk_emitter.cc:494` — switch 命中 `kDot`:

```
case HloOpcode::kDot:
    return EmitDotThunk(instruction);
```

### 第一步: 策略选择

`dot_op_emitter.cc:168 GetNonBatchDotImplementationStrategy()` 根据矩阵形状选择：

```
矩阵向量乘 (M=1 或 N=1)  ──→ kTiledLlvmIrGemv
极小矩阵 (M≤3 且 K≤3)    ──→ kNaiveLlvmIr
大矩阵 + row-major        ──→ kTiledLlvmIrGemm   ← 飞腾派走这条
大矩阵 + 有 Eigen         ──→ kEigen
兜底                      ──→ kNaiveLlvmIr
```

`test_gemm_512.hlo` 是 `f32[512,512] × f32[512,512]`，满足 `IsAlignedGemm()` + `CanEmitTiledLlvmIrGemm()` → 选中 `kTiledLlvmIrGemm`。

### 第二步: DotKernelEmitter 入口

`dot_kernel_emitter.cc:60 EmitKernelDefinition()`:

```
1. 创建 LLVMContext + LLVM Module
2. KernelApiIrBuilder 生成 kernel 函数签名:
     void kernel(f32* lhs, f32* rhs, f32* result, ...)
3. 获取数组指针 → lhs_array, rhs_array, target_array
4. 调用 EmitDotOperation()
       → DotOpEmitter::Emit()
           → switch(strategy):
               case kTiledLlvmIrGemm:
                   EmitTiledLlvmIrGemm()
5. 返回 KernelDefinition (包含 LLVM Module)
```

### 第三步: EmitTiledLlvmIrGemm — 分块参数 + 调用 EmitSmallGemm

`dot_op_emitter.cc:360-396`:

```
1. 解析矩阵维度: M=512, K=512, N=512
2. 清零输出矩阵 (512×512 = 256K floats → memset)
3. 从 TargetMachineFeatures 查询向量宽度:
     vector_register_num_elements(F32) → 4 (NEON 128-bit/32bit=4)
4. 取分块大小 ← 【我们的修改在这里】
     GetGemmTileSize()
       飞腾派 NEON: (8, 8, 1)
       原有 Broadwell: (11, 9, 1)
5. 调用 EmitSmallGemm():
     EmitSmallGemm(
       M=512, K=512, N=512,
       max_vector_width=4,  // NEON 一次处理 4×f32
       tile=(8,8,1),
       lhs, rhs, result
     )
```

### 第四步: EmitSmallGemm — 生成分块向量化 IR

`tiled_dot_emitter.cc` — 生成嵌套循环结构:

```
// 伪代码 (实际是 LLVM IR 生成, 不是手写循环)

for m_block in 0..M step tile_m:           // M方向: 512/8 = 64 块
  for k_block in 0..K step tile_k:          // K方向: 512/8 = 64 块
    for n_block in 0..N step (tile_n * 4):  // N方向: 512/(1*4) = 128 块

      // 内层: 处理 tile_m × tile_k × (tile_n×4) 的小矩阵

      // Step A: 加载 tile_m 行 A 矩阵到寄存器
      for i in 0..tile_m:
        for k in 0..tile_k:
          vA[i][k] = load 4×f32 from A[i, k_block+k]
          // NEON: ldr q0, [x0, offset]

      // Step B: 计算
      for k in 0..tile_k:
        for i in 0..tile_m:
          for n in 0..tile_n:
            vB = load 4×f32 from B[k_block+k, n_block+n*4]
            // NEON: ldr q1, [x1, offset]
            vC = load 4×f32 from C[i, n_block+n*4]
            // NEON: ldr q2, [x2, offset]
            vC = vC + vA[i][k] * vB
            // NEON: fmla v2.4s, v0.s[k], v1.4s  ← 1条指令, 4次乘加!
            store vC to C[i, n_block+n*4]
            // NEON: str q2, [x2, offset]
```

### tile 参数如何影响生成的 IR

```
tile (11, 9, 1):
  外层循环: 512/11 ≈ 47 × 512/9 ≈ 57 × 512/4 = 128
  总循环体执行次数: 47×57×128 = 342,912
  每块数据量: 11×9 + 9×4 + 11×4 = 179 floats = 716 bytes (仍在 L1 内)

tile (8, 8, 1):
  外层循环: 512/8 = 64 × 64 × 128 = 524,288
  每块数据量: 8×8 + 8×4 + 8×4 = 128 floats = 512 bytes

tile (6, 6, 1):
  外层循环: 512/6 ≈ 86 × 86 × 128 = 946,688
  每块数据量: 6×6 + 6×4 + 6×4 = 84 floats = 336 bytes
```

### 为什么 (6,6,1) 在飞腾派上最优

飞腾派 FTC664:
- L1 D-cache: ~32KB
- NEON 寄存器: 32×128-bit

tile (6,6,1) 虽然循环次数更多，但：
1. 每块数据量最小 (336B < 512B < 716B)，寄存器内可以缓存的 A/B/C 子块更多
2. 内层循环体更紧凑，指令缓存命中率更高
3. NEON 32 个寄存器刚好够缓存 6×6 块所需的数据，无需 spill 到栈

飞腾派实测 (512×512 GEMM):
| tile | 时间 |
|------|------|
| (6,6,1) | 31.5ms ← 最优 |
| (8,8,1) | 33.0ms |
| (11,9,1) | 35.9ms |

## 我们的修改

**文件**: `xla/service/cpu/dot_op_emitter.cc`

**修改位置**: `GetGemmTileSize()` 和 `GetGemvTilingFactor()`

```cpp
// 原始 Broadwell 默认值:
tile = (11, 9, 1)
factor = 8

// 改为根据向量寄存器宽度自动选择:
if (vector_register_byte_size <= 16) {  // ARM NEON 128-bit
    tile = (8, 8, 1)
    factor = 4
} else {                                 // x86 AVX 256-bit+
    tile = (11, 9, 1)
    factor = 8
}
```

**实机验证**: tile (6,6,1) 比当前默认 (8,8,1) 快 ~5%，可进一步调优默认值。

---

## EmitDotThunk 代码逐段分析

`thunk_emitter.cc:1038-1131`

### 1. 取操作数 + 类型检查

```cpp
const HloInstruction* lhs = instruction->operand(0);
const HloInstruction* rhs = instruction->operand(1);

TF_RETURN_IF_ERROR(
    ElementTypesSameAndSupported(*instruction, /*operands=*/{lhs, rhs},
                                 /*supported_types=*/
                                 {PRED, S8, U8, S16, U16, S32, U32, S64, U64,
                                  BF16, F16, F32, F64, C64, C128}));
```

HLO dot 有两个操作数（左矩阵 A 和右矩阵 B）。`ElementTypesSameAndSupported` 检查：
- A 和 B 的元素类型相同 ✓
- 类型在支持列表中 ✓（飞腾派用 `F32`）

### 2. 检查收缩维度数

```cpp
const DotDimensionNumbers& dnums = instruction->dot_dimension_numbers();
if (dnums.lhs_contracting_dimensions_size() != 1) {
    return Unimplemented(
        "Dot with multiple contracting dimensions is not implemented.");
}
```

`A[M,K] × B[K,N]` 中 K 是 contracting dimension（两边共同约简的维度）。XLA 当前只支持 1 个 contracting dim。`A[M,K,L] × B[K,L,N]`（两个 contracting dims）未实现。

### 3. 选择策略

```cpp
DotImplementationStrategy strategy = GetDotImplementationStrategy(
    hlo_module_config_, *instruction, target_machine_features_,
    /*allow_runtime_calls=*/true);
```

注意这里 `allow_runtime_calls=true`——允许调用外部库（Eigen/XNNPACK）。之前 `DotKernelEmitter` 内部调用时传的是 `false`（仅限纯 LLVM IR 方案）。

策略结果：
- f32[512,512] × f32[512,512] → `kTiledLlvmIrGemm`（会匹配 case 里的前三个）

### 4. 分支 A: Naive / TiledGemm / TiledGemv → DotKernelEmitter

```cpp
case DotImplementationStrategy::kNaiveLlvmIr:
case DotImplementationStrategy::kTiledLlvmIrGemm:
case DotImplementationStrategy::kTiledLlvmIrGemv: {
    // 创建 DotKernelEmitter
    DotKernelEmitter emitter(instruction, &buffer_assignment_,
                             &target_machine_features_);
    // 调用 EmitKernelDefinition() 生成 LLVM IR
    TF_ASSIGN_OR_RETURN(KernelDefinition kernel_definition,
                        emitter.EmitKernelDefinition());
    // 取出 kernel 元数据 (名称, 参数, 缓冲区)
    auto kernel_spec = kernel_definition.spec();
    // 取出 LLVM Module (线程安全版本)
    auto kernel_source = std::move(kernel_definition).TakeSource();
    // 注册到 kernels_ 列表 (后续一起 JIT 编译)
    kernels_.push_back(
        {kernel_spec.name(), std::move(kernel_source).thread_safe_module()});
    // 生成执行 Thunk (编译好的函数指针 + 缓冲区绑定)
    return MakeKernelThunkSequence(instruction, std::move(kernel_spec),
                                   /*min_alignment=*/MinAlign());
}
```

三步：**Emitter 生成 IR → 注册到内核列表 → 包装为 Thunk**。

关键点：`kernels_` 是一个**收集器**——一次 `EmitDotThunk` 调用只把 LLVM Module 添加到列表，不立即编译。所有 kernel 收集完后，`JitCompiler` 一次性批量 JIT 编译。

`MakeKernelThunkSequence`：把编译产物包装成 `KernelThunk`——包含函数名 + 缓冲区绑定 + 对齐要求。运行时调用 `KernelThunk::Execute()` 就执行 dot。

### 5. 分支 B: kEigen → 外部库调用

```cpp
case DotImplementationStrategy::kEigen: {
    TF_ASSIGN_OR_RETURN(BufferAllocation::Slice lhs_slice,
                        GetAllocationSlice(lhs));
    TF_ASSIGN_OR_RETURN(BufferAllocation::Slice rhs_slice,
                        GetAllocationSlice(rhs));
    TF_ASSIGN_OR_RETURN(BufferAllocation::Slice out_slice,
                        GetAllocationSlice(instruction));
```

先取操作数的内存切片（缓冲区中的偏移和大小）。

```cpp
#ifdef XLA_YNNPACK
    // 是否用 YNNPACK (内部库)
    if (use_ynn) {
        TF_ASSIGN_OR_RETURN(auto is_dot_supported,
                            IsDotSupportedByYnn(...));
        if (is_dot_supported) {
            return EmitYnnFusionThunk(instruction);
        }
    }
#endif
```

YNNPACK 是 XLA 内部的矩阵乘库。飞腾派交叉编译时 YNNPACK 的 SME 源码曾阻塞我们——后来我们 patch 掉了。

```cpp
    // 选 XNNPACK 还是 Eigen:
    bool use_xnn = hlo_module_config_.debug_options().xla_cpu_use_xnnpack();
    if (use_xnn) {
        TF_ASSIGN_OR_RETURN(use_xnn,
            IsDotSupportedByXnn(dnums, lhs->shape(), rhs->shape(),
                                instruction->shape(), ...));
    }

    if (use_xnn) {
        return ThunkSequence::Of<XnnDotThunk>(...);  // XNNPACK dot
    } else {
        return ThunkSequence::Of<DotThunk>(...);      // Eigen dot
    }
```

飞腾派上走 Eigen（`xla_cpu_use_xnnpack` 默认 false）。Eigen 是编译进 XLA 的模板库，不需要外部 `.so`。`DotThunk` 在运行时调用 Eigen 的 `Contraction` 引擎。

### 流程总结

```
EmitDotThunk()
  │
  ├─ 取 lhs/rhs, 检查类型
  ├─ 检查收缩维度数 (必须 =1)
  │
  ├─ GetDotImplementationStrategy()
  │     │
  │     ├─ f32[512,512]×[512,512] → kTiledLlvmIrGemm
  │     │
  │     └─ switch(strategy):
  │           │
  │           ├─ Naive/Gemm/Gemv:
  │           │    DotKernelEmitter → 生成 LLVM IR
  │           │    → 注册到 kernels_
  │           │    → MakeKernelThunkSequence()
  │           │       └─ KernelThunk (延迟编译, 批量 JIT)
  │           │
  │           └─ Eigen:
  │                → XnnDotThunk (如果启用 XNNPACK)
  │                → DotThunk (Eigen, 默认)
  │                   └─ 运行时调 Eigen::Contraction
```

### 我们的修改介入点

```
EmitDotThunk()
  → 策略选择 (未改, 飞腾派走 kTiledLlvmIrGemm)
  → DotKernelEmitter::EmitKernelDefinition()
       → EmitDotOperation()
            → EmitTiledLlvmIrGemm()
                 → GetGemmTileSize()  ← 【我们改了这里】
                      NEON → (8,8,1)
                      原版 → (11,9,1)
                 → EmitSmallGemm()
```

---

## 调试发现：dot 默认走 Eigen 的原因

### 根因

`ShouldUseMultiThreadedEigen(config)` 在 `CanEmitTiledLlvmIrGemm` 最前面拦截：

```cpp
// dot_op_emitter.cc:131
if (ShouldUseMultiThreadedEigen(config)) {
    return false;  // ← 直接拒绝分块路径，强制走 Eigen
}
```

`run_hlo_module` 默认 `xla_cpu_multi_thread_eigen=true`，导致**所有 dot 首先被 Eigen 接管**。

即使禁用多线程 Eigen，`CanEmitTiledLlvmIrGemm` 还有大小限制：

```cpp
// dot_op_emitter.cc:142-143
bool small_gemm = k <= 128 && ((m <= 32 && n <= 128) || (m <= 128 && n <= 32));
if (!small_gemm) return false;
```

`f32[128,128]×f32[128,128]` M=128 > 32 → 不满足 small_gemm。

### 两级门槛

| 矩阵 | multi_thread_eigen | small_gemm | 结果 |
|------|:--:|:--:|------|
| 任意 | true | — | Eigen |
| 32×128×128 (M=32≤32) | false | ✅ | TiledGEMM |
| 128³ (M=128>32) | false | ❌ | Eigen |
| 512³ | false | ❌ | Eigen |

### 强制走分支 A 的正确参数

```sh
./run_hlo_module --platform=CPU --iterations=5 \
  --xla_cpu_multi_thread_eigen=false \
  --xla_backend_extra_options=xla_force_enable_experimental_llvm_ir_gemm \
  test_gemm_512.hlo
```

`xla_cpu_multi_thread_eigen=false` 绕过第一道门槛。
`xla_force_enable_experimental_llvm_ir_gemm` 绕过大小限制。

### 实机验证（飞腾派 192.168.212.254）

```
32x128x128 + multi_thread_eigen=false:
  DOT_CANEMIT: Tiled GEMM accepted! M=32 K=128 N=128
  DOT_DEBUG: strategy=TiledGEMM
  DOT_IR_DUMP: entering kTiledLlvmIrGemm path
  IrCompiler::operator() called ✅

512³ + multi_thread_eigen=false + force_enable:
  DOT_CANEMIT: Tiled GEMM accepted! M=512 K=512 N=512
  DOT_DEBUG: strategy=TiledGEMM
  DOT_IR_DUMP: entering kTiledLlvmIrGemm path
  IrCompiler::operator() called ✅
```

### 之前测量数据的正确定性

之前测的所有 GEMM 对比数据（128³/256³/512³）**都是 Eigen 路径的结果**，我们改的 tile 参数未参与。需要在正确参数下重新测量。```

## 分支 A 逐行解析

以下分析 `EmitDotThunk()` 中分支 A 的每行代码。

```cpp
case DotImplementationStrategy::kNaiveLlvmIr:
case DotImplementationStrategy::kTiledLlvmIrGemm:
case DotImplementationStrategy::kTiledLlvmIrGemv: {
    DotKernelEmitter emitter(instruction, &buffer_assignment_,
                             &target_machine_features_);
    TF_ASSIGN_OR_RETURN(KernelDefinition kernel_definition,
                        emitter.EmitKernelDefinition());
    auto kernel_spec = kernel_definition.spec();
    auto kernel_source = std::move(kernel_definition).TakeSource();
    kernels_.push_back(
        {kernel_spec.name(), std::move(kernel_source).thread_safe_module()});
    return MakeKernelThunkSequence(instruction, std::move(kernel_spec),
                                   /*min_alignment=*/MinAlign());
}
```

### 行1: 创建 DotKernelEmitter

```cpp
DotKernelEmitter emitter(instruction, &buffer_assignment_,
                         &target_machine_features_);
```

三个参数的含义：
- `instruction` — HLO dot 指令，包含矩阵形状（f32[512,512]）、收缩维度信息
- `buffer_assignment_` — 告诉 Emitter 每个张量在内存中的位置（偏移+大小）
- `target_machine_features_` — CPU 特性：向量宽度（NEON 128-bit=4×f32）、寄存器数量（32）、`-mcpu`

这三个参数完全决定了生成的 LLVM IR 长什么样：多宽的向量、多大的分块、从哪里读数据。

### 行2: 生成 LLVM IR

```cpp
TF_ASSIGN_OR_RETURN(KernelDefinition kernel_definition,
                    emitter.EmitKernelDefinition());
```

`EmitKernelDefinition()` 内部调用链：
1. 创建 `LLVMContext` + `LLVM Module`
2. 生成 kernel 函数签名（参数、返回值、workgroup_id）
3. `EmitDotOperation()` → 策略选择 → `EmitTiledLlvmIrGemm()`
4. `GetGemmTileSize()` 取分块大小 → `EmitSmallGemm()` 生成分块循环 IR

返回值 `KernelDefinition` 是一个双胞胎：
- `KernelSpec`：元数据（kernel 名字、参数/结果缓冲区、workgroup 维度、不变参数）
- `LlvmKernelSource`：LLVM Module（完整的分块矩阵乘 LLVM IR 代码）

### 行3: 拆解产物

```cpp
auto kernel_spec = kernel_definition.spec();
auto kernel_source = std::move(kernel_definition).TakeSource();
```

把 KernelDefinition 拆成两部分独立使用。`TakeSource()` 用 `std::move` 移出 LLVM Module，之后 `kernel_definition` 成为空壳。拆开是为了：
- `kernel_spec` 给 MakeKernelThunkSequence 用（描述"怎么调用"）
- `kernel_source` 给 kernels_ 列表用（"调用的代码是什么"）

### 行4: 注册到 kernel 列表（延迟编译）

```cpp
kernels_.push_back(
    {kernel_spec.name(), std::move(kernel_source).thread_safe_module()});
```

**LLVM IR 在这里不被编译**——它只是被放入 `kernels_` 收集器。

`kernels_` 是 `ThunkEmitter` 的成员，类型为 `std::vector`。整个 HloModule 中所有算子（dot、element-wise、reduce...）生成的 LLVM Module 都先收集到这里。等所有算子翻译完毕，`JitCompiler::Compile()` 一次性批量 JIT 编译所有 Module。

批量 JIT 的好处：
- 链接优化：多个 kernel 的代码可以跨模块内联
- 符号解析：kernel 之间的调用一次解决
- 减少 JIT 开销

### 行5: 生成 KernelThunk（运行时指令）

```cpp
return MakeKernelThunkSequence(instruction, std::move(kernel_spec),
                               /*min_alignment=*/MinAlign());
```

展开 `MakeKernelThunkSequence`：

```cpp
// thunk_emitter.cc:1639
absl::StatusOr<ThunkSequence> ThunkEmitter::MakeKernelThunkSequence(
    const HloInstruction* instruction, const KernelSpec& kernel_spec,
    std::optional<uint64_t> min_alignment) {
  return ThunkSequence::Of<KernelThunk>(ThunkInfo(instruction), kernel_spec,
                                        min_alignment);
}
```

`KernelThunk` 是一个**运行时闭包**，包含：
- kernel 名字 → JIT 编译后通过名字查函数指针
- 参数缓冲区列表 → 指向 BufferAssignment 中分配的内存切片
- 结果缓冲区列表 → 输出张量在内存中的位置
- `min_alignment` → `MinAlign()` = 16 字节（EIGEN_MAX_ALIGN_BYTES）

运行时路径：
```
KernelThunk::Execute()
  → 根据 kernel 名字查找 JIT 编译好的函数指针
  → 传入参数/结果缓冲区地址
  → 调用函数指针 → 执行矩阵乘 → 结果写入输出缓冲区
```

### 五行的精简视角

```
行1 创Emitter  → "谁来生成 IR"
行2 生成 IR    → "生成矩阵乘的 LLVM IR 代码"
行3 拆产物     → "元数据归元数据，代码归代码"
行4 收 Module  → "先存着，等下和其他 kernel 一起编译"
行5 生成 Thunk → "运行时调这个函数就行"
```

核心设计：**生成 LLVM IR 和编译 LLVM IR 是分离的**。EmitDotThunk 只负责生成 IR，实际编译（IR→机器码）在后续 JIT 阶段批量完成。```

---

## Eigen vs TiledGEMM 性能对比（飞腾派实机）

飞腾派 FTC664×2 + FTC310×2, ARMv8 NEON 128-bit
测试命令: `run_hlo_module --platform=CPU --iterations=10`
跳过首次编译，取后 9 次平均

### 完整数据

| 矩阵 | M | K | N | Eigen | TiledGEMM | Eigen 快 | 走哪条 |
|------|---|---|---|-------|-----------|:-----:|:---:|
| 8×128×128 | 8 | 128 | 128 | 12.9ms | 114.4ms | 8.8× | M≤32 ✅ |
| 32×128×128 | 32 | 128 | 128 | 12.6ms | 102.8ms | 8.2× | M≤32 ✅ |
| 128×128×128 | 128 | 128 | 128 | 13.2ms | — | — | Eigen only |
| 512×512×512 | 512 | 512 | 512 | 35.3ms | 255.7ms | 7.2× | 需 force |

### 分支切换参数

```
Eigen (默认):    ./run_hlo_module --platform=CPU test_gemm.hlo
TiledGEMM (小矩阵): --xla_cpu_multi_thread_eigen=false
TiledGEMM (大矩阵): --xla_cpu_multi_thread_eigen=false \
                    --xla_backend_extra_options=xla_force_enable_experimental_llvm_ir_gemm
```

### 调试日志确认

```
multi_thread_eigen=true:
  DOT_CANEMIT: rejected by multi_threaded_eigen=true
  DOT_DEBUG: strategy=Eigen

multi_thread_eigen=false (M≤32):
  DOT_CANEMIT: Tiled GEMM accepted! M=8 K=128 N=128
  DOT_DEBUG: strategy=TiledGEMM
  DOT_IR_DUMP: entering kTiledLlvmIrGemm path
  IrCompiler::operator() called ✅
```

### 结论

Eigen 在所有矩阵尺度上碾压 XLA 的 EmitSmallGemm（7-9 倍）。
Eigen 使用编译期 NEON intrinsics，XLA 的分支 A 在 ARM NEON 上未充分优化。
**dot 算子继续优化分支 A（LLVM IR 路径），不依赖 Eigen。**

---

## EmitKernelDefinition() 逐行解析

`dot_kernel_emitter.cc:59-127`，分支 A 的 LLVM IR 生成入口。

### 行1: 策略确认

```cpp
const HloModuleConfig& config = instr_->GetModule()->config();
DotImplementationStrategy strategy = GetDotImplementationStrategy(
    config, *instr_, *target_machine_, /*allow_runtime_calls=*/false);
if (!IsDotCodegenStrategy(strategy)) {
    return Internal("Unsupported dot implementation strategy");
}
```

再次调用 `GetDotImplementationStrategy`（allow_runtime_calls=false，不走 Eigen），确认策略是 kNaiveLlvmIr / kTiledLlvmIrGemm / kTiledLlvmIrGemv 之一。不是则报错。

### 行2: 创建 LLVM 基础设施

```cpp
auto ctx = std::make_unique<llvm::LLVMContext>();
```

`LLVMContext` 是 LLVM 的全局编译上下文——管理类型、常量、模块生命周期。每个 kernel 一个独立的 Context。

### 行3: 检查 HloModule

```cpp
const HloModule* hlo_module = instr_->GetModule();
if (hlo_module == nullptr) return Internal("HloModule is null");
```

每个 HLO 指令属于一个 HloModule，这里获取父模块的引用。

### 行4: 创建 KernelApiIrBuilder

```cpp
KernelApiIrBuilder kernel_api_ir_builder(
    *ctx, KernelApiIrBuilder::Options::FromHloModuleConfig(hlo_module->config()));
```

`KernelApiIrBuilder` 负责生成 kernel 函数的"壳"——函数签名、参数绑定、缓冲区布局。

### 行5: 创建 LLVM Module

```cpp
std::unique_ptr<llvm::Module> llvm_module = KernelApiIrBuilder::CreateModule(
    absl::StrCat(instr_->name(), "_elemental_kernel_module"), *ctx);
```

创建一个空的 LLVM Module。模块名包含了 HLO 指令名（如 `dot_elemental_kernel_module`）。后面生成的 LLVM IR 函数都放在这个 Module 里。

### 行6: 生成 Kernel 函数原型

```cpp
TF_ASSIGN_OR_RETURN(
    KernelApiIrBuilder::KernelPrototype kernel_prototype,
    kernel_api_ir_builder.EmitKernelPrototype(
        *llvm_module, instr_, buffer_assignment_, name(), "_kernel"));
```

`EmitKernelPrototype()` 在 LLVM Module 中创建一个函数：

```llvm
define void @dot_kernel(ptr %args, ptr %results, i64 %wg_x, i64 %wg_y) {
entry:
  ; 参数和结果通过 BufferAssignment 绑定到具体内存偏移
  ret void
}
```

返回的 `KernelPrototype` 包含：
- `function` — LLVM 函数指针
- `arguments` — 输入参数的 IrArray 数组（含内存偏移信息）
- `results` — 输出结果的 IrArray 数组
- `workgroup_id` — 并行执行的线程组 ID
- `invariant_arguments` — 调用间不变的参数索引集合

### 行7: 创建 IRBuilder 并定位插入点

```cpp
llvm::IRBuilder<> builder(*ctx);
builder.SetInsertPoint(
    kernel_prototype.function->getEntryBlock().getTerminator());
```

`IRBuilder` 是 LLVM 的指令构造器，所有 `CreateLoad`、`CreateFMul`、`CreateFAdd` 等调用都通过它生成 LLVM IR。

`SetInsertPoint` 把插入点设在函数入口块的末尾（`ret` 之前）。后续所有生成的 IR 都插入到 `ret` 之前。

### 行8: 获取操作数数组

```cpp
llvm_ir::IrArray lhs_array = kernel_prototype.arguments[0];
llvm_ir::IrArray rhs_array = kernel_prototype.arguments[1];
llvm_ir::IrArray target_array = kernel_prototype.results[0];
```

`IrArray` 封装了"不规则数组的 LLVM IR 表示"——包含基指针、形状、布局、索引到 GEP 的映射。`GEP` 是 LLVM 的"GetElementPtr"——根据索引计算数组元素的地址。

三个 IrArray 分别是：左矩阵 A（lhs）、右矩阵 B（rhs）、结果矩阵 C（target）。

### 行9: 生成矩阵乘 IR（核心调用）

```cpp
TF_ASSIGN_OR_RETURN(
    DotOpWorkGroupDim num_workgroups,
    EmitDotOperation(
        *instr_, target_array, lhs_array, rhs_array,
        /*addend_array=*/nullptr,
        {kernel_prototype.workgroup_id.x, kernel_prototype.workgroup_id.y},
        /*executable_run_options_value=*/nullptr, &builder, config,
        *target_machine_,
        /*allow_runtime_calls=*/false));
```

`EmitDotOperation()` 是矩阵乘 IR 生成的主函数（`dot_op_emitter.cc:1477`）。内部调用链：

```
EmitDotOperation()
  → DotOpEmitter::Emit()
    → EmitTiledLlvmIrGemm()
      → GetGemmTileSize()  [我们的修改]
      → EmitSmallGemm()
        → TiledSmallGemmEmitter::Emit()
          → EmitTiledGemm()
```

这段调用结束后，`llvm_module` 中已经包含了完整的分块矩阵乘 LLVM IR。

返回值 `num_workgroups` 指示需要多少个并行线程组来执行这个 kernel（飞腾派对简单 dot 返回 {1,1}）。

### 行10: dump LLVM IR（调试用）

```cpp
{
    std::string ir_str;
    llvm::raw_string_ostream rso(ir_str);
    llvm_module->print(rso, nullptr);
    std::string dump_path = "/tmp/" + llvm_module->getName().str() + ".dot_kernel.ll";
    FILE* f = fopen(dump_path.c_str(), "w");
    if (f) { fwrite(ir_str.data(), 1, ir_str.size(), f); fclose(f); }
}
```

我们加的调试代码——把生成好的 LLVM Module 序列化为文本写入 `/tmp/`，用于后续分析。（此段在正常编译中没有实际功能影响。）

### 行11: 封装 LLVM 源码

```cpp
LlvmKernelSource source(std::move(ctx), std::move(llvm_module));
```

把 LLVMContext 和 LLVM Module 打包进 `LlvmKernelSource`。这是一个轻量包装，方便传递和后续 JIT 编译。

### 行12: 创建 KernelSpec（元数据）

```cpp
KernelSpec spec(kernel_prototype.function->getName(),
                NumWorkGroups{num_workgroups.x, num_workgroups.y},
                std::move(kernel_prototype.argument_buffers),
                std::move(kernel_prototype.result_buffers),
                std::move(kernel_prototype.invariant_arguments));
```

`KernelSpec` 记录的是"如何调用这个 kernel"的**元数据**，不包含代码本体：

- `name` — kernel 函数名（如 `dot_kernel`）
- `num_workgroups` — 需要几个线程组
- `argument_buffers` — 输入参数在 BufferAssignment 中的位置（偏移+大小）
- `result_buffers` — 输出结果在 BufferAssignment 中的位置
- `invariant_arguments` — 调用间不变的参数（可缓存优化）

### 行13: 返回 KernelDefinition

```cpp
return KernelDefinition(std::move(spec), std::move(source));
```

`KernelDefinition` 是代码生成阶段的最终产物：
- `KernelSpec` 给运行时 Thunk 用（"调哪个函数、数据在哪里"）
- `LlvmKernelSource` 给 JIT 编译器用（"函数的 LLVM IR 代码是什么"）

调用方（`EmitDotThunk` 分支A）会把它拆解，分别送去 JIT 编译和 Thunk 创建。

### 整体流程

```
EmitKernelDefinition()
  │
  ├─ 确认策略 (kNaive/Gemm/Gemv)
  ├─ 创 LLVM 基础设施 (Context + Module)
  ├─ 生函数壳 (KernelPrototype: 函数签名 + buffer 绑定)
  ├─ 设插入点 (IRBuilder 定位到 ret 之前)
  ├─ 取得数组 (lhs/rhs/target IrArray)
  │
  ├─ ★ EmitDotOperation() — 生成矩阵乘 LLVM IR
  │     内部: 策略选择 → tile → EmitSmallGemm → 嵌套循环 IR
  │
  ├─ 打包源码 (LlvmKernelSource)
  ├─ 创元数据 (KernelSpec: 名字/buffer/线程数)
  └─ 返回 KernelDefinition{元数据 + 代码}
```

---

## EmitDotOperation() 逐行解析

`dot_op_emitter.cc:1487-1510`，矩阵乘 IR 生成的统一入口。两条路径（旧 IrEmitter 和新 DotKernelEmitter）都调这个函数。

### 函数签名

```cpp
absl::StatusOr<DotOpWorkGroupDim> EmitDotOperation(
    const HloInstruction& dot,              // HLO 指令 (含形状/维度信息)
    const llvm_ir::IrArray& target_array,   // 结果矩阵 C (输出)
    const llvm_ir::IrArray& lhs_array,      // 左矩阵 A
    const llvm_ir::IrArray& rhs_array,      // 右矩阵 B
    const llvm_ir::IrArray* addend_array,   // 可选的偏置 (仅 GEMV 使用)
    DotOpWorkGroupId work_group_id,         // 并行线程组 ID
    llvm::Value* executable_run_options_value, // 运行时选项指针
    llvm::IRBuilderBase* b,                 // LLVM IR 构造器
    const HloModuleConfig& hlo_module_config, // 编译配置
    const TargetMachineFeatures& target_machine_features, // CPU 向量特性
    bool allow_runtime_calls,               // 是否允许外部库调用
    bool allow_parallelism                  // 是否允许并行执行
);
```

每个参数的作用：

| 参数 | 类型 | 作用 |
|------|------|------|
| `dot` | HloInstruction | 提供矩阵维度 M/K/N、收缩维度信息 |
| `target_array` | IrArray | 结果矩阵 C，含基指针+形状 |
| `lhs_array` | IrArray | 左矩阵 A |
| `rhs_array` | IrArray | 右矩阵 B |
| `addend_array` | IrArray* | 可为 nullptr。非空时表示 C += A×B + addend（仅 GEMV） |
| `work_group_id` | {x,y} | 并行时的线程组坐标，飞腾派单线程为 {0,0} |
| `executable_run_options_value` | Value* | 指向运行时选项结构体的指针 |
| `b` | IRBuilderBase* | 所有 LLVM IR 指令都通过它生成 |
| `hlo_module_config` | HloModuleConfig | 编译配置（含 debug options） |
| `target_machine_features` | TargetMachineFeatures | 向量宽度（NEON=4）、寄存器数量（32）、缓存大小 |
| `allow_runtime_calls` | bool | `true`→可调 Eigen/XNNPACK；`false`→仅 LLVM IR |
| `allow_parallelism` | bool | `true`→可拆分为多个 workgroup 并行执行 |

### 行1: 判断是否为 Batch Dot

```cpp
if (IsBatchDot(dot)) {
    TF_RET_CHECK(addend_array == nullptr);
    return EmitBatchDotOperation(dot, target_array, lhs_array, rhs_array,
                                 work_group_id, executable_run_options_value, b,
                                 hlo_module_config, target_machine_features,
                                 allow_runtime_calls, allow_parallelism);
}
```

`IsBatchDot()` 检查 `dot_dimension_numbers` 中是否有 `lhs_batch_dimensions`（三维矩阵乘，如 `[B,M,K] × [B,K,N]`）。

- Batch dot → `EmitBatchDotOperation()`：拆解为 B 次二维矩阵乘，每次处理一个 batch 切片
- 飞腾派测试用的 `[M,K] × [K,N]` 不是 batch → 跳过，进入下一行

### 行2: 非 Batch Dot 的分发

```cpp
return EmitNonBatchDotOperation(
    DotInfo(dot),                            // 从 HLO 指令提取 DotInfo
    std::string(dot.name()),                 // HLO 指令名(用于调试)
    target_array, lhs_array, rhs_array,
    addend_array,
    work_group_id.x,                          // 只取 x 维度 ID
    executable_run_options_value, b,
    hlo_module_config, target_machine_features,
    allow_runtime_calls, allow_parallelism);
```

`EmitNonBatchDotOperation()` 才是真正干活的地方。它内部创建 `DotOpEmitter` 并调用 `Emit()`：

```
EmitNonBatchDotOperation()
  → DotOpEmitter(dot_info, name, target, lhs, rhs, ...)
  → DotOpEmitter::Emit()
       → switch(strategy):
            kTiledLlvmIrGemm → EmitTiledLlvmIrGemm() → EmitSmallGemm()
            kTiledLlvmIrGemv → EmitTiledLlvmIrGemv()
            kNaiveLlvmIr     → EmitNaiveLlvmIrGemm()
            kEigen           → Eigen matmul
```

### 返回值

`DotOpWorkGroupDim` 是一个结构体，包含 `{x, y}` 两个整数——指示需要多少个并行线程组来执行这个 dot kernel。

- 飞腾派简单 GEMM：返回 `{1, 1}`（单线程）
- 大矩阵多线程：可能返回 `{N, 1}`（N 个线程并行处理不同行）

### 在调用链中的位置

```
EmitKernelDefinition()              ← dot_kernel_emitter.cc
  └─ EmitDotOperation()             ← ★ 本函数, dot_op_emitter.cc:1487
       │
       ├─ IsBatchDot? → EmitBatchDotOperation()
       │    (Batch dot: 逐个 batch 切片处理)
       │
       └─ EmitNonBatchDotOperation()
            (非 Batch: DotOpEmitter → Emit → EmitTiledLlvmIrGemm)
```

本函数是**纯路由层**——不做任何 IR 生成，只判断 dot 类型并分发到正确的下级函数。真正的逻辑在 `EmitNonBatchDotOperation` → `DotOpEmitter::Emit()` 中。

---

## EmitNonBatchDotOperation() 逐行解析

`dot_op_emitter.cc:1140-1160`，非 Batch dot 的 IR 生成入口。`EmitDotOperation()` 在确认不是 Batch dot 后调用此函数。

### 函数签名

```cpp
absl::StatusOr<DotOpWorkGroupDim> EmitNonBatchDotOperation(
    DotInfo dot_info,                       // 矩阵的维度/收缩信息
    std::string hlo_name,                   // HLO 指令名（调试用）
    const llvm_ir::IrArray& target_array,   // 结果矩阵 C
    const llvm_ir::IrArray& lhs_array,      // 左矩阵 A
    const llvm_ir::IrArray& rhs_array,      // 右矩阵 B
    const llvm_ir::IrArray* addend_array,   // 可选的偏置（GEMV 专用）
    llvm::Value* work_group_id,             // 并行线程组 ID
    llvm::Value* executable_run_options_value,
    llvm::IRBuilderBase* b,                 // LLVM IR 构造器
    const HloModuleConfig& hlo_module_config,
    const TargetMachineFeatures& target_machine_features, // CPU 向量特性
    bool allow_runtime_calls,               // 是否允许外部库
    bool allow_parallelism                  // 是否允许并行
);
```

参数与 `EmitDotOperation()` 几乎一致，唯一的区别是 `work_group_id` 已从 `DotOpWorkGroupId{x,y}` 拆为单个 `llvm::Value*`。

### 行1: 类型检查

```cpp
PrimitiveType type = target_array.GetShape().element_type();
TF_RET_CHECK(PRED == type || S8 == type || U8 == type || S16 == type ||
             U16 == type || S32 == type || U32 == type || S64 == type ||
             U64 == type || F16 == type || F32 == type || F64 == type ||
             C64 == type || C128 == type);
```

`TF_RET_CHECK` 是 XLA 的错误宏：条件为 false 时返回错误状态。

检查结果矩阵的元素类型是否在支持列表中。飞腾派的 `f32[512,512]` 是 `F32` 类型——在列表中 ✓。如果传入不支持的 `BF16` 等会直接报错返回。

### 行2: 创建 DotOpEmitter

```cpp
DotOpEmitter dot_emitter(std::move(dot_info), std::move(hlo_name),
                         target_array, lhs_array, rhs_array, addend_array,
                         work_group_id, executable_run_options_value, b,
                         hlo_module_config, target_machine_features,
                         allow_runtime_calls, allow_parallelism);
```

`DotOpEmitter` 是 dot 算子 IR 生成的**核心类**（`dot_op_emitter.cc:220`）。构造函数接收所有参数并存储为成员变量，供 `Emit()` 方法使用。

关键成员变量的用途：

| 成员 | 在 Emit() 中的用途 |
|------|-------------------|
| `dot_info_` | 提供 M/K/N，决定分块策略 |
| `target_machine_features_` | 查向量宽度 → NEON 128-bit → 4×f32 |
| `hlo_module_config_` | 查 force_enable、tile size 等配置 |
| `b_` | 所有 LLVM IR 指令的生成器 |
| `allow_runtime_calls_` | 决定能否走 Eigen 分支 |

特别注意：`target_machine_features_` 是 `EmitNonBatchDotOperation` 的参数，来自 `EmitDotOperation` → 来自 `DotKernelEmitter` 构造函数 → 来自 `ThunkEmitter` → 来自 `CpuCompiler::RunBackend` → 最终来自 `InferTargetMachine()`。整个链条保证了**飞腾派上 target_machine_features 查询到的向量宽度是 NEON 128-bit (4×f32)**。

### 行3: 调用 Emit() 并返回

```cpp
TF_ASSIGN_OR_RETURN(uint64_t x, dot_emitter.Emit());
return DotOpWorkGroupDim{x};
```

`DotOpEmitter::Emit()` 是**所有 IR 生成的实际入口**（`dot_op_emitter.cc:552`）。内部逻辑：

```
DotOpEmitter::Emit()
  ├─ 标量 dot → EmitScalarDot()
  └─ 非标量:
       └─ switch(GetStrategy()):
            ├─ kNaiveLlvmIr     → EmitNaiveLlvmIrGemm()
            ├─ kTiledLlvmIrGemv → EmitTiledLlvmIrGemv()
            ├─ kTiledLlvmIrGemm → EmitTiledLlvmIrGemm()  ← 飞腾派走这条
            │                       ├─ GetGemmTileSize()   ← 我们的修改
            │                       └─ EmitSmallGemm()     ← 分块 IR 生成
            └─ kEigen           → Eigen matmul
```

返回值 `x` 是 workgroup 数量（X 方向）。飞腾派简单 GEMM 返回 1（单线程）。

### 在调用链中的位置

```
EmitDotOperation()
  │
  └─ EmitNonBatchDotOperation()     ← ★ 本函数
       │
       ├─ 类型检查 (F32 等)
       ├─ 创建 DotOpEmitter (汇集所有参数为成员)
       └─ dot_emitter.Emit()
            │
            └─ DotOpEmitter::Emit()  ← 下一层: 策略分发 + IR 生成
```

### 本函数的职责

不做 IR 生成，只做两件事：
1. **类型检查** — 传入不支持的 `BF16` 等直接报错
2. **创建 DotOpEmitter 并调用 Emit()** — 把分散的 14 个参数打包成一个对象，调用统一的 `Emit()` 入口

真正的策略分发、tile 选择、循环 IR 生成都在 `DotOpEmitter::Emit()` 中。本函数是**最后一层纯管理代码**。

---

## DotOpEmitter::Emit() 逐行解析

`dot_op_emitter.cc:553-614`，dot 算子 IR 生成的核心入口。策略选择 + 分派 + 执行全在这里。

### 注释部分：矩阵乘的数学定义

```cpp
// lhs = [L{n-1} x L{n-2} x ... L{0}]
// rhs = [R{m-1} x R{m-2} x ... R{0}]
// L{0} == R{1}  (收缩维度相等)
// output = [L{n-1} x ... L{1} x R{m-1} x ... R{2} x R{0}]
```

注释说明了 HLO dot 的语义：收缩 L 的最后一维 (L{0}) 和 R 的第一维 (R{1})，输出由 L 剩余维度 + R 剩余维度组成。对于二维矩阵 `[M,K] × [K,N]`，输出就是 `[M,N]`。

### 行1: 获取形状

```cpp
const Shape& lhs_shape = lhs_array_.GetShape();
const Shape& rhs_shape = rhs_array_.GetShape();
```

`lhs_array_` 和 `rhs_array_` 是 EmitNonBatchDotOperation 传入并存储在 `DotOpEmitter` 构造函数中的成员变量。

### 行2: 标量检查

```cpp
if (ShapeUtil::IsScalar(lhs_shape) || ShapeUtil::IsScalar(rhs_shape)) {
    TF_RET_CHECK(ShapeUtil::IsScalar(lhs_shape) &&
                 ShapeUtil::IsScalar(rhs_shape));
    TF_RETURN_IF_ERROR(EmitScalarDot());
    return 1;
}
```

处理退化情况：如果操作数是标量（`f32[]` × 标量），不生成循环，直接做一次标量乘加。

`TF_RET_CHECK` 确保两边都是标量（不允许 `[M,K] × f32[]` 这种不一致情况）。

`EmitScalarDot()` 生成一条 `fmul + fadd` 的 LLVM IR 指令。

### 行3: 策略选择 + 分发（核心分叉点）

```cpp
switch (GetNonBatchDotImplementationStrategy(hlo_module_config_, dot_info_,
                                             target_machine_features_,
                                             allow_runtime_calls_)) {
```

`GetNonBatchDotImplementationStrategy()` 在 `Emit()` 中被**再次调用**。注意这里传的 `allow_runtime_calls_` 是 `EmitNonBatchDotOperation` 传入的，来自 `EmitDotOperation`，来自 `DotKernelEmitter`——在那里 `allow_runtime_calls=false`。但在 `ThunkEmitter::EmitDotThunk` 中调用时传的是 `true`。

**两条路径的策略可能不同**：
- `DotKernelEmitter` 路径：`allow_runtime_calls=false` → 不会选 `kEigen`
- `ThunkEmitter` 路径：`allow_runtime_calls=true` → 可能选 `kEigen`

但实际上 ThunkEmitter 在策略选择后已经分叉了（分支A vs 分支B），分支A 才进入 DotKernelEmitter，所以 Emit() 中再次选策略时只会在 Naive/Gemv/Gemm 中。

### case kNaiveLlvmIr: 朴素三重循环

```cpp
case DotImplementationStrategy::kNaiveLlvmIr:
    EmitNaiveLlvmIrGemm();
    return 1;
```

适用于极小的矩阵（≤3×3 或极小尺寸）。直接生成 `for-i { for-j { sum += A[i,k]*B[k,j] } }` 的三重标量循环，不做分块，不做向量化。返回 1 个 workgroup。

### case kTiledLlvmIrGemv: 分块矩阵×向量

```cpp
case DotImplementationStrategy::kTiledLlvmIrGemv:
    return EmitTiledLlvmIrGemv();
```

适用于 M=1 或 N=1（矩阵×向量）。支持 bias 融合（`C = A×b + addend`）。返回值可能是多个 workgroups（可分块并行）。

### case kTiledLlvmIrGemm: 分块矩阵×矩阵 ★ 我们优化这条

```cpp
case DotImplementationStrategy::kTiledLlvmIrGemm:
    fprintf(stderr, "DOT_IR_DUMP: entering kTiledLlvmIrGemm path\\n");
    EmitTiledLlvmIrGemm();
    // Dump LLVM IR to file (调试用)
    return 1;
```

飞腾派的矩阵乘走这条。`EmitTiledLlvmIrGemm()` 执行：
1. 查 `vector_register_num_elements(F32)` → 4 (NEON 128-bit)
2. 调 `GetGemmTileSize()` → (8,8,1) [我们的修改]
3. 调 `EmitSmallGemm(512,512,512, max_vector=4, tile=(8,8,1), ...)`
4. `EmitSmallGemm` 生成 M→N→K 三层循环 + tile_m×tile_k 内层 NEON FMLA

中间的 `fprintf` 和 dump 是我们之前加的调试代码。

### case kEigen: 外部库调用

```cpp
case DotImplementationStrategy::kEigen:
    TF_RETURN_IF_ERROR(EmitCallToRuntime());
    return 1;
```

`EmitCallToRuntime()` 委托给 Eigen（或 XNNPACK）计算。不生成 LLVM IR——生成的是运行时库调用的桩代码。

### 返回值

所有 case 返回 `uint64_t`（workgroup 的 X 方向数量）。飞腾派单线程 GEMM 返回 1。

### 在调用链中的位置

```
EmitNonBatchDotOperation()
  └─ dot_emitter.Emit()                   ← ★ 本函数
       │
       ├─ IsScalar? → EmitScalarDot()
       │
       └─ switch(GetStrategy()):
            ├─ kNaiveLlvmIr     → EmitNaiveLlvmIrGemm()
            ├─ kTiledLlvmIrGemv → EmitTiledLlvmIrGemv()
            ├─ kTiledLlvmIrGemm → EmitTiledLlvmIrGemm()
            │                       └─ EmitSmallGemm() [下一层]
            └─ kEigen           → EmitCallToRuntime()
```

### 本函数的职责

**策略分发 + 执行**。DotOpEmitter 构造时存储了所有参数，Emit() 中：
1. 再次确认策略（可能和 ThunkEmitter 层选的不同）
2. 根据策略调用对应的 Emit 函数
3. 每个 Emit 函数内部生成对应的 LLVM IR

**从本层往下，不再有管理层代码——全部是 LLVM IR 生成代码。**

---

## EmitTiledLlvmIrGemm() 逐行解析

`dot_op_emitter.cc:361-408`，分块矩阵乘 IR 生成。**我们修改的 GetGemmTileSize() 在这里被调用。**

### 行1: 获取基本信息

```cpp
PrimitiveType primitive_type = dot_info_.result_shape.element_type();
MatMultDims mat_mult_dims = GetMatMultDims();
```

`primitive_type` — 结果矩阵的元素类型（飞腾派用 `F32`）。

`GetMatMultDims()` 解析矩阵乘法维度（`MatMultDims{m, k, n, lhs_column_major}`）。从 `dot_info_` 的 `lhs_shape`/`rhs_shape`/`result_shape` 中提取实际的 M/K/N 值。飞腾派 `f32[512,512]×f32[512,512]` → `m=512, k=512, n=512`。

### 行2: 获取矩阵基指针

```cpp
llvm::Value* lhs = lhs_array_.GetBasePointer();
llvm::Value* rhs = rhs_array_.GetBasePointer();
llvm::Value* target = target_array_.GetBasePointer();
int64_t m = mat_mult_dims.m;
int64_t k = mat_mult_dims.k;
int64_t n = mat_mult_dims.n;
```

`GetBasePointer()` 返回 LLVM Value——指向矩阵数据的裸指针（`ptr` 类型）。后续所有 load/store 都从这个基指针计算偏移。

### 行3: 处理列主序

```cpp
if (mat_mult_dims.lhs_column_major) {
    std::swap(lhs, rhs);
    std::swap(m, n);
}
```

XLA 默认使用 Row-Major（行优先）布局。如果是列主序（Column-Major），交换交换 lhs↔rhs 和 m↔n，把问题转回 `Row×Row` 的形式。

飞腾派 HLO 测试用 Row-Major → 跳过这步。

### 行4: 清零结果矩阵

```cpp
int64_t size_bytes = m * n * ShapeUtil::ByteSizeOfPrimitiveType(primitive_type);
b_->CreateMemSet(target, b_->getInt8(0), size_bytes, llvm::MaybeAlign(1));
```

`m * n * 4` (F32=4字节)。`CreateMemSet` 生成 LLVM `memset` 内建调用的 IR：

```llvm
call void @llvm.memset.p0.i64(ptr %target, i8 0, i64 1048576, i1 false)
; 512×512×4 = 1MB 清零
```

### 行5: 查询向量宽度 ★ 关键

```cpp
int64_t max_target_vector_width =
    target_machine_features_.vector_register_num_elements(
        *b_->GetInsertBlock()->getParent(), primitive_type);
```

`vector_register_num_elements(F32)` 通过 LLVM TTI (TargetTransformInfo) 查询本机 CPU 向量寄存器能装多少个 F32：

| CPU | 向量寄存器 | F32 个数 | 返回值 |
|-----|----------|:------:|:------:|
| 飞腾派 NEON | 128-bit | 128/32=4 | **4** |
| x86 AVX2 | 256-bit | 256/32=8 | 8 |
| x86 AVX512 | 512-bit | 512/32=16 | 16 |

这个值传给 `EmitSmallGemm` 决定每个向量处理多少个 F32。

### 行6: 获取分块大小 ★ 我们的修改

```cpp
int64_t tile_size_m, tile_size_k, tile_size_n_in_vector_width;
std::tie(tile_size_m, tile_size_k, tile_size_n_in_vector_width) =
    GetGemmTileSize();
```

`GetGemmTileSize()` 返回三个分块参数：

| 参数 | 含义 | 飞腾派值 | Broadwell 值 |
|------|------|:--:|:--:|
| `tile_size_m` | M 方向分块大小 | **8** | 11 |
| `tile_size_k` | K 方向分块大小 | **8** | 9 |
| `tile_size_n_in_vector_width` | N 方向的向量数 | **1** | 1 |

`tile_size_n_in_vector_width` = 1 意味着 N 方向每次处理 `1 × max_vector_width` = `1 × 4` = 4 个元素。

我们的修改就是在这个函数里：检测 `vector_register_byte_size ≤ 16`（=NEON）时返回 `(8,8,1)`，否则返回 Broadwell 默认 `(11,9,1)`。

`std::tie` 是 C++17 的结构化绑定式解包，把 tuple 的三个值分别赋给三个变量。

### 行7: 调用 EmitSmallGemm ★ IR 生成

```cpp
EmitSmallGemm(
    /*scalar_type=*/primitive_type,           // F32
    /*m=*/m, /*k=*/k, /*n=*/n,               // 512, 512, 512
    /*max_vectorization_width=*/max_target_vector_width,    // 4
    /*max_vector_count=*/tile_size_n_in_vector_width,       // 1
    /*min_vectorization_width=*/std::min<int64_t>(4, max_target_vector_width), // 4
    /*tile_size_m=*/tile_size_m, /*tile_size_k=*/tile_size_k, // 8, 8
    /*lhs=*/lhs, /*rhs=*/rhs, /*result=*/target,             // 矩阵指针
    b_, hlo_module_config_);
```

这是**真正的 LLVM IR 生成调用**。`EmitSmallGemm()` 在 `tiled_dot_emitter.cc:1054`，内部创建 `TiledSmallGemmEmitter` 并调用 `Emit()`，生成三层嵌套循环 + 内层 NEON FMLA 的完整 LLVM IR。

传入 `EmitSmallGemm` 的参数的物理含义：
- 每层 K 循环遍历 8 个 K 元素
- 每个 N 向量处理 4 个 f32（NEON 128-bit）
- 最内层做 8×8=64 次 FMA

### 行8: dump LLVM IR（调试用）

```cpp
{
    std::string ir_str;
    llvm::raw_string_ostream rso(ir_str);
    b_->GetInsertBlock()->getModule()->print(rso, nullptr);
    FILE* f = fopen("/tmp/dot_kernel.ll", "w");
    if (f) { fwrite(ir_str.data(), 1, ir_str.size(), f); fclose(f); }
}
```

调试代码——把当前 LLVM Module 序列化为文本写入 `/tmp/dot_kernel.ll`。

### 在调用链中的位置

```
DotOpEmitter::Emit()
  └─ case kTiledLlvmIrGemm:
       └─ EmitTiledLlvmIrGemm()           ← ★ 本函数
            │
            ├─ GetMatMultDims()            → M=512, K=512, N=512
            ├─ 清零目标矩阵                 → memset(1MB)
            ├─ ★ GetGemmTileSize()          → (8,8,1) [我们的修改]
            └─ EmitSmallGemm()              → 生成分块循环 IR [下一层]
```

### 本函数的职责

**连接层**——从 DotOpEmitter 的策略分发到 TiledSmallGemmEmitter 的 IR 生成之间的桥梁。做三件事：
1. 解析矩阵维度 (M/K/N) 和向量宽度 (NEON=4)
2. 获取分块大小 (8,8,1) —— **我们的优化在这里生效**
3. 调用 `EmitSmallGemm()` —— 把参数传入真正的 IR 生成器

---

## EmitSmallGemm() 逐行解析

`tiled_dot_emitter.cc:1054-1076`，分块 GEMM 的**最后一层管理层**。创建配置并启动真正的循环 IR 生成。

### 行1: 创建 TiledSmallGemmEmitter::Config

```cpp
TiledSmallGemmEmitter::Config config(
    /*scalar_type=*/scalar_type,             // F32
    TiledSmallGemmEmitter::Dimensions{       // M=512, K=512, N=512
        /*m=*/m, /*k=*/k, /*n=*/n},
    /*max_vectorization_width=*/max_vectorization_width,    // 4 (NEON)
    /*max_vector_count=*/max_vector_count,    // 1
    /*min_vectorization_width=*/min_vectorization_width,    // 4
    /*tile_size_m=*/tile_size_m,             // 8 [我们的修改]
    /*tile_size_k=*/tile_size_k);            // 8 [我们的修改]
```

`Config` 是 `TiledSmallGemmEmitter` 的内部结构体，把分散的 9 个参数打包成一个对象：

```cpp
struct Config {
    PrimitiveType scalar_type;
    Dimensions dims;              // {M, K, N}
    int64_t max_vectorization_width;   // NEON=4, AVX=8
    int64_t max_vector_count;          // tile_n_in_vector_width
    int64_t min_vectorization_width;   // 最小向量宽度(处理 N 尾部)
    int64_t tile_size_m, tile_size_k;  // 分块大小
};
```

`Config` 有两个辅助方法在后续使用：
- `GetCacheKey()` — 生成缓存键（相同参数可用缓存版本）
- `dims()` — 返回 Dimensions 结构体

### 行2: 生成 Outlined Kernel

```cpp
KernelSupportLibrary::EmitAndCallOutlinedKernel(
    module_config, b, config.GetCacheKey(), lhs, rhs, result,
    [&](llvm::Value* lhs, llvm::Value* rhs, llvm::Value* result) {
        TiledSmallGemmEmitter small_gemm_emitter(config, lhs, rhs, result, b);
        small_gemm_emitter.Emit();
    });
```

**关键设计**：`EmitAndCallOutlinedKernel` 把 GEMM 的 IR 生成为一个**独立的 LLVM 函数**（而非内联在调用点）。

为什么这样做：
1. **缓存复用** — 相同参数（M/K/N/tile）的 GEMM 用同一个编译好的函数，不需要每次 JIT
2. **单独优化** — LLVM 优化器可以专注于这个函数的向量化和调度
3. **减小代码体积** — 避免调用点展开大段循环代码

生成的 IR 结构：

```llvm
; 外部生成一个独立函数
define void @gemm_512_512_512_f32_tile8x8(...) {
    ; M→N→K 三层循环 + tile_m×tile_k 内层 FMA
    ; ← TiledSmallGemmEmitter::Emit() 在这里生成
}

; 调用点只生成一次函数调用
call void @gemm_512_512_512_f32_tile8x8(%lhs, %rhs, %result)
```

lambda `[&](lhs, rhs, result) { ... }` 是实际的 IR 生成回调。`EmitAndCallOutlinedKernel` 内部：
1. 检查缓存：`config.GetCacheKey()` 对应的函数是否已存在
2. 未缓存：创建新 LLVM 函数 → 调 lambda 生成循环体 → 注册到模块
3. 已缓存：直接调已有的函数
4. 在调用点生成 `call @gemm_...` 指令

### 行3: TiledSmallGemmEmitter::Emit()

```cpp
TiledSmallGemmEmitter small_gemm_emitter(config, lhs, rhs, result, b);
small_gemm_emitter.Emit();
```

`TiledSmallGemmEmitter` 构造时接收 Config + 矩阵指针 + IRBuilder。`Emit()` 调用链：

```
Emit()
  → HandleResiduesOnN()       // 处理 N 方向对齐
    → HandleResiduesOnK()     // 处理 K 方向分块 (含余数)
      → HandleResiduesOnM()   // 处理 M 方向分块 (含余数)
        → EmitTiledGemm()     // 生成三层循环 + FMA ★ 下一层
```

### 函数参数沿革

```
上级 EmitTiledLlvmIrGemm 传来的:
  max_vectorization_width = vector_register_num_elements(F32)  // NEON=4
  max_vector_count        = tile_size_n_in_vector_width         // 1
  min_vectorization_width = min(4, max_vectorization_width)     // 4
  tile_size_m/tile_size_k = GetGemmTileSize()                   // (8,8,1)

传入本函数 → 打包为 Config → 传入 TiledSmallGemmEmitter → 生成循环 IR
```

### 在调用链中的位置

```
EmitTiledLlvmIrGemm()
  └─ EmitSmallGemm()                    ← ★ 本函数
       │
       ├─ Config config(M,K,N, vector=4, tile=(8,8))
       │
       └─ KernelSupportLibrary::EmitAndCallOutlinedKernel()
            └─ lambda:
                 ├─ TiledSmallGemmEmitter(config, lhs, rhs, result)
                 └─ small_gemm_emitter.Emit()  → 下一层
```

### 本函数的职责

**配置打包 + 缓存管理**。不做循环生成，只做两件事：
1. 把所有参数打包成 `Config` 对象
2. 通过 `EmitAndCallOutlinedKernel` 缓存/生成独立的 LLVM 函数

实际的循环 IR 生成在 `TiledSmallGemmEmitter::Emit()` → `EmitTiledGemm()` 中。

---

## EmitTiledGemm() 逐行解析

`tiled_dot_emitter.cc:969-1005`，**真正的 LLVM IR 生成层**。生成 M→N→K 三层循环 + tile_m×tile_k 次 NEON FMLA。

### 函数签名

```cpp
void EmitTiledGemm(
    VectorIrBuilder* vsl,          // 向量 IR 构造器 (NEON: 4×f32)
    int64_t tile_size_k,           // K 方向分块大小 = 8
    llvm::Value* k_start, k_end,   // K 循环范围
    llvm::Value* n_start, n_end,   // N 循环范围  
    int64_t tile_size_m,           // M 方向分块大小 = 8
    llvm::Value* m_start, m_end);  // M 循环范围
```

`vsl` 是整个函数的核心——它封装了向量类型 `<4 × float>` 和所有向量操作（load/store/mul/add/shuffle）。飞腾派上 `vsl->vector_size() = 4`。

### 循环结构概览

生成的 LLVM IR 对应三层嵌套循环：

```
for m_i in M_range step tile_m:           // 最外层
  for n_i in N_range step vector_size:    // 中层 (每次 4 列)
    for k_i in K_range step tile_k:       // 最内层
      // 核心: tile_m × tile_k 次向量 FMA
```

### 第1层: M 方向循环（最外层）

```cpp
ksl_.For("dot.m", m_start, m_end, tile_size_m, [&](llvm::Value* m_i) {
```

`ksl_` 是 `KernelSupportLibrary`——生成 LLVM 循环的辅助类。`For("dot.m", ...)` 生成：

```llvm
br label %dot.m.header
dot.m.header:
  %m_i = phi i64 [%m_start, %entry], [%m_next, %dot.m.latch]
  %m_cond = icmp slt i64 %m_i, %m_end
  br i1 %m_cond, label %dot.m.body, label %dot.m.exit
dot.m.body:
  ; ← 下面的代码在这里
```

### 第1层内部: 创建 result 和 lhs 的 MemoryTile

```cpp
MemoryTile result_memory_tile(vsl, b_, result_, dims().n(),
                              /*major_dim_offset=*/m_i,
                              /*tile_size_along_major_dim=*/tile_size_m);
MemoryTile lhs_memory_tile(vsl, b_, lhs_, dims().k(),
                           /*major_dim_offset=*/m_i,
                           /*tile_size_along_major_dim=*/tile_size_m);
```

`MemoryTile` 是矩阵的一个"视图"——从第 `m_i` 行开始、连续 `tile_size_m`(=8) 行的一个子矩阵。

- `result_memory_tile` — 结果矩阵 C 的 tile（M×N 方向，8 行 × 512 列）
- `lhs_memory_tile` — 左矩阵 A 的 tile（M×K 方向，8 行 × 512 列）

`MemoryTile::LoadTile(n_i)` 从 `n_i` 列开始加载 `tile_size_m` 个向量（每行一个 `<4×f32>`）。

`MemoryTile::StoreTile(vectors, n_i)` 把向量存回去。

### 第2层: N 方向循环

```cpp
ksl_.For("dot.n", n_start, n_end, vsl->vector_size(), [&](llvm::Value* n_i) {
```

步长 = `vsl->vector_size()` = 4。每次循环处理 N 方向的 4 列（对应一个 NEON 128-bit 向量）。

### 第2层内部: 加载 result tile

```cpp
TileVariable result_tile_var(vsl, result_memory_tile.LoadTile(n_i));
```

`LoadTile(n_i)` 从 result 矩阵的 `(m_i, n_i)` 位置加载 `tile_size_m`(=8) 个向量到 LLVM 寄存器：

```
result_tile[0] = load <4 x float> from &C[m_i+0, n_i]   // NEON: ldr q0
result_tile[1] = load <4 x float> from &C[m_i+1, n_i]   // NEON: ldr q1
...
result_tile[7] = load <4 x float> from &C[m_i+7, n_i]   // NEON: ldr q7
```

`TileVariable` 把这些向量存在栈上的 `alloca` 变量中（LLVM 后续的 mem2reg pass 会转为 SSA 寄存器）。

### 第3层: K 方向循环（最内层）

```cpp
ksl_.For("dot.k", k_start, k_end, tile_size_k, [&](llvm::Value* k_i) {
```

步长 = `tile_size_k` = 8。每次循环处理 K 方向的 8 行（对应 A 矩阵的 8 个标量 × B 矩阵的 8 行向量）。

### 第3层内部: 加载 RHS tile（B 矩阵）

```cpp
MemoryTile rhs_memory_tile(vsl, b_, rhs_, dims().n(), k_i, tile_size_k);
std::vector<llvm::Value*> rhs_tile = rhs_memory_tile.LoadTile(n_i);
```

从 B 矩阵的 `(k_i, n_i)` 位置加载 `tile_size_k`(=8) 个向量：

```
rhs_tile[0] = load <4 x float> from &B[k_i+0, n_i]   // B 的第 k 行，第 n 列
rhs_tile[1] = load <4 x float> from &B[k_i+1, n_i]
...
rhs_tile[7] = load <4 x float> from &B[k_i+7, n_i]
```

每个向量是一行 B 矩阵的 4 个元素（NEON 128-bit = 4×f32）。

### 第3层内部: 加载 LHS tile（A 矩阵）并广播

```cpp
std::vector<std::vector<llvm::Value*>> lhs_tile =
    lhs_memory_tile.LoadBroadcastTile(k_i, tile_size_k);
```

`LoadBroadcastTile` 做两件事：
1. 从 A 矩阵加载 `tile_size_m × tile_size_k` 个**标量**（8×8 = 64 个 f32）
2. 每个标量广播为一个向量（`<f32>` → `<4×f32>`，4 个 lane 都是同一个值）

```
lhs_tile[0][0] = <a00, a00, a00, a00>  // A[m+0,k+0] 广播
lhs_tile[0][1] = <a01, a01, a01, a01>  // A[m+0,k+1] 广播
...
lhs_tile[7][7] = <a77, a77, a77, a77>  // A[m+7,k+7] 广播
```

### 第3层内部: result 双循环 FMA ★ 核心计算

```cpp
std::vector<llvm::Value*> result_tile = result_tile_var.Get();
for (int64_t r_m_i = 0; r_m_i < tile_size_m; r_m_i++) {
    for (int64_t r_k_i = 0; r_k_i < tile_size_k; r_k_i++) {
        result_tile[r_m_i] =
            vsl->MulAdd(lhs_tile[r_m_i][r_k_i], rhs_tile[r_k_i],
                        result_tile[r_m_i]);
    }
}
```

`tile_m × tile_k` = 8×8 = 64 次 `vsl->MulAdd()`。`MulAdd(a, b, c)` 生成 LLVM IR：

```llvm
%mul = fmul <4 x float> %lhs_tile[i][k], %rhs_tile[k]
%sum = fadd <4 x float> %mul, %result_tile[i]
```

LLVM 优化器会把它合并为一条 NEON FMLA：

```
fmla v0.4s, v1.4s, v2.s[k]
; v0[i] += v1[i] * v2[k]   (i=0..3, 4 个 lane 同时计算)
```

存回 `result_tile_var`：
```cpp
result_tile_var.Set(result_tile);
```

### 第2层末尾: 存回 result

```cpp
result_memory_tile.StoreTile(result_tile_var.Get(), n_i);
```

把 K 循环全部计算完后的 8 个向量存回 result 矩阵：

```
store <4 x float> result_tile[0] to &C[m_i+0, n_i]  // NEON: str q0
store <4 x float> result_tile[1] to &C[m_i+1, n_i]  // NEON: str q1
...
```

### 生成的 LLVM IR 完整结构（飞腾派 512³, tile (8,8,1)）

```llvm
define void @gemm_512_f32(ptr %lhs, ptr %rhs, ptr %result) {
dot.m:
  for m_i in 0..512 step 8:                     ; 64 次外层迭代
    ; 创建 result 和 lhs 的 MemoryTile (8 行视图)

    dot.n:
      for n_i in 0..512 step 4:                 ; 128 次中层迭代
        ; 加载 result_tile[0..7] (8 个 <4×f32>)

        dot.k:
          for k_i in 0..512 step 8:             ; 64 次内层迭代
            ; 加载 rhs_tile[0..7] (8 个 <4×f32>)
            ; 加载 lhs_tile[0..7][0..7] (64 个广播标量)

            ; 核心: 64 次 FMA
            result_tile[0] += lhs[0][0]*rhs[0] + ... + lhs[0][7]*rhs[7]
            result_tile[1] += lhs[1][0]*rhs[0] + ... + lhs[1][7]*rhs[7]
            ...

        ; 存回 result_tile[0..7]
```

### 本函数的职责

**LLVM IR 的最深层**。生成三层嵌套循环（M→N→K）+ 内层 tile_m×tile_k 次向量 FMA。以下结合具体例子逐步解析。

## 结合具体例子的逐行解析

**示例**: `C[16,12] = A[16,16] × B[16,12]`（f32），tile=(8,8,1)，NEON 向量宽度=4

### 调用上下文

`EmitTiledGemm` 被 `HandleResiduesOnM` 调用两次：
- 第一次: `m_start=0, m_end=16`（16 行完整对齐 8，一步处理完）
- K 方向: `k_start=0, k_end=16`（16 列对齐 8，两步处理完）
- N 方向: `n_start=0, n_end=12`→一步步降级向量宽度

最终进入 `EmitTiledGemm(vsl, tile_k=8, k_start=0, k_end=16, n_start=0, n_end=8, tile_m=8, m_start=0, m_end=16)`

---

### 第1层: M 循环 → 两个 8 行的块

```cpp
ksl_.For("dot.m", /*m_start=*/0, /*m_end=*/16, /*step=*/8, lambda);
```

迭代 2 次: `m_i = 0, 8`。每次处理 8 行。

**迭代1 (m_i=0)**: 创建 A 和 C 的子矩阵视图（行 0-7）

```cpp
// result 矩阵 (16×12) 的子视图: 行 0-7, 所有 12 列
MemoryTile result_tile(vsl, result, /*minor_dim_size=*/12,
                       /*major_offset=*/0, /*tile_size=*/8);

// A 矩阵 (16×16) 的子视图: 行 0-7, 所有 16 列
MemoryTile lhs_tile(vsl, lhs, /*minor_dim_size=*/16,
                    /*major_offset=*/0, /*tile_size=*/8);
```

`MemoryTile` 不执行任何 LLVM 指令——只记录"从第 m_i 行开始，有 tile_m 行，每行 minor_dim_size 个元素"。实际的 load/store 在 `LoadTile`/`StoreTile` 时发生。

**迭代2 (m_i=8)**: 同样创建行 8-15 的子视图。两次迭代覆盖全部 16 行。

---

### 第2层: N 循环 → 每次 4 列

```cpp
ksl_.For("dot.n", /*n_start=*/0, /*n_end=*/8, /*step=*/4, lambda);
```

步长 4 = `vsl->vector_size()`。对于 N=12 的矩阵，`HandleResiduesOnN` 先处理能整除 4 的部分 (8列)，再降级处理余数 (4列)。

**迭代1 (n_i=0)**: 处理列 0-3

```cpp
// 从 result 矩阵加载 8 个向量 — 每个向量是 4×f32
TileVariable result_tile_var(vsl, result_tile.LoadTile(/*n_i=*/0));
```

`LoadTile(0)` 生成 8 条 LLVM load 指令：

```llvm
%c0 = load <4 x float>, ptr @C_row0_col0   ; C[0,0..3]: c00,c01,c02,c03
%c1 = load <4 x float>, ptr @C_row1_col0   ; C[1,0..3]: c10,c11,c12,c13
%c2 = load <4 x float>, ptr @C_row2_col0   ; C[2,0..3]
...
%c7 = load <4 x float>, ptr @C_row7_col0   ; C[7,0..3]
```

飞腾派 NEON: 每条生成 `ldr q0, [x0]` 指令，加载 128-bit（4×f32）。

`TileVariable` 把 8 个向量存在栈上的 `alloca` 变量中。

**迭代2 (n_i=4)**: 处理列 4-7，流程完全相同。

---

### 第3层: K 循环 → 每次 8 行

```cpp
ksl_.For("dot.k", /*k_start=*/0, /*k_end=*/16, /*step=*/8, lambda);
```

迭代 2 次: `k_i = 0, 8`。每次 8 行 K 方向。

#### 迭代1 (k_i=0): K 方向 0-7

**3a: 加载 B 矩阵的子块**

```cpp
MemoryTile rhs_tile(vsl, b_, rhs_, /*minor_dim_size=*/12,
                    /*major_offset=*/0, /*tile_size=*/8);
std::vector<llvm::Value*> rhs = rhs_tile.LoadTile(/*n_i=*/0);
```

从 `B[0..7, 0..3]` 加载 8 个向量：

```
rhs[0] = <b00, b01, b02, b03>   ← B 第 0 行, 列 0-3
rhs[1] = <b10, b11, b12, b13>   ← B 第 1 行, 列 0-3
...
rhs[7] = <b70, b71, b72, b73>   ← B 第 7 行, 列 0-3
```

8 条 `ldr qN, [xN]` NEON 指令。

**为什么是 8 个向量**: K tile=8，需要 8 行 B 的数据来和 A 的 8 列做内积。

**3b: 加载 A 矩阵子块并广播**

```cpp
auto lhs = lhs_tile.LoadBroadcastTile(/*k_i=*/0, /*tile_k=*/8);
```

从 `A[0..7, 0..7]` 加载 64 个标量，每个广播为 `<4×f32>` 向量：

```
lhs[0][0] = <a00, a00, a00, a00>   ← A[0,0]，广播到 4 个 lane
lhs[0][1] = <a01, a01, a01, a01>   ← A[0,1]，广播到 4 个 lane
...
lhs[0][7] = <a07, a07, a07, a07>   ← A[0,7]
lhs[1][0] = <a10, a10, a10, a10>   ← A[1,0]
...
lhs[7][7] = <a77, a77, a77, a77>   ← A[7,7]
```

每个标量通过 `insertelement` + `shufflevector` 广播。64 个标量 = 64 次 NEON `dup` 或 `ld1r` 操作。

**3c: 核心计算（8×8=64 次 FMA）**

```cpp
auto result_tile = result_tile_var.Get();
for (int r_m = 0; r_m < 8; r_m++) {       // M 方向 8 行
    for (int r_k = 0; r_k < 8; r_k++) {   // K 方向 8 列
        result_tile[r_m] = vsl->MulAdd(lhs[r_m][r_k], rhs[r_k],
                                        result_tile[r_m]);
    }
}
```

飞腾派 NEON 上，这是 64 条 FMA 指令（每次 4 个 f32 同时乘加）：

```llvm
; r_m=0, r_k=0: C[0] += A[0,0] × B[0]
%tmp0 = fmul <4×f32> <a00,a00,a00,a00>, <b00,b01,b02,b03>
%c0_new = fadd <4×f32> %c0, %tmp0
; → NEON: fmla v0.4s, v1.4s, v2.s[0]

; r_m=0, r_k=1: C[0] += A[0,1] × B[1]
; → NEON: fmla v0.4s, v1.4s, v2.s[1]

; ... 共 64 次
```

**计算公式**:
```
C[0,0] += a00×b00 + a01×b10 + a02×b20 + ... + a07×b70
C[0,1] += a00×b01 + a01×b11 + a02×b21 + ... + a07×b71
C[0,2] += a00×b02 + a01×b12 + a02×b22 + ... + a07×b72
C[0,3] += a00×b03 + a01×b13 + a02×b23 + ... + a07×b73

C[1,0..3] += a10×B[0] + a11×B[1] + ... + a17×B[7]
...
C[7,0..3] += a70×B[0] + a71×B[1] + ... + a77×B[7]
```

**结果保存**:
```cpp
result_tile_var.Set(result_tile);  // 更新 alloca 中的 8 个向量
```

#### 迭代2 (k_i=8): K 方向 8-15

重复上述过程，但加载 `B[8..15, 0..3]` 和 `A[0..7, 8..15]`。

完成 K 方向全部迭代后，C[0..7, 0..3] 已累加完所有 16 个 K 元素。

---

### 第2层末尾: 存回 C

```cpp
result_tile.StoreTile(result_tile_var.Get(), /*n_i=*/0);
```

8 条 `str qN, [xN]` NEON 指令，把 8 个完成计算的向量写回 C 矩阵：

```llvm
store <4×f32> %c0, ptr @C_row0_col0    ; NEON: str q0, [x0]
store <4×f32> %c1, ptr @C_row1_col0    ; NEON: str q1, [x1]
...
store <4×f32> %c7, ptr @C_row7_col0    ; NEON: str q7, [x7]
```

---

### 完整执行过程（16×16×12, tile=8,8,1）

```
M 循环: m_i=0
  N 循环: n_i=0 (列 0-3)
    K 循环: k_i=0 (行 0-7)
      加载 B[0..7, 0..3] → 8 个 NEON 向量
      加载 A[0..7, 0..7] → 64 个广播标量
      64 次 FMA → C[0..7, 0..3] 部分累加
    K 循环: k_i=8 (行 8-15)
      加载 B[8..15, 0..3] → 8 个 NEON 向量
      加载 A[0..7, 8..15] → 64 个广播标量
      64 次 FMA → C[0..7, 0..3] 累加完成
    存回 C[0..7, 0..3]
  N 循环: n_i=4 (列 4-7)
    ... 相同流程 ...
  N 循环: n_i=8 (列 8-11, 余数降级为标量)
    ... 逐个标量处理 ...

M 循环: m_i=8
  ... 处理 C[8..15, 0..12]，流程同上 ...

总计:
  M 方向: 2 个块 × N 方向: 3 个块 × K 方向: 2 个块 = 12 次 EmitTiledGemm 调用
  每次生成: 8+8+64 = 80 条 NEON load/store + 64 条 NEON FMLA
  全矩阵: ~960 条 NEON load/store + ~768 条 NEON FMLA
```

**飞腾派上每条 NEON FMLA 完成 4 个 f32 乘加，等效于 4 条标量指令。**```
