# 飞腾派 XLA HLO→LLVM IR 优化 — 工作日志

## 阶段0: 需求分析与方案设计 (2026-06-17)

**产出**:
- `log/hlo_LLVMIR_xingji_Phytium_design.md` — 原始需求文档，定义三阶段优化方案
- `log/2026-06-17-phytium-llvm-ir-design.md` — 设计文档（策略A: 快速通路 + 测试驱动优化）
- `log/2026-06-17-phytium-round1-plan.md` — Round1 实施计划（硬件使能 + 基线测试）

**关键决策**:
- 选择策略A: 使用 neoverse-n1 作为 CPU model（最接近的 LLVM 原生支持 ARM 核心）
- 先建基线，再测试驱动优化
- 本机交叉编译 + scp 上传到飞腾派执行

**长期记忆**: 编写 6 个分析文档存储到 `.claude/projects/.../memory/`
- `phytium-cpu-target-mapping.md`
- `phytium-ir-compiler-pipeline.md`
- `phytium-target-machine-features.md`
- `phytium-dot-tiling.md`
- `phytium-xla-backend-options.md`
- `phytium-vector-ir-builder.md`

---

## 阶段1: Round1 — 硬件使能与性能基线 (2026-06-17 ~ 2026-06-25)

### 1.1 飞腾派 CPU 检测 (commit `008bd6a`)

**修改文件**: `xla/backends/cpu/codegen/cpu_features.h`, `cpu_features.cc`, `cpu_features_test.cc`

**内容**:
- 新增 `IsPhytiumCpu()` — 通过 LLVM Target Features 中的 `asimd`(NEON) 键检测飞腾派
- 新增 `GetPhytiumCpuModel()` — 返回 `"neoverse-n1"`
- 新增 `cpu_features_test` — 4 个单元测试

**关键问题**: 飞腾派 implementer=0x70（非之前假设的0x48），NEON 在 LLVM features 中的键名是 `asimd` 不是 `neon`

**验证**: 飞腾派实机: `IsPhytiumCpu()=true`, LLVM HostCPU=`"generic"`

### 1.2 -mcpu 参数处理 (commit `b361d81`)

**修改文件**: `xla/backends/cpu/codegen/ir_compiler.cc`

**内容**: 在 `InferTargetMachine()` 中添加飞腾派处理逻辑:
- 当 host_cpu == "generic" 且 IsPhytiumCpu() 为 true → cpu = "neoverse-n1"

### 1.3 飞腾派系统升级：Ubuntu 20.04 → 22.04

**原因**: 本机 Ubuntu 22.04 glibc 2.35 vs 飞腾派 Ubuntu 20.04 glibc 2.31，版本不匹配导致交叉编译产物无法运行

**过程**: apt upgrade → 添加 swap → apt dist-upgrade → do-release-upgrade（约2小时）

**结果**: 飞腾派升级到 Ubuntu 22.04.5 LTS，glibc 2.35

**验证**: `ldd --version` → glibc 2.35 ✓

### 1.4 交叉编译环境搭建

**涉及配置**:
- 安装 `gcc-aarch64-linux-gnu`、`g++-aarch64-linux-gnu`、`libc6-dev-arm64-cross`
- 安装 `mold` 链接器（lld-14 有 aarch64 交叉链接段错误）
- llvm-18 软链接: `/usr/lib/llvm-18 → /usr/lib/llvm-14`
- 从飞腾派复制真实 `libc.so.6` 和 `ld-linux-aarch64.so.1` 到 sysroot

**修改文件**:
- `tools/toolchains/cross_compile/cc/BUILD` — aarch64 工具链配置（sysroot, mold, link_libs）
- `xla_configure.bazelrc` — host 工具链覆盖为系统 clang

**关键问题**:
- gcc-aarch64-linux-gnu 包的 `libc.so.6` 是 GNU ld 链接脚本而非真实 ELF → 从飞腾派复制
- `atexit` 符号在 `libc_nonshared.a` 中 → 添加 `-lc_nonshared`
- `static_assert(false)` C++17 兼容性 → 改为 `static_assert(sizeof(U)==0, ...)`
- lld/gold/mold 链接器选择：lld 段错误，gold OOM，mold ✓

### 1.5 性能基线采集 (commit `3b20c9ac`)

**朴素 C++ 基线**:
| GEMM 128^3 | LayerNorm 128^2 | GELU 4K | Softmax 128^2 |
|------------|-----------------|---------|---------------|
| 13.114ms | 88.7us | 243.9us | 273.9us |

**XLA 端到端测试** (稍后通过 run_hlo_module 完成):

---

## 阶段2: Round2 — 代码生成优化 (2026-06-25)

### 2.1 SLP 向量化 (已回退)

**修改文件**: `ir_compiler.cc:163`

**原状态**: `pto.SLPVectorization = false;` 硬编码禁用（LLVM bug b/411125413）

**修改**: 移除硬编码，改用 `optimize_for_size/disable_slp_vectorizer` 控制

**测试**: 飞腾派上 SLP ON/OFF 对比：GEMM 13.21ms vs 13.27ms（<1% 差异，无影响）

**结论**: SLP 对 GEMM 无效果（算法原理不匹配），对 element-wise 可能有效。由于不在当前按算子优化的范围内，后续回退为禁用状态。

### 2.2 循环展开 (无需修改)

LLVM 根据 `-mcpu=neoverse-n1` 自动确定合适的展开阈值，XLA 侧面无需额外调整。

### 2.3 NEON Feature String (无需修改)

`-mcpu=neoverse-n1` 已包含正确的 NEON 特性字符串。

### 2.4 GEMM/GEMV 分块参数 (commit `eac85aef`)

**修改文件**: `dot_op_emitter.cc`

| 参数 | 原始 Broadwell | 飞腾派 NEON |
|------|:---:|:---:|
| GEMM tile | (11, 9, 1) | (8, 8, 1) |
| GEMV factor | 8 | 4 |

**判断逻辑**: `vector_register_byte_size() <= 16`（NEON 128-bit）→ ARM 参数

**待量化**: 与基线对比，确认实际收益

---

## 阶段3: Round3 — 端到端验证 (2026-06-25)

### 3.1 XNNPACK SME Patch

**问题**: XLA CPU 后端依赖 XNNPACK，其中 `arm64_sme.cc` 使用 ARMv9 SME 内建函数，clang-14 交叉编译 x86→aarch64 不支持

**解决**: 在 Bazel cache 中直接修改 XNNPACK BUILD，移除 `arm64_sme` 和 `arm64_sme2` 的 `per_arch_srcs` 条目

**文件**: `third_party/xnnpack/remove_sme.patch`

### 3.2 static_assert 修复

**文件**: `xla/ffi/attribute_map.cc`

**问题**: `static_assert(false, ...)` 在 C++17 严格模式下报错

**修复**: 改为 `static_assert(sizeof(U) == 0, ...)`（依赖表达式）

### 3.3 run_hlo_module 交叉编译成功

**构建命令**: `bazel build --config=cross_compile_linux_arm64 --jobs=4 //xla/tools:run_hlo_module`

**产物**: ARM aarch64 ELF，strip 后 105MB

### 3.4 飞腾派端到端测试 (commit `525e9e0b`)

**HLO 测试文件**: test_gemm.hlo, test_relu.hlo, test_layernorm.hlo, test_softmax.hlo

**结果** (优化前版本，含编译时间):
| 算子 | XLA编译+执行 | Interpreter |
|------|-------------|-------------|
| GEMM 128^3 | 13.2ms | 106.6ms |
| ReLU 4096 | 63.4ms | 0.74ms |
| LayerNorm 128^2 | 228.6ms | 9.8ms |
| Softmax 128^2 | 590.8ms | 57.6ms |

**正确性验证**: 所有20次迭代 CPU vs Interpreter 结果一致

### 3.5 SLP 向量化效果对比

**方法**: 同一二进制通过 `--xla_backend_extra_options=xla_cpu_disable_slp_vectorizer` 运行时切换

**结论**: SLP ON/OFF 对 GEMM <1% 差异，对 ReLU 无明显影响。SLP 算法原理上不适合 GEMM（内层循环只有一条FMA，无独立标量语句可合并）

---

## 阶段4: 算子级优化方案 (2026-06-25)

### 4.1 计划文档

- `log/2026-06-25-phytium-optimization-plan.md` — 多算子+端到端基准测试计划 + 优化方法论
- `log/2026-06-25-phytium-operator-optimization.md` — 按算子逐一定制的详细执行计划

### 4.2 确立基线

- `dot_op_emitter.cc` 恢复为原始 Broadwell 默认值 (GEMM 11,9,1 / GEMV 8)
- SLP 恢复禁用
- 编译基线版 `run_hlo_module_base` (已保存到 `/tmp/run_hlo_module_base`)
- 保留 CPU 检测功能 (`IsPhytiumCpu()`)

### 4.3 后续优化方向

| 算子 | 优化点 | 文件 |
|------|--------|------|
| dot | tile 精确调优 | `dot_op_emitter.cc` |
| reduce | NEON vaddv 单指令归约 | `vector_ir_builder.cc` |
| tanh | NEON 多项式加速 | `vector_ir_builder.cc` |
| rsqrt | NEON frsqrte | `builtin_pow.cc` |
| transpose | NEON 块转置 | 新文件 |
| concat | NEON 批量拷贝 | `concatenate_kernel_emitter.cc` |

---

## 关键配置汇总

### 交叉编译
```sh
bazel build --config=cross_compile_linux_arm64 --jobs=4 //xla/tools:run_hlo_module
```

### SSH 飞腾派
```sh
sshpass -p 'user' ssh user@192.168.30.254
```

### 上传运行
```sh
sshpass -p 'user' scp <file> user@192.168.30.254:~/xla-libs/
sshpass -p 'user' ssh user@192.168.30.254 "~/xla-libs/<binary>"
```

### Git 分支
`yangqijun` (5 个优化 commit 基于此分支)

### 本机环境
Ubuntu 22.04 x86_64, clang-14, mold 1.0.3

### 飞腾派环境
Ubuntu 22.04.5 aarch64, FTC664×2 + FTC310×2, NEON 128-bit

### 长期记忆
~/.claude/projects/-home-xianghonghui-xla/memory/ (12 个文件 + MEMORY.md 索引)
