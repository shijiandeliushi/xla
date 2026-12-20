# 2026.11.15

## 交叉编译run_hlo_module
```bash
cd /home/xianghonghui/xla
bazel build --config=cross_compile_linux_arm64 --jobs=4 //xla/tools:run_hlo_module
```
使用上面的名=命令进行编译
  
  可以通过
  ```bash
  lscpu
  ```
  来查询cpu核心的信息。本电脑有6个cpu，12个线程，四个线程太慢，调整参数为 **--jobs=8**

  编译成功，最后信息如下：
  ```bash
  INFO: Analyzed target //xla/tools:run_hlo_module (37 packages loaded, 9513 targets configured).
INFO: Found 1 target...
Target //xla/tools:run_hlo_module up-to-date:
  bazel-bin/xla/tools/run_hlo_module
INFO: Elapsed time: 2176.700s, Critical Path: 143.14s
INFO: 1978 processes: 1 internal, 1977 local.
INFO: Build completed successfully, 1978 total actions
```


查询phythium上的cpu信息：
```text
user@Phytium-Pi:~$ lscpu
架构：                  aarch64
  CPU 运行模式：        32-bit, 64-bit
  字节序：              Little Endian
CPU:                    4
  在线 CPU 列表：       0-3
厂商 ID：               Phytium
  型号：                4
  每个核的线程数：      1
  每个座的核数：        2
  座：                  1
  步进：                0x0
  CPU 最大 MHz：        1500.0000
  CPU 最小 MHz：        187.5000
  BogoMIPS：            100.00
  标记：                fp asimd evtstrm aes pmull sha1 sha2 crc32 cpuid sha3 sh
                        a512
  型号：                3
  每个核的线程数：      1
  每个座的核数：        1
  座：                  2
  步进：                0x1
  CPU 最大 MHz：        1800.0000
  CPU 最小 MHz：        225.0000
  BogoMIPS：            100.00
  标记：                fp asimd evtstrm aes pmull sha1 sha2 crc32 cpuid sha3 sh
                        a512
Vulnerabilities:        
  Gather data sampling: Not affected
  Itlb multihit:        Not affected
  L1tf:                 Not affected
  Mds:                  Not affected
  Meltdown:             Mitigation; PTI
  Mmio stale data:      Not affected
  Retbleed:             Not affected
  Spec rstack overflow: Not affected
  Spec store bypass:    Not affected
  Spectre v1:           Mitigation; __user pointer sanitization
  Spectre v2:           Not affected
  Srbds:                Not affected
  Tsx async abort:      Not affected

```

## 上传运行
scp上传run_hlo_module,qwen3_moe_layer.before_optimizations.txt 到飞腾派的 **~/test** 下

```bash
file 文件名
```
可以用来查看可执行文件的架构，文件的编码，类型等

使用 **ldd**
```bash
ldd run_hlo_module_aarch64 2>&1
```
来查执行程序的动态库依赖是否齐全

第一次运行命令及输出：
```bash
user@Phytium-Pi:~/test$ time ./run_hlo_module_aarch64 \
  --platform=cpu \
  --input_format=hlo \
  --run_test_hlo_passes=true \
  --iterations=1 \
  qwen3_moe_layer.before_optimizations.txt

 ** Running qwen3_moe_layer.before_optimizations.txt** 
Running HLO module with runner Host...
已杀死

real    29m44.778s
user    29m36.905s
sys     0m3.534s
```
分析：
+ 由于run_hlo_module 自带--run_test_hlo_passes=false/true参数，所以而且要实现的优化过程是优化过的hlo->llvm IR阶段，所以可以直接使用run_hlo_module过程中导出优化后的hlo,下次直接用优化后的hlo作为input,这样可以省掉hlo优化过程。注意这个过程要在phythium上实现（用run_hlo_module_aarch64实现）
+ lscpu的结果中没有显示有NUMA节点，说明四个核心是共享内存的，整个qwen_layer专家过多，参数过大，加上编译的运行内存，导致内存不够用。采用轻量版的（5个专家）在进行尝试。
+ 由于编译过程是串行的，所以无法用多个核心

上传轻量版本的优化前hlo,**qwen3_moe_layer_small.before_optimizations.txt**  
在phythium再次运行并导出优化后的hlo  
```bash
export XLA_FLAGS="--xla_dump_to=$PWD --xla_dump_hlo_as_text"
time ./run_hlo_module_aarch64\
--platform=cpu\
--input_format=hlo\
--run_test_hlo_passes=true\
qwen3_moe_layer_small.before_optimizations.txt
```
  
  ```text

 ** Running qwen3_moe_layer_small.before_optimizations.txt** 
Running HLO module with runner Host...
WARNING: All log messages before absl::InitializeLog() is called are written to STDERR
I0000 00:00:1795439136.877257   27411 dump.cc:584] HloModule dump enabled with path prefix: , suffix: cpu_after_optimizations
I0000 00:00:1795439138.074460   27661 rsqrt.cc:179] Falling back to 1 / sqrt(x) for f32 false
... compiled and ran in 3.74319s.
Running HLO module with runner Interpreter...
... compiled and ran in 65.7084s.

** Results on cpu and Interpreter are close enough. **
0/1 runs failed.

real    2m14.956s
user    3m21.907s
sys     0m1.492s
```  
  
  编译用了3秒，运行用了一分钟左右

  再运行一边，导出html,中间结果导出到 **~/test/log**,从远程将轻量版的优化后的hlo计算图到=导出到本地 **/home/xianghonghui/xla/log/远程中间文件**

  下一步工作记录见[XLA_CPU后端路径分析和codegen路径的代码分析（部分）](./XLA_CPU后端路径分析和codegen路径的代码分析（部分）.md)