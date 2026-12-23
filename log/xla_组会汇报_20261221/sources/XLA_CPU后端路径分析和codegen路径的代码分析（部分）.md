# 2026.12.14
## XLA的CPU后端两条路径的本质区别

一句话：**codegen 是“编译器自己生成计算指令”，库融合是“编译器只生成一条调用指令，计算交给外部库”。**

| | codegen 路径 | 库融合路径 |
|---|---|---|
| 谁写计算代码 | XLA 自己的 LLVM 后端 | XNNPACK / oneDNN / YNNPACK 等外部库 |
| 编译产物 | LLVM IR → 目标机器码 | 一条 `call`，目标是库里的函数符号 |
| 优化视野 | 只能看到单个 HLO 算子或一个 fusion 内部 | 库内部有整套手写 SIMD 微内核 |
| 典型算子 | elementwise、reduce、broadcast、transpose、control flow | conv、GEMM 这类稠密线性代数 |
| 可控性 | 高，能针对 ISA 精调 | 低，基本黑盒 |
| 依赖 | 无 | 要链接库、要匹配 ABI |

## 在 XLA CPU 后端里的实际情况

这里有个容易误解的点：**CPU 后端的 matmul 从来不是 codegen 出来的**。跟 GPU 后端不同（GPU 会真的生成 GEMM kernel 的机器码），CPU 上是直接调现有的库。所以在 CPU 里，这个对比实际上是“调哪个库”和“自己生成标量/向量指令”的对比。

具体的三条路：

1. **纯 codegen**：elementwise、reduce、broadcast 这些由 `IrEmitter` 生成 LLVM IR，最后变成真正的 NEON 指令
2. **默认库调用**：dot / conv 生成对 Eigen 运行时函数的调用，比如 `__xla_cpu_runtime_EigenMatMulF32`，实现见 [dot_op_emitter.cc:825](xla/service/cpu/dot_op_emitter.cc#L825)
3. **库融合**：更早一步，在 HLO 层就把 dot / conv 整个替换成一个 fusion 或 custom call，交给 XNNPACK / oneDNN / YNNPACK  

我们研究的是 **codegen** 路径，结合run_hlo_module模块：
```text
qwen3_moe_layer_small.before_optimizations.txt（467 行文本）
        │
        ▼ ① 解析：文本 → HloModule 内存对象（校验形状/布局）
        │
        ▼ ② HLO 优化 Pass 管线（几十个 Pass 串行，每个 Pass 输入图→改写→输出图）
        │     代数化简 / 常量折叠 / CSE / 算子融合 / 布局分配 / topk 降级 ...
        │
        ▼ ③ 优化完成 → dump: *.cpu_after_optimizations.txt   ← 图"进化"的终点
        │
        ▼ ④ 缓冲区分配（HLO 不再变，附加内存映射）
        │     dump: *-buffer-assignment.txt / *-memory-usage-report.txt
        │
        ▼ ⑤ LLVM IR 生成（emitter：HLO 翻译成 LLVM 函数）★ HLO 在这一步消失
        │     dump: *.ir-no-opt.ll
        │
        ▼ ⑥ LLVM 优化（NEON 向量化/循环展开/FMA 合并/Tile 展开）
        │     dump: *.ir-with-opt.ll
        │
        ▼ ⑦ 机器码生成（LLVM 后端 → aarch64 目标文件）
        │     dump: obj-file.*.o
        │
        ▼ ⑧ 执行：直接跑机器码（此时已没有任何 HLO）
              Interpreter 平台例外：解释执行 HLO（所以你看到它 65.7s，很慢）
```
对应5,6阶段  

## 官方仓库最新动态
通过拉取官方最新动态main至本地official分支并与yangqijun分支对比发现，在CPU后端方面的区别。
### yangqijun分支
yangqijun分支是2025.11月份的官方代码+本地的更新提交，CPU后端的代码生成方式是直接生成LLVM IR,代码目录是 **xla/backends/cpu/codegen/ + xla/codegen/emitters/**
### official分支

2026.12的官方main分支，CPU后端架构为MLIR：HLO->MLIR(XLA方言)->XTile切块方言->降级为LLVM，代码目录不变，但增加了xtile的部分  

---
先梳理一下代码结构，处理逻辑，先看yangqijun分支能做什么工作  
ai提供的与架构无关的工作：rsqrt NEON（官方也没做）、LLVM 优化档位、reduce/transpose 向量化  
yangqijun独有的基础设施：独有的基础设施	飞腾 CPU 检测、交叉编译配置、XNNPACK SME patch（不在codegen使用范围内）

## yangqijun分支CPU后端代码分析
### 总流程
```text
                    用户 HLO（优化前）
                          │
    LLVMCompiler::Compile  [xla/service/llvm_compiler.cc:36]
         ├── ① RunHloPasses            [xla/service/cpu/cpu_compiler.cc:1169]
         │      ├── ThroughLayoutAssn   :584   （化简/融合前处理/布局分配）
         │      └── AfterLayoutAssn     :987   （融合/拷贝插入/布局之后清理）
         └── ② RunBackend              [cpu_compiler.cc:2111]
                 └── CompileCpuExecutable  [cpu_compiler.cc:1695]
                       ├── CreateHloSchedule + CreateBufferAssignment  :1793-1799
                       │     └─ 这里 dump 出 cpu_after_optimizations.txt
                       ├── IrEmitter (nested)  :1826 —— 生成嵌入式计算（reduce 内部等）的 LLVM 函数
                       ├── IrEmitter2          :1845 —— 旧路径的 host kernel（见下）
                       └── ThunkEmitter::EmitEntryComputation  :1850
                             ↓ 逐条 HLO 指令生成 Thunk（执行计划节点）
                          ConsumeKernels :1856 → 各 kernel 的 LLVM module
                             ↓
                    IrCompiler 编译（LLVM 优化 + 机器码）  [xla/backends/cpu/codegen/ir_compiler.cc]
                             ↓
                      CpuExecutable（thunks + buffer assignment + kernel 库）
                             ↓
  执行：CpuExecutable::ExecuteThunks [cpu_executable.cc:240]
        → ThunkExecutor::Execute [xla/backends/cpu/runtime/thunk_executor.cc]
        → 每个 Thunk 执行（KernelThunk 调 kernel 函数 / DotThunk 调 Eigen…）
```
run_hlo_module出去工具包装外壳，内部运行处理流程和上面一致  
让ai读代码生生成流程图[CPU后端处理流程图](../类关系图/CPU后端处理流程图.drawio)，依据流程看代码。  

# 2026.12.15
## 读代码
### std:move()
+ std::move 是你对编译器给出的承诺：“这个对象我后面不要了，请调用移动构造”。
+ 移动 = 把指向资源的指针交给对方，并把源对象的对应指针置空；源对象仍然存在，只是空了。
+ 被 move 后的对象只能析构或重新赋值，不能再读其资源内容；它不再是原来的资源所有者。

### RunBackend()
```c
TF_ASSIGN_OR_RETURN(
      std::unique_ptr<CpuExecutable> cpu_executable,
      CompileCpuExecutable(std::move(module), thunk_emitter_options,
                           std::move(ir_compiler)));
```
中调用 **CompileCpuExecutable()** ，最后返回对象指针：
```c
return std::unique_ptr<Executable>(std::move(cpu_executable))
```
---

### CompileCpuExecutable()
+ **GetIRModuleHooks()** 创建优化前,后的钩子，公外部注入回调
+ 创建**llvm_context**和**llvm_module**上下文和目标机器**target_machine**，返回的 TargetMachine 就是 LLVM 的“目标机器描述对象”
+ 为llvm模块传入目标机器的ABI布局规则  

```c  
llvm_module->setDataLayout(target_machine->createDataLayout());
```
```c
  if (pic_level != llvm::PICLevel::NotPIC) {
    llvm_module->setPICLevel(pic_level);
  }
  if (pie_level != llvm::PIELevel::Default) {
    llvm_module->setPIELevel(pie_level);
  }
  ```
+ 给 LLVM 模块设置与位置无关代码相关的属性（PIC/PIE）。它是 AOT 编译链路的一部分，决定生成的机器码使用“绝对地址”还是“相对于当前 PC 的地址”。
+ 定义**调试参数** 和 **最终的机器码对象文件向量**,从传入的hlo module获取调试参数对象
```c
const DebugOptions& debug_options = module->config().debug_options();

  // We collect compiled object files (machine code) so we can export
  // CpuExecutable to an AOT compilation result.
  std::vector<ObjFileProto> obj_files;
  ```

+ 从调试参数对象中获取并行编译切块数量
```c
  // We split LLVM module and distribute it across separate DyLibs to enable
  // parallel compilation at run time.
  size_t parallel_codegen_split_count =
      debug_options.xla_cpu_parallel_codegen_split_count();
  VlogMaxIsa(debug_options.xla_cpu_max_isa());
```

+ 将钩子放到结构体中并注册到编译器对象中，把这三个回调存进 IrCompiler 对象里。之后每次 IrCompiler 处理一个 LLVM 模块（优化前、优化后、代码生成后）都会调用对应钩子。**注意 std::move：ir_compiler_hooks 是函数内局部变量，注册后所有权转到 IrCompiler 内部**。
```c
 // Compiler hooks to intercept compiled LLVM IR modules.
  IrCompiler::CompilationHooks ir_compiler_hooks{
      pre_optimization_ir_hook,
      post_optimization_ir_hook,
      CreateOrcJITPostCompilationHook(module.get(), &obj_files),
  };

  ir_compiler->register_compilation_hooks(std::move(ir_compiler_hooks));
```

+ 这段代码是在给 JIT 引擎准备一个“运行时符号定义生成器”：当 JIT 编译出的机器码引用了某个外部运行时函数（如 memcpy、__powisf2、__gnu_f2h_ieee）时，由它负责把这些符号“定义”出来（映射到宿主程序里已编译好的函数地址），这样 LLVM 的 ORC JIT 链接器才能完成重定位。让 JIT 编译产物能正常链接到 XLA:CPU 宿主程序里的运行时函数.
```c
  ExecutionEngine::DefinitionGenerator definition_generator =
      [](const llvm::DataLayout& data_layout) {
        return std::make_unique<BuiltinDefinitionGenerator>(data_layout);
      };
```


+ **llvm_module_compiler** JIT或者AOT编译期指针。is_aot_compilation 决定走哪个分支，该参数由调用放设置，**RunBackend()**函数将其是为false,采用JIT编译;**CompileAheadOfTimeThunks()**将其设置为true,采用AOT。同理，创建JIT编译选项，创建JIT编译器并包装（注意所有权转让）。
```c
//llvm_module_compiler 是后面“把 LLVM 模块编译成机器码/目标文件”的统一抽象接口，两种模式各有一个子类。
 std::unique_ptr<LlvmMultipleModuleCompiler> llvm_module_compiler;

  // We don't want to JIT in AOT compilation mode.
  if (!thunk_emitter_options.is_aot_compilation) {
    // Options for orchestrating the JIT compilation process.
    JitCompiler::Options jit_compiler_options{
        /*num_dylibs=*/parallel_codegen_split_count,
        /*definition_generator=*/std::move(definition_generator),
    };
    TF_ASSIGN_OR_RETURN(auto jit_compiler,
                        JitCompiler::Create(std::move(jit_compiler_options),
                                            std::move(ir_compiler),
                                            GetCompilationTaskRunner()));
    llvm_module_compiler = std::make_unique<JitLlvmMultipleModuleCompiler>(
        std::move(jit_compiler));
  } else {
    llvm_module_compiler = std::make_unique<AotLlvmMultipleModuleCompiler>(
        llvm_module.get(), std::move(ir_compiler));
  }
```
+ 根据上一层函数**RunBackend()**中传入的**thunk_emitter_options.is_aot_compilation**的值为false知，run_hlo_module对hlo采用的JIT编译模式。
+ 在 **--xla_hlo_profile** 参数开启时，打印出“每条指令花了多少时间或做了多少 FLOPs”的报告。[对应代码](../xla/service/cpu/cpu_compiler.cc#L1782)
+ 取开关 → 排执行顺序 → 分配缓冲区 → dump 优化后 HLO 供你观察[对应代码](../xla/service/cpu/cpu_compiler.cc#L1788-1799)
+  - IrEmitter（nested_ir_emitter）：只负责为嵌入在 **kernel 内部的子计算**生成 LLVM 函数（例如 reduction 的内部计算函数）；
   - IrEmitter2：负责**顶层 host kernel**（fusions、elementwise 等）的旧路径发射；
   - ThunkEmitter：把这些函数**包装成 Thunk**（执行计划节点）。
+ 发射在编译器环境下指的是代码生成，具体就是将HLO指令翻译成LLVM IR的函数，指令和循环。发射器一般是 **..Emitter**，即进行代码翻译的工具。
+ 发射只是hlo->llvm IR的过程，后续的后续的寄存器分配、指令选择、NEON 向量化等由 LLVM 完成。
+ **kernels** 变量用来存llvm的函数
+ llvm_module 是“主模块”，装嵌套计算和 IrEmitter2 的 host kernel；kernels 是一组**各自独立的 kernel 模块**；这次 HLO 的全部 LLVM IR = 两者之和（再减去不产生 IR 的库调用/控制流），它们最终都会被交给 llvm_module_compiler 编译成机器码。
+ 定义匿名函数进行追加[对应代码](../xla/service/cpu/cpu_compiler.cc#L1864)
+ 对**kernels**中的每个函数调用一次**thunk_kernel_fmt**进行追加，相当于将所有kernels中的函数拼接成[**thunks_ir**](../xla/service/cpu/cpu_compiler.cc#L1870)(string类型,用\n连接)  
至此，**CompileCpuExecutable()** 中thunks_ir和llvm_ir都已生成完成并验证dump,后续是继续优化llvm IR和编译成机器码的过程。