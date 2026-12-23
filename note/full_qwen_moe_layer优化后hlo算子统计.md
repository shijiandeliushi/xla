本次统计的对象是你当前已有的 **full Qwen3-MoE layer** 优化后 HLO：

[module_0043.jit_qwen3_moe_layer.cpu_after_optimizations.txt](/home/xianghonghui/xla/log/qwen3_moe/hlo/module_0043.jit_qwen3_moe_layer.cpu_after_optimizations.txt)

其 entry 的输入形状为 `f32[1,64,2048]`，与 [qwen3_moe_layer.before_optimizations.txt](/home/xianghonghui/xla/log/qwen3_moe/hlo/qwen3_moe_layer.before_optimizations.txt) 对应。统计口径如下：

- 统计所有 HLO computation 中的指令，包括 `entry`、`fused_computation`、`parallel_*`、`region_*`（归约子计算）和 `compare-*`；
- 包含 `ROOT` 指令；
- 包含每个子计算里的 `parameter` 和 `constant`；
- 按 HLO instruction 计数，这并非运行时执行次数。

## 总量

| 统计项 | 数量 |
|---|---:|
| HLO computation 数 | 126 |
| HLO instruction 数 | 1328 |
| entry computation instruction 数 | 114 |

各 computation 的指令分布如下：

| 类型 | computation 数 | instruction 数 |
|---|---:|---:|
| entry | 1 | 114 |
| `fused_computation` | 55 | 995 |
| `parallel_*` | 52 | 163 |
| `region_*` | 17 | 51 |
| 排序比较器 `compare-*` | 1 | 5 |

## Entry computation 中的算子

Entry 共有 114 条指令：

| 算子 | 数量 |
|---|---:|
| `call` | 52 |
| `dot` | 29 |
| `parameter` | 11 |
| `fusion` | 9 |
| `reduce` | 3 |
| `reduce-window` | 3 |
| `constant` | 2 |
| `get-tuple-element` | 2 |
| `bitcast` | 1 |
| `iota` | 1 |
| `sort` | 1 |

其中 52 个 `call` 对应 52 个 `parallel_*` computation，属于 CPU `ParallelTaskAssigner` 生成的并行任务包装结构。

## 全模块 opcode 统计

“全模块”包含所有子 computation；“fusion 内部”表示这 55 个 `fused_computation` 中的指令。其余少量指令分布在 `parallel_*`、`region_*` 和比较器中。

| 算子 | 全模块 | entry | fusion 内部 |
|---|---:|---:|---:|
| `parameter` | 273 | 11 | 113 |
| `bitcast` | 193 | 1 | 192 |
| `broadcast` | 173 | 0 | 173 |
| `constant` | 128 | 2 | 126 |
| `compare` | 77 | 0 | 77 |
| `add` | 61 | 0 | 47 |
| `fusion` | 55 | 9 | 0 |
| `multiply` | 54 | 0 | 52 |
| `select` | 52 | 0 | 52 |
| `call` | 52 | 52 | 0 |
| `slice` | 46 | 0 | 46 |
| `dot` | 29 | 29 | 0 |
| `and` | 24 | 0 | 24 |
| `gather` | 24 | 0 | 24 |
| `divide` | 11 | 0 | 11 |
| `exponential` | 10 | 0 | 10 |
| `reduce` | 9 | 3 | 6 |
| `negate` | 9 | 0 | 9 |
| `iota` | 8 | 1 | 7 |
| `reduce-window` | 8 | 3 | 0 |
| `subtract` | 4 | 0 | 4 |
| `rsqrt` | 4 | 0 | 4 |
| `maximum` | 3 | 0 | 0 |
| `transpose` | 3 | 0 | 3 |
| `copy` | 3 | 0 | 3 |
| `concatenate` | 3 | 0 | 3 |
| `bitcast-convert` | 2 | 0 | 2 |
| `xor` | 2 | 0 | 2 |
| `cosine` | 2 | 0 | 2 |
| `sine` | 2 | 0 | 2 |
| `get-tuple-element` | 2 | 2 | 0 |
| `power` | 1 | 0 | 1 |
| `sort` | 1 | 1 | 0 |
| **合计** | **1328** | **114** | **995** |

## 优化前后的变化

| 指标 | 优化前 | 优化后 |
|---|---:|---:|
| 总 instruction 数 | 475 | 1328 |
| computation 数 | 18 | 126 |
| entry instruction 数 | 367 | 114 |
| fusion instruction 数 | 0 | 55 |
| `call` instruction 数 | 36 | 52 |

优化后总 instruction 数反而增加，是因为：

- `FusionWrapper` 将大量逐元素指令封装进 55 个 `fused_computation`；
- `ParallelTaskAssigner` 生成了 52 个 `parallel_*` 子计算和对应的 `call`；
- 这些子计算中会复制 `parameter`、`constant` 等 HLO 表示层指令。

因此，优化后的 1328 条 HLO instruction 不能直接当作运行时算子数来比较；entry 数量从 367 降到 114，更能反映顶层调度结构的变化。

## 观察结果

- **55 个 fusion instruction，全部是 `kind=kLoop`**，对应 55 个 fused computation。
- fused computation 中有 995 条指令，是优化最集中的地方。
- 全模块中最多的指令依次是 `bitcast`（193）、`broadcast`（173）、`compare`（77）、`add`（61）、`multiply`（54）、`select`（52）。这些主要都在 fusion 内部。
- 29 个 `dot` 全部在 entry 中，没有进入 fusion；其输出形状分布为：
  - 16 个 `f32[64,768]`
  - 9 个 `f32[64,2048]`
  - 2 个 `f32[32,64,64]`
  - 1 个 `f32[64,2560]`
  - 1 个 `f32[64,128]`
- 4 个 `rsqrt` 全部位于 fused computation 中，对应之前的 RMSNorm 计算。
- 优化后，`reshape` 从 70 个降为 0 个；`topk` 指令消失，变成 1 个 `sort`。
- 优化后没有 `while`、`conditional`、`custom-call`、`convolution` 等指令。

## 关于 small HLO

当前目录里只有 full Qwen HLO 的优化后版本，`qwen3_moe_layer_small` 只有优化前的版本。如果你要统计的是 small HLO，需要在超算上使用 `--xla_dump_to` 重新 dump 它的优化后 HLO，然后把 `*.cpu_after_optimizations.txt` 传回来，我可以再按相同方式统计。


## hlo代码的层级
```text
HloModule
  ├─ HloComputation* entry_computation_      // 其中一个 computation，被指定为入口
  ├─ vector<unique_ptr<HloComputation>> computations_
  │    ├─ HloComputation  // main.493，即 entry computation
  │    │    ├─ HloInstruction  // parameter、call、dot、fusion、...
  │    │    ├─ HloInstruction
  │    │    └─ HloInstruction  // root instruction
  │    ├─ HloComputation  // fused_computation.54
  │    │    ├─ HloInstruction  // parameter、rsqrt、broadcast、...
  │    │    └─ HloInstruction  // root instruction
  │    ├─ HloComputation  // parallel_* 
  │    ├─ HloComputation  // region_*（reduce 的 reducer）
  │    └─ ...
  └─ HloModuleConfig / HloSchedule / ...
  ```

HloComputation 分为 两种：
- entry_computation_，即 entry computation
- computations_，即其他 computation

其他computation 也会有一些分类  
entry computation中的instruction称为**entry computation instruction** 
