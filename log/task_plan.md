# 飞腾派 XLA LLM 推理多算子优化 — 任务跟踪

> 关联文档:
> - 需求分析: `log/2026-06-27-phytium-requirements-analysis.md`
> - 详细计划: `log/2026-06-27-phytium-execution-plan.md`
> - 原始需求: `log/2026-06-25-phytium-operator-optimization.md`, `log/2026-06-25-phytium-optimization-plan.md`

---

## Phase 0: 代码基线整理 (0.5h)

**状态**: pending

- [ ] 0.1 确认当前 uncommitted 变更的原因（GEMM tile 回退）
- [ ] 0.2 决策方案（保持回退 / 恢复 / 重新实现）
- [ ] 0.3 Commit 干净基线状态

---

## Phase 1: 基准测试基础设施 (3h)

**状态**: pending
**阻塞**: Phase 2-7

- [ ] 1.1 在 `run_hlo_module` 中添加 `--benchmark` 模式
- [ ] 1.2 实现编译一次 + 循环执行 N 次 + 计时
- [ ] 1.3 添加 `--dump_ir` 输出 LLVM IR
- [ ] 1.4 交叉编译 + 飞腾派验证

---

## Phase 2: 全算子基线测量 (2h)

**状态**: pending
**依赖**: Phase 1

- [ ] 2.1 创建 15+ 个算子的 HLO 测试文件
- [ ] 2.2 批量 benchmark 脚本
- [ ] 2.3 飞腾派实机测量
- [ ] 2.4 生成算子延迟占比报告
- [ ] 2.5 基于数据调整后续优先级

---

## Phase 3: GEMM tile 精确调优 (3h)

**状态**: pending
**依赖**: Phase 1, Phase 2

- [ ] 3.1 读取 FTC664 cache 参数
- [ ] 3.2 准备 tile 组合矩阵 + 自动扫描脚本
- [ ] 3.3 perf stat 验证 cache behavior
- [ ] 3.4 最优值写入源码（含正确平台检测）
- [ ] 3.5 交叉编译 + 验证

---

## Phase 4: reduce NEON 水平归约 (3h)

**状态**: pending
**依赖**: Phase 1, Phase 2

- [ ] 4.1 dump IR 确认 reduce 走哪个代码路径
- [ ] 4.2 检查 LLVM 后端是否已优化为 vaddv
- [ ] 4.3 如需要: 实现 NEON faddv 调用
- [ ] 4.4 IR dump + benchmark 验证

---

## Phase 5: Transformer Block 端到端 (2h)

**状态**: pending
**依赖**: Phase 2, Phase 3, Phase 4

- [ ] 5.1 构造 Transformer Block HLO [1,128,768]
- [ ] 5.2 飞腾派 benchmark
- [ ] 5.3 对比优化前后整体提升

---

## Phase 6: 图级 fusion 检查 (3h)

**状态**: pending
**依赖**: Phase 2

- [ ] 6.1 dump HLO 优化图，检查 fusion 状态
- [ ] 6.2 LayerNorm/GELU/Softmax fusion 分析
- [ ] 6.3 如需要: 增强 fusion 规则

---

## Phase 7: 选择性数学函数优化 (待定)

**状态**: pending
**进入条件**: Phase 2 显示 tanh/exp/rsqrt 延迟占比 >=3-5%

- [ ] 7.1 dump IR 确认当前生成方式
- [ ] 7.2 实现 NEON 快速数学函数
- [ ] 7.3 精度验证 + benchmark

---

## 决策记录

| 日期 | 决策 | 理由 |
|------|------|------|
| 2026-06-27 | benchmark 修改 run_hlo_module 而非新建程序 | 已有完整流程，增量改动小 |
| 2026-06-27 | SLP 保持禁用 | 实测飞腾派 ON/OFF <1% |
| 2026-06-27 | Phase 1 (benchmark) 必须在所有优化之前 | 当前无法分离编译和执行时间 |
