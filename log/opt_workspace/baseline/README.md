# 基线版本

## 配置
- CPU检测: IsPhytiumCpu() → neoverse-n1 ✅
- GEMM tile: Broadwell 默认 (11, 9, 1)
- GEMV factor: 8
- SLP: 禁用
- 其他算子: XLA 原始默认值

## 测试HLO文件
- test_gemm.hlo (128x128x128)
- test_relu.hlo (4096)
- test_layernorm.hlo (128x128)
- test_softmax.hlo (128x128)
