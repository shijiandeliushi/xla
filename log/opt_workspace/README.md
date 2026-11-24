# 飞腾派算子优化工作区

## 目录结构

| 目录 | 算子 | 优化方向 | 状态 |
|------|------|---------|:--:|
| baseline/ | 基线 | 无优化 (Broadwell默认 + -mcpu=neoverse-n1) | ✅ |
| 01_dot/ | dot | GEMM tile 精确调优 | ⏳ |
| 02_reduce/ | reduce | NEON vaddv 水平归约 | ⏳ |
| 03_tanh/ | tanh | NEON 多项式加速 | ⏳ |
| 04_rsqrt/ | rsqrt | NEON frsqrte | ⏳ |
| 05_transpose/ | transpose | NEON 块转置 | ⏳ |
| 06_concat/ | concat | NEON 批量拷贝 | ⏳ |

## 每个算子目录包含
- README.md -- 优化说明、修改文件
- *.hlo -- 测试用 HLO 文件
- before.txt -- 优化前基准数据
- after.txt -- 优化后测试数据
- *.patch -- 代码修改（可选）
