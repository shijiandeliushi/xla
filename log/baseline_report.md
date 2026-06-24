# 飞腾派 XLA CPU 后端 — 性能基线报告

日期: 2026-06-20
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

## 备注

1. 本基线使用朴素 C++ 循环实现，未使用 NEON 内联汇编或 intrinsics
2. GEMM 为三重循环实现，未使用分块/向量化优化
3. 本基线的意义：提供飞腾派硬件上的朴素实现性能参考值
4. 后续 XLA 优化后的性能应与本基线对比，验证优化效果
5. XLA 使用 -mcpu=neoverse-n1 进行 LLVM 后端指令调度
