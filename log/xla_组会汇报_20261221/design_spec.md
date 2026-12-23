<!-- ppt-master-schema: design-spec/v1 -->
# xla_组会汇报 - Design Spec

## I. Project Information

| Item | Value |
| --- | --- |
| Project Name | xla_组会汇报 |
| Canvas Format | ppt169（1280 × 720） |
| Page Count | 10 |
| Primary Language | zh-CN |
| Target Audience | 课题组老师与同学（熟悉编译器与机器学习，对 XLA 有基本了解但未跟进具体进展） |
| Communication Intent | 汇报近期围绕国产飞腾处理器的 XLA CPU 后端开展的工作：讲清技术路线、已完成的端到端验证与代码梳理，对函数代码的分析、思路 |
| Desired Audience Outcome | 听完能复述研究主线，知道目前跑通到哪一步、关键数据与卡点，并对下一步优化方向形成共识 |
| Core Message / Ask / Action | 已完成 Qwen3-MoE HLO 生成、飞腾派 run_hlo_module 端到端跑通与 XLA CPU 后端代码梳理，下一步聚焦 dot tile 与 rsqrt NEON 等 codegen 优化 |
| Delivery Context | 组会现场汇报，约 10–15 分钟主讲，16:9 投影 |
| Artifact Afterlife | 会后留档，作为后续进展对比与阶段汇报的素材 |
| Reading Mode | balanced |
| Content Strategy | 严格贴着文档来（以 note 文件夹的 5 篇笔记与 2 张图为准，不扩展未经记录的事实） |
| Design Style | soft-rounded 圆角容器 + narrative 问题链；工程蓝与琥珀配色；宋体/Georgia 标题、微软雅黑正文 |
| AI Image Acquisition Path | auto（已确认 image_usage=ai；按 image_notes 本套不使用图片素材，无 §VIII 行） |
| Generation Mode | continuous |
| Spec Refinement | disabled |
| Speaker Notes | enabled — proactive_speaker_notes=true（Stage 2 确认） |
| Custom Animations | enabled — proactive_custom_animations=true（Stage 2 确认） |
| Narration Audio | disabled — proactive_narration_audio=false（Stage 2 确认） |
| Created Date | 2026-12-21 |

## II. Canvas Specification

| Property | Value |
| --- | --- |
| Format | ppt169 |
| Dimensions | 1280 × 720 |
| viewBox | `0 0 1280 720` |
| Margins | 左右 56 px，上下 48 px |
| Content Area | x 56–1224，y 48–672 |

## III. Visual Theme

### Theme Style

- **Mode**: custom
- **Mode References**: narrative
- **Mode Behavior**: 以 narrative 的问题链组织主线：为什么做→完成到哪一步→观察到什么→下一步；页面标题保持就事论事，但每章开头用一句问题或判断带入。
- **Visual style**: soft-rounded
- **Theme**: 工程蓝与琥珀——白色画布上的圆角容器、细规则线与技术标注，理性、克制、可信
- **Tone**: 理性、克制、可信，面向技术组会

### Color Scheme

| Role | HEX | Purpose |
| --- | --- | --- |
| Background | #FFFFFF | 页面主背景 |
| Secondary background | #F3F6FA | 圆角面板、代码块与表格底 |
| Primary | #143D63 | 标题、主强调、关键结构 |
| Accent | #D97706 | 关键数字、流程关键节点、重点标记 |
| Secondary accent | #4F86B8 | 次级流程、图表辅助色 |
| Body text | #1F2933 | 正文与主要说明 |
| Secondary text | #5A6B7B | 注释、来源、页脚 |
| Divider | #D9E1EA | 分隔线、表格线、panel 描边 |

## IV. Typography System

### Font Plan

| Role | Character (Reference) | Primary | English if non-English | Fallback tail |
| --- | --- | --- | --- | --- |
| Title | Serif, restrained editorial | SimSun | Georgia | serif |
| Body | Sans, clear neutral | Microsoft YaHei | Arial | sans-serif |
| Code | Monospace, technical | Consolas | Consolas | monospace |
| Footnote | Sans, light | Microsoft YaHei | Arial | sans-serif |

- **Title stack**: SimSun, Georgia, serif
- **Body stack**: Microsoft YaHei, Arial, sans-serif
- **Code stack**: Consolas, monospace
- **Footnote stack**: Microsoft YaHei, Arial, sans-serif

### Font Size Hierarchy

| Purpose | Anchor Size (px) |
| --- | ---: |
| Body | 24 |
| Title | 42 |
| Subtitle | 32 |
| Annotation | 18 |
| Code | 18 |
| Footnote | 14 |

## V. Layout Principles

### Deck-wide Direction

- **Hierarchy direction**: 标题 → 一句核心判断 → 证据/流程/表格 → 注释；每页一个主观点
- **Composition tendency**: 浅色留白底 + soft-rounded 圆角容器；流程页用横向阶段带或纵向总流程，对比页用指标表/矩阵，代码页用等宽文本块；避免均匀卡片堆叠
- **Cross-page continuity**: 页眉只放章节编号与主题；页脚放页码与项目短名；关键数字与流程节点统一用琥珀色强调；图标统一使用 chunk-filled
- **Spacing posture**: 疏朗为主，信息密集页允许紧凑但保持呼吸
- **Spacing anchors**: 页边距 56 px；区块间距 24 px；分栏间距 24 px；正文行距 36 px

## VI. Icon Usage Specification

- **Primary bundled library**: chunk-filled

| Icon Path | Suitable Scenarios |
| --- | --- |
| chunk-filled/microchip | 平台、CPU、硬件 |
| chunk-filled/chart-line | 性能数据、端到端结果 |
| chunk-filled/chart-bar | 指标对比、优化收益 |
| chunk-filled/code | 代码分析、LLVM IR |
| chunk-filled/terminal | 命令、交叉编译 |
| chunk-filled/database | 内存、buffer 分配 |
| chunk-filled/badge-check | 验证通过、正确性 |
| chunk-filled/file | HLO 文件、产物 |
| chunk-filled/target | 目标、优化切入点 |
| chunk-filled/arrow-right | 流程方向 |
| chunk-filled/list-ordered | 步骤与计划 |
| chunk-filled/book-open | 文档依据、笔记 |
| chunk-filled/clock | 耗时 |
| chunk-filled/wrench | 优化、调参 |
| chunk-filled/flag | 里程碑、阶段 |
| chunk-filled/bug | 问题、风险 |
| chunk-filled/git-branch | 分支、版本差异 |
| chunk-filled/cube | 模型、模块 |

## VII. Visualization Reference List

| Page | Family | Template | Usage |
| --- | --- | --- | --- |
| P10 | table | table/comparison_matrix | yangqijun 与 official 分支关键差异对照 |

## VIII. Image Resource List

| Filename | Dimensions | Ratio | Purpose | Type | Image pattern | Crop Policy | Acquire Via | Status | Reference | text_policy | page_role |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

本套不使用图片素材；流程示意、对比表与代码框全部用原生 SVG 图形与等宽文本绘制。

## IX. Content Outline

### Part 1: 目标与路线

#### Slide 01 - 封面

- **Audience move**: 未知进展 → 知道这是一次围绕飞腾 CPU 后端 HLO→LLVM IR 的进展汇报
- **Relationships**: none
- **Composition**: 左侧大标题与报告信息，右侧以三个关键数字（29 个 dot、11.29 GiB、3.74 s）形成视觉锚点
- **Title**: 基于国产处理器的 XLA 编译器优化研究
- **Core message**: 阶段进展：从 JAX 生成 HLO 到飞腾派端到端跑通，并梳理 CPU 后端代码路径
- **Cover impact**: 三个能记住的数字：29 个 dot、11.29 GiB 内存、3.74 s（轻量版 CPU 编译+执行）；先讲清为什么要在 CPU 后端逐层抠这一点性能
- **Content**:
  - 副标题：近期工作汇报 · 组会 · 2026-12-21
  - 关键词：XLA CPU 后端 / 飞腾派 / HLO → LLVM IR / codegen 优化

#### Slide 02 - 目标与平台边界

- **Audience move**: 知道项目范围 → 明确研究对象、目标硬件与两种落地路线
- **Relationships**: membership：目标平台与开发机；order：两种落地方式的先后
- **Composition**: 左栏平台信息（开发机 / 飞腾派），右栏两条落地路线，底部一句本阶段选择
- **Title**: 这次优化从哪里切入：HLO → LLVM IR 的 codegen 段
- **Core message**: 研究对象是 XLA CPU 后端生成 LLVM IR 的部分；目标硬件飞腾派，开发机 x86，当前选交叉编译路线
- **Content**:
  - 研究对象：优化后 HLO → LLVM IR 的 codegen 段
  - 目标平台：飞腾派（aarch64 4 核：2×FTC664 1.8 GHz + 2×FTC310 1.5 GHz，NEON/asimd，无 SVE）
  - 开发机：x86 6 核 12 线程；保留 CPU 检测、交叉编译配置、XNNPACK SME patch 等基础设施
  - 两种落地：① 本地 x86 生成 ARM 产物 .o + 序列化 → 交叉链接 → 板上运行；② 交叉编译 aarch64 run_hlo_module → 板上编译+运行
  - 当前选择：先试方案 ②；后续迭代环：改 emitter → 重编 XLA → 生成 ARM 机器码 → 上板对比基线

#### Slide 03 - 技术路线

- **Audience move**: 知道分几段做 → 能复述"一次导出 HLO、反复本地优化与板上验证"的闭环
- **Relationships**: order：框架导出 HLO → x86 编译/分析 → 飞腾派运行 → 对比迭代
- **Composition**: 横向四步流程带；下方标出"框架只用一次"的边界线
- **Title**: 技术路线：一次导出，反复在本地与板上验证
- **Core message**: 框架只负责一次性产出 HLO；此后所有迭代都在本地 XLA 编译器与飞腾派之间完成
- **Content**:
  - 框架选择：JAX + XLA（xla_venv 已配好）
  - 生成 HLO：jaxlib 0.6.2 内嵌 XLA 产出 before_optimizations.txt；带 metadata 可回溯 python 行号
  - 中间产物：优化后 HLO、buffer-assignment、memory-usage-report、HTML 计算图、LLVM IR（.ll）
  - 验证流程：run_hlo_module 用 CPU runner 编译执行；默认以 Interpreter 为参考实现做数值对照
  - 迭代闭环：HLO 固定后不再用框架；每次改本地 XLA 的 codegen 代码 → 重编 → 上板测速对比

### Part 2: 模型与 HLO

#### Slide 04 - Qwen3-MoE 单层与 HLO 生成

- **Audience move**: 知道要研究大模型 → 知道选了 Qwen3-MoE 单层，并能说出其中 MoE 的关键结构
- **Relationships**: order：RMSNorm → QKV → QK-Norm → RoPE → GQA → O → 残差；order：RMSNorm → Router → top-8 → SwiGLU 专家 → 加权 → 残差
- **Composition**: 左侧单层结构流程，右侧关键配置数字；下方列出 HLO 生成脚本与产物
- **Title**: Qwen3-MoE 单层：用一份忠实配置生成 HLO
- **Core message**: 48 层结构相同，研究 1 层即可覆盖全模型算子；我们按 Qwen3-30B-A3B 配置用 JAX 生成了完整 HLO
- **Content**:
  - 模型：Qwen3-MoE（代表作 Qwen3-30B-A3B，总参数 30.5B，每 token 激活 3B）
  - 配置：hidden 2048，32 Q 头 / 4 KV 头（head_dim 64），128 路由专家 top-8，专家中间维 768，RoPE theta 1e6，qk_norm，RMSNorm
  - 单层：RMSNorm → QKV 投影（2048→2560）→ QK-Norm → RoPE → GQA 因果注意力 → O 投影 → 残差；RMSNorm → Router（2048→128）→ top-8 softmax → 8 个 SwiGLU 专家（2048→768→2048）→ 加权求和 → 残差
  - 脚本：log/qwen3_moe/qwen3_moe_layer.py；batch=1、seq=64；生成 531 行 HLO 文本
  - 首次调用 jax.jit 时追踪生成图，之后直接执行编译产物；Python 只负责喂数据

### Part 3: 交叉编译与实机验证

#### Slide 05 - 交叉编译与飞腾派环境

- **Audience move**: 不知道工具怎么跑起来 → 知道 run_hlo_module 被交叉编译成 aarch64，并清楚本机与板卡规格
- **Relationships**: order：本机交叉编译 → 检查文件架构 → 上传到板卡
- **Composition**: 左侧本机与编译数据，右侧飞腾派 lscpu 摘要；底部一条 scp 命令
- **Title**: 交叉编译 run_hlo_module：编译在 x86，运行在飞腾派
- **Core message**: 用 Bazel 的 cross_compile 配置把工具编成 aarch64 ELF，再上传板卡；工具运行时对 HLO 采用 JIT 编译
- **Content**:
  - 命令：bazel build --config=cross_compile_linux_arm64 --jobs=4 //xla/tools:run_hlo_module；本机 6 核 12 线程，改成 --jobs=8 更快
  - 编译结果：Elapsed 2176.700s（Critical Path 143.14s）；1978 actions（1 internal、1977 local）
  - 产物：bazel-bin/xla/tools/run_hlo_module（ARM aarch64）；用 file 查架构、ldd 查动态库依赖
  - 飞腾派：4 核异构 —— 2×FTC664 1.8 GHz + 2×FTC310 1.5 GHz；NEON/asimd，无 SVE；lscpu 无 NUMA 节点
  - 上传：scp run_hlo_module_aarch64 与 HLO 到 ~/test；板上直接 ./run_hlo_module_aarch64

#### Slide 06 - 首跑 OOM 与轻量版跑通

- **Audience move**: 以为链路已通 → 知道大模型首跑被 OOM 杀死，并用轻量版跑通拿到第一份数据
- **Relationships**: contrast：完整模型失败 vs 轻量模型成功；order：首跑 OOM → 拆轻量版 → 跑通
- **Composition**: 左侧失败时间线与内存账本，右侧轻量版数据与日志条目
- **Title**: 首跑 OOM 与轻量版跑通：3.74 s 的背后
- **Core message**: 完整 Qwen3-MoE 层在板上 29m44s 后被 OOM 杀死，内存账本指向 11.29 GiB 临时缓冲；轻量版 3.74 s 跑通且结果一致
- **Content**:
  - 首跑：qwen3_moe_layer.before_optimizations.txt（run_test_hlo_passes=true, iterations=1）；real 29m44.778s，user 29m36.905s，最后"已杀死"
  - 内存账本：Total bytes used 12,120,190,197 B（11.29 GiB）；preallocated-temp 9.00 GiB（80%）；专家 gate/up/down 权重 2.25 GiB（20%）
  - 原因：开发板内存不足；编译与运行内存峰值叠加；编译过程串行单核
  - 轻量版：8 专家 / top-4 / seq=16 / hidden=1024（qwen3_moe_layer_small.py，467 行）
  - 板上结果：CPU compiled and ran 3.74319s；Interpreter 65.7084s；Results on cpu and Interpreter are close enough；0/1 runs failed；real 2m14.956s / user 3m21.907s（执行阶段多核）
  - 日志：rsqrt.cc:179 Falling back to 1 / sqrt(x) for f32 false

### Part 4: CPU 后端代码走读

#### Slide 07 - CPU 后端总流程

- **Audience move**: 知道有很多代码文件 → 能在脑中建立从 Compile 到 RunBackend 的总流程
- **Relationships**: order：Compile → RunHloPasses → RunBackend → CompileCpuExecutable → CpuExecutable → ExecuteThunks
- **Composition**: 纵向主干流程；右侧括号标注两个 Step 的职责；底部一条"dump 位置"
- **Title**: CPU 后端总流程：从 RunHloPasses 到 RunBackend
- **Core message**: LLVMCompiler::Compile 串起 HLO Pass 与 RunBackend；真正生成机器码发生在 CompileCpuExecutable 中
- **Content**:
  - 入口：LLVMCompiler::Compile → RunHloPasses（RunHloPassesThroughLayoutAssn :584；RunHloPassesAfterLayoutAssn :987）→ RunBackend :2111 → CompileCpuExecutable :1695
  - RunBackend：从 DebugOptions 构造 IrCompiler::Options（xla_backend_optimization_level、max_cpu_isa、fast_math_flags 等）；ThunkEmitter::Options is_aot_compilation=false → 走 JIT
  - CompileCpuExecutable：LLVMContext/Module + TargetMachine；DataLayout；PIC/PIE；IR hooks；parallel_codegen_split_count（默认 32）；JIT/AOT 分支；HLO profiling；schedule → buffer assignment → dump cpu_after_optimizations
  - 三个发射器：IrEmitter（nested，嵌入计算）→ IrEmitter2（旧路径 host kernel）→ ThunkEmitter（生成 ThunkSequence）
  - 后续：ConsumeKernels → LLVM 优化+机器码 → CpuExecutable::ExecuteThunks → ThunkExecutor → KernelThunk

#### Slide 08 - CompileCpuExecutable 关键步骤

- **Audience move**: 知道总流程 → 能指出 hooks、JIT/AOT、发射器和 dump 各自所在位置
- **Relationships**: order：建上下文 → 建模块/目标机 → 发射 → 编译 → 组装
- **Composition**: 五段编号步骤；左右穿插代码框与关键注释；底部小字标明 run_hlo_module 的路径
- **Title**: CompileCpuExecutable：把 HLO 变成可执行对象的五个阶段
- **Core message**: hooks 负责记录 IR/目标文件；发射器同时产出 Thunk 执行计划与 kernel 的 LLVM module；最终交给 LLVM 生成机器码并组装 CpuExecutable
- **Content**:
  - 阶段一：建 MLIR/LLVM 上下文与 llvm_module；build_target_machine（JIT 由宿主推断，飞腾派下处理为 neoverse-n1）；设置 DataLayout；PIC/PIE
  - 阶段二：注册 CompilationHooks——pre/post optimization 钩子负责写出 .ir-no-opt.ll / .ir-with-opt.ll，post_codegen 钩子收集 .o
  - 阶段三：JIT 还是 AOT——run_hlo_module 走 JIT（is_aot_compilation=false），产物为内存函数库；AOT 走 CompileAheadOfTimeThunks，产物是 .o + 编译符号
  - 阶段四：发射三件套——IrEmitter(nested) 只发嵌入计算；IrEmitter2 发旧路径 host kernel；ThunkEmitter 逐条 HLO 分派（elementwise→ElementalKernelEmitter；dot→DotKernelEmitter，共用 dot_op_emitter 决策；fusion→CpuFusionEmitter 或 IrEmitter2 回退）
  - 阶段五：EmitEntryComputation → ConsumeKernels；LLVM 优化与机器码；组装 CpuExecutable；DumpHloModuleIfEnabled 写出 cpu_after_optimizations.txt / buffer-assignment
  - 调试开关：xla_embed_ir_in_executable（嵌入 IR 文本）；xla_hlo_profile（生成 profiling artifacts，但 run_hlo_module 不打印 profile）

#### Slide 09 - 主 llvm_module 与 kernels

- **Audience move**: 以为 LLVM IR 只有一份 → 知道主 llvm_module 与 kernels 两处来源，并能说清各自装什么
- **Relationships**: contrast：主 llvm_module vs kernels；membership：主模块装嵌套计算 / host kernel / 小常量，kernels 装独立 kernel
- **Composition**: 左右两张卡片对比（主 llvm_module / kernels），底部一条"全部 IR = 主模块（切分）∪ kernels"
- **Title**: LLVM IR 放在哪：主 llvm_module 与 kernels
- **Core message**: 主 llvm_module 装 IrEmitter 的嵌套计算、IrEmitter2 的 host kernel 与小常量；kernels 是每个独立 kernel 自己的 LLVM module；全部 IR 为两者之和
- **Content**:
  - 主 llvm_module 标识 __compute_module：IrEmitter 生成嵌套计算（nested）的 LLVM IR
  - IrEmitter2 生成旧路径 host kernel；主模块里另有小常量全局
  - 并行编译时 SplitModule 把主模块切成多个模块（parallel_codegen_split_count 默认 32），dump 为 part_00.ir-no-opt.ll 等
  - kernels：每个独立 kernel 一个 LLVM module；elementwise → ElementalKernelEmitter，dot → DotKernelEmitter
  - fusion → CpuFusionEmitter 或 IrEmitter2 回退；模块名如 dot.10_elemental_kernel_module，函数名如 dot.10_kernel
  - ConsumeKernels 收集 kernels；全部 IR = 主模块（切分）∪ kernels（另有 extra backend-option 拆出的模块），一起进入 LLVM 优化与代码生成

### Part 5: 官方对比

#### Slide 10 - 官方 main 的 MLIR/XTile 变化与取舍

- **Audience move**: 以为跟着官方走即可 → 知道官方已重写为 MLIR/XTile，我方当前选择留在 yangqijun
- **Relationships**: contrast：yangqijun（直接 LLVM IR）vs official（MLIR/XTile）；order：官方演进方向
- **Composition**: 上半部两条架构路径对照，下半部差异表与取舍结论
- **Title**: 官方 main 已转向 MLIR/XTile：我们的分支该守哪条路？
- **Core message**: 官方 2026-12 的 CPU 后端已整体迁到 MLIR/XTile，yangqijun 的 dot/tile 代码在官方版已不存在；先留在 yangqijun 做通用优化
- **Visualization**: table/comparison_matrix
- **Native-ready**: branch-compare-table=yes
- **Content**:
  - yangqijun：2025-11 官方 + 本地更新；直接生成 LLVM IR；目录 xla/backends/cpu/codegen + xla/codegen/emitters
  - official（2026-12）：HLO → MLIR（XLA 方言）→ xTile 切块方言 → LLVM；新增 xla/codegen/xtile/、xla/backends/cpu/codegen/tiled/
  - 差异：dot_op_emitter.cc 1482→374 行（只剩策略选择）；dot_kernel_emitter.cc 删除；旧 ir_emitter/ir_emitter2 删除；xla_cpu_use_fusion_emitters 开关删除；ir_compiler.cc 517→735 行；rsqrt.cc 仍无 AArch64 快速路径
  - 我方独有基础设施：飞腾 CPU 检测（cpu_features.cc）、交叉编译配置、XNNPACK SME patch
  - 取舍：先在 yangqijun 上做通用优化（rsqrt NEON、dot tile 等），保留迁移可能；官方 MLIR 架构暂不迁移



- **Audience move**: 知道现状 → 对"先做哪两件事"形成共识
- **Relationships**: order：基线 → 参数扫描 → rsqrt NEON → 端到端验证；link：证据（日志/代码）指向切入点
- **Composition**: 左侧三个优化切入点卡片，右侧下一步时间线；底部一行讨论问题
- **Title**: 下一步：先扫 tile，再做 rsqrt NEON
- **Core message**: 用日志与代码证据锁定两个可立即量化的切入点：dot tile 参数扫描与 rsqrt NEON；再把测量口径固定下来
- **Closing impact**: 下一步只做两件能立刻量化的事：先扫 dot tile，再做 rsqrt NEON；每次改动都先看 LLVM IR 再上板
- **Content**:
  - 切入点 1：rsqrt NEON——日志 rsqrt.cc:179 Falling back to 1/sqrt(x)；AArch64 无快速路径；可用 frsqrte + frsqrts 近似+牛顿迭代（RMSNorm 必用）
  - 切入点 2：dot tile——dot_op_emitter.cc 默认 GEMM tile 11:9:1（Broadwell 调参）、GEMV tiling 8；通过 xla_backend_extra_options 设 xla_llvm_ir_gemm_tile_size / xla_llvm_dot_tiling_factor 可先扫描后固化
  - 切入点 3：reduce/transpose 向量化、LLVM 优化档位（xla_backend_optimization_level 等）
  - 下一步：先确认干净基线 → 固定板上测时口径（当前计时含编译+执行）→ tile 参数扫描（零重编）→ rsqrt NEON 实现与 IR 验证 → 必要时用天津超算（64×FTC662，124 GiB）跑完整模型
  - 讨论：首跑 29m 被 OOM 杀死、编译串行单核；需要把"编译一次+循环 N 次"的测量方式补齐

## X. Speaker Notes Requirements

- **Generation**: enabled
- **Filename**: 与每页 SVG 同名，存于 notes/
- **Content**: 依据 sources 的笔记内容补充口播解释、数据来源与过渡句；不写正文中没有的新事实
- **Total duration**: 10–15 分钟
- **Notes style**: conversational
- **Presentation purpose**: 汇报近期围绕国产飞腾处理器的 XLA CPU 后端开展的工作：讲清技术路线、已完成的端到端验证与代码梳理，对函数代码的分析、思路
