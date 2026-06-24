# 飞腾派 XLA CPU 后端 — 性能基线报告

日期: 2026-06-25 (更新: 添加 XLA 端到端测试)
CPU: Phytium FTC664 x2 + FTC310 x2 (ARMv8, NEON 128-bit)
LLVM CPU Model: neoverse-n1 (XLA InferTargetMachine 自动选择)
编译器: clang-14 + gcc-toolchain, -O2 -march=armv8-a
系统: Ubuntu 22.04.5 LTS, glibc 2.35

## 关键算子基线（朴素 C++ 实现）

| 算子 | 规模 | 延迟 | 吞吐 | 重复次数 |
|------|------|------|------|---------|
| GEMM | f32[128×128]×f32[128×128] | 13.114 ms | 0.32 GFLOPS | 3 |
| LayerNorm | f32[128×128] | 88.742 us | - | 1000 |
| GELU | f32[4096] | 243.937 us | - | 5000 |
| Softmax | f32[128×128] | 273.873 us | - | 500 |

## 系统信息

```
处理器: Phytium FTC664 x2 + FTC310 x2
CPU implementer: 0x70
CPU part: 0x664 (大核), 0x303 (小核)
内核: Linux 5.10.209-phytium-embedded-v2.2
LLVM Host CPU: generic
IsPhytiumCpu(): true
```

## XLA 端到端测试（优化后，2026-06-25）

通过 `run_hlo_module` 在飞腾派上运行，HLO 经完整 XLA CPU 后端编译为 aarch64 机器码后执行。
测试版本: SLP 向量化启用 + ARM GEMM tile (8,8,1) + GEMV factor (4) + `-mcpu=neoverse-n1`

| 算子 | 规模 | XLA 编译+执行 | Interpreter | 加速比 |
|------|------|-------------|-------------|--------|
| GEMM | f32[128×128]×[128×128] | 13.2ms | 106.6ms | **7.6x** |
| ReLU | f32[4096] | 63.4ms | 0.74ms | — |
| LayerNorm | f32[128×128] | 228.6ms | 9.8ms | — |
| Softmax | f32[128×128] | 590.8ms | 57.6ms | — |

注: XLA 时间含每次迭代重新编译的开销（`run_hlo_module` 行为），
简单算子编译时间远大于执行时间。GEMM 是 LLM 推理最核心算子，加速比最有意义。
所有 20 次迭代 0 失败，CPU vs Interpreter 结果一致（正确性验证通过）。

## 备注

1. 本基线使用朴素 C++ 循环实现，未使用 NEON 内联汇编或 intrinsics
2. GEMM 为三重循环实现，未使用分块/向量化优化
3. 本基线的意义：提供飞腾派硬件上的朴素实现性能参考值
4. 后续 XLA 优化后的性能应与本基线对比，验证优化效果
5. XLA 使用 -mcpu=neoverse-n1 进行 LLVM 后端指令调度
6. XLA 端到端测试已验证: `run_hlo_module` 交叉编译→飞腾派运行→HLO编译→正确执行
