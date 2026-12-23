# 01_cover

各位老师、同学好，今天汇报的主题是基于国产处理器的 XLA 编译器优化研究。这次重点讲三件事：把 Qwen3-MoE 的一层生成成 HLO，用交叉编译的 run_hlo_module 在飞腾派上端到端跑通，以及把 XLA CPU 后端从 HLO 到 LLVM IR 的代码路径梳理清楚。封面上的三个数字可以先记一下：单层有 29 个 dot，首跑的内存账本约 11.29 GiB，轻量版在板上的编译加执行是 3.74 秒。

---

# 02_scope_platform

先把研究范围说清楚。我的研究对象很明确，是优化后 HLO 到 LLVM IR 这一段 codegen。开发机是 x86 六核十二线程，保留了 CPU 检测、交叉编译配置和 XNNPACK SME patch 这些基础设施；目标平台飞腾派是 aarch64 四核，两核 FTC664 跑 1.8 GHz，两核 FTC310 跑 1.5 GHz，支持 NEON、没有 SVE，也没有 NUMA 节点。落地有两条路：一条在本地生成 ARM 的 .o 和序列化产物再交叉链接，另一条就是把 run_hlo_module 交叉编译成 aarch64，直接在板上编译运行。现在先试第二条；后面每改一次 emitter，就重编 XLA、生成 ARM 机器码，再上板对比基线。

---

# 03_technical_route

具体流程分四步。第一步，框架只负责一次性导出 HLO，用 JAX 加 jaxlib 0.6.2 内嵌的 XLA 产出 before_optimizations 那版 HLO，它带 metadata，可以回溯到 Python 行号；框架到这一步就不再参与。第二步，在 x86 上用 Bazel 做编译和分析，把优化后的 HLO、buffer assignment、内存报告、HTML 计算图和 LLVM IR 都导出。第三步，把交叉编译好的 run_hlo_module 传到飞腾派运行，CPU runner 负责编译和执行；默认以 Interpreter 作为参考实现，对数值结果做 close enough 对照，默认绝对、相对误差都是 1e-3，日志里会打印 Results on cpu and Interpreter are close enough 以及 0/1 failed。第四步，看 compiled and ran 的时间和 IR 的变化，然后回到本地改代码，形成闭环。

---

# 04_qwen3_moe_hlo

模型我选了 Qwen3-MoE，参考的是 Qwen3-30B-A3B，总参数 30.5B，每个 token 激活 3B。它的 48 层结构相同，所以研究一层就够。配置是 hidden 2048，32 个 Q 头、4 个 KV 头，head_dim 64，128 个路由专家、top-8，专家中间维 768，RoPE 的 theta 是 1e6，还带 qk_norm 和 RMSNorm。从结构上，Attention 子块走 RMSNorm、QKV 投影到 2560 维、切 Q/K/V、QK-Norm、RoPE、GQA 因果注意力，再 O 投影和残差；MoE 子块走 RMSNorm、Router 2048 到 128、top-8 softmax，然后 8 个 SwiGLU 专家、加权求和和残差。脚本是 qwen3_moe_layer.py，用 batch 1、seq 64 生成 531 行 HLO；第一次调用 jax.jit 时追踪建图，后面直接执行编译产物，Python 只负责喂数据。

---

# 05_cross_compile_phytium

工具的准备在 x86 上完成。用 Bazel 的 cross_compile_linux_arm64 配置编译 run_hlo_module，本机是 6 核 12 线程；实际构建耗时 2176.7 秒，关键路径 143 秒，一共 1978 个 action，产物是 ARM 的 aarch64 二进制。我用 file 看了架构，ldd 看了动态库依赖，再用 scp 把 run_hlo_module_aarch64 和 HLO 传到板上的 test 目录，板上直接运行。飞腾派这块我再确认一下：4 核异构，两个 FTC664 1.8 GHz 加两个 FTC310 1.5 GHz，NEON/asimd，没有 SVE；lscpu 里也看不到 NUMA 节点。这里还有个细节：工具在板上跑的时候对 HLO 仍然走 JIT，RunBackend 里 is_aot_compilation 是 false。

---

# 06_e2e_result

第一次跑完整的 Qwen3-MoE 层，29 分 44 秒之后进程被 OOM 杀死了，user 时间是 29 分 36 秒，当时编译也是串行单核在跑。内存账本里总用量是 12,120,190,197 字节，也就是 11.29 GiB，其中 preallocated-temp 占 9.00 GiB、80%，专家 gate、up、down 的权重占 2.25 GiB、20%；所以原因是开发板内存不足，加上编译和运行的内存峰值叠加。为了先把链路跑通，我做了轻量版：8 专家、top-4、seq 16、hidden 1024，脚本是 qwen3_moe_layer_small.py，HLO 467 行。板上结果是 CPU compiled and ran 3.74319 秒，Interpreter 65.7084 秒，结果 close enough，0/1 failed；真实耗时 2 分 14 秒，user 3 分 21 秒，执行阶段是多核的。日志里还留了一条 rsqrt.cc 的第 179 行：Falling back to 1/sqrt(x) for f32 false。这个数字提醒我：当前计时里含着编译和执行两部分，后面需要把它拆开。

---

# 07_cpu_backend_flow

接下来是代码走读。CpuCompiler 的入口从 LLVMCompiler::Compile 进去，先跑 RunHloPasses，布局分配前在 584 行，布局分配后在 987 行；然后进入 RunBackend 2111 行，再到 CompileCpuExecutable 1695 行。RunBackend 里会从 DebugOptions 构造 IrCompiler::Options，比如优化档位、max_cpu_isa、fast math 这些开关；ThunkEmitter::Options 的 is_aot_compilation 是 false，所以 run_hlo_module 走 JIT。CompileCpuExecutable 里要建 LLVM 的上下文和 Module、TargetMachine、DataLayout、PIC/PIE，注册 IR hooks，parallel_codegen_split_count 默认 32；然后根据 JIT 还是 AOT 走分支，做 HLO profiling，建立 schedule、buffer assignment，再 dump 出 cpu_after_optimizations。发射器有三个：IrEmitter 负责嵌套计算，IrEmitter2 是旧路径的 host kernel，ThunkEmitter 生成 ThunkSequence。后面则是 ConsumeKernels、LLVM 优化和机器码，最后到 CpuExecutable::ExecuteThunks，经 ThunkExecutor 到 KernelThunk。

---

# 08_compile_cpu_executable

我把 CompileCpuExecutable 分成五个阶段来记。第一，建上下文和目标机：MLIR 或 LLVM 的上下文和 llvm_module，build_target_machine 在 JIT 时从宿主推断，在飞腾派上会处理成 neoverse-n1；再设置 DataLayout 和 PIC/PIE。第二，注册编译钩子：pre 和 post optimization 的钩子负责写出 .ir-no-opt.ll 和 .ir-with-opt.ll，post_codegen 钩子收集 .o。第三，看走 JIT 还是 AOT：run_hlo_module 走 JIT，产物是内存里的函数库；AOT 会走 CompileAheadOfTimeThunks，产物是 .o 加编译符号。第四，发射三件套：IrEmitter 只发嵌入计算，IrEmitter2 发旧路径 host kernel，ThunkEmitter 逐条 HLO 分派，elementwise 进 ElementalKernelEmitter，dot 进 DotKernelEmitter，大家共用 dot_op_emitter 的决策，fusion 走 CpuFusionEmitter 或者回退到 IrEmitter2。第五，EmitEntryComputation 到 ConsumeKernels，做 LLVM 优化和机器码，组装 CpuExecutable，DumpHloModuleIfEnabled 会写出 cpu_after_optimizations.txt 和 buffer assignment。另外两个调试开关也在这里：xla_embed_ir_in_executable 会把 IR 文本嵌进可执行文件；xla_hlo_profile 会生成 profiling artifacts，但 run_hlo_module 不打印 profile。

---

# 09_llvm_module_and_kernels

现在把编译产物里的 LLVM IR 拆成两块来看。第一块是主 llvm_module，identifier 是 __compute_module：它装的是 IrEmitter 生成的嵌套计算、IrEmitter2 生成的旧路径 host kernel、一些 comparators 和小常量全局；并行编译时，SplitModule 会把它切成多个模块，parallel_codegen_split_count 默认是 32，dump 出来就是 part_00.ir-no-opt.ll 这一类文件。第二块是 kernels：ConsumeKernels 收集的是每个独立 kernel 自己的 LLVM module；elementwise 由 ElementalKernelEmitter 生成，dot 由 DotKernelEmitter 生成，fusion 走 CpuFusionEmitter 或者回退到 IrEmitter2。模块名像 dot.10_elemental_kernel_module，函数名就是 dot.10_kernel 这种形式，也有 ir-no-opt 和 ir-with-opt 两份 dump。所以全部 LLVM IR 等于主模块切分后的部分、kernels，再加上 extra backend-option 拆出来的模块；它们最终都进入 LLVM 优化和代码生成。

---

# 10_official_mlir_xtile

我对比了官方 main 和我们 yangqijun 分支的差异。我们这边是 2025 年 11 月的官方代码加本地更新，走的是直接生成 LLVM IR 的路径，目录在 xla/backends/cpu/codegen 和 xla/codegen/emitters。官方现在已经是 2026 年 12 月的 MLIR 架构：HLO 先进 MLIR 的 XLA 方言，再进 xTile 的切块方言，最后到 LLVM；新增了 xla/codegen/xtile 和 xla/backends/cpu/codegen/tiled 两个目录。差异很大的地方是：dot_op_emitter.cc 从 1482 行缩到 374 行，只剩策略选择；dot_kernel_emitter.cc 被删掉；旧的 ir_emitter 和 ir_emitter2 被删掉；xla_cpu_use_fusion_emitters 开关没了；ir_compiler.cc 从 517 行涨到 735 行；但 rsqrt.cc 还是缺少 AArch64 的快速路径。我们还有一些官方没有的基础设施：飞腾的 CPU 检测 cpu_features.cc、交叉编译配置和 XNNPACK SME patch。所以目前的取舍是，先在 yangqijun 上做通用优化，保留迁移的可能，官方 MLIR 架构暂不迁移。
