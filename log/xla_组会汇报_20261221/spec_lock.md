<!-- ppt-master-schema: spec-lock/v1 -->
# Execution Lock

## canvas
- viewBox: 0 0 1280 720
- format: ppt169

## communication
- primary_language: zh-CN
- audience: 课题组老师与同学（熟悉编译器与机器学习，对 XLA 有基本了解但未跟进具体进展）
- objective: 讲清 XLA CPU 后端的研究路线、已完成的端到端验证与代码分析，使听众能复述主线并对下一步 dot tile 与 rsqrt NEON 优化形成共识
- core_message: 已完成 Qwen3-MoE HLO 生成、飞腾派 run_hlo_module 端到端跑通与 XLA CPU 后端代码梳理，下一步聚焦 dot tile 与 rsqrt NEON 等 codegen 优化
- consumption_mode: balanced

## mode
- mode: custom
- mode_references: narrative
- mode_behavior: 以 narrative 的问题链组织主线：为什么做→完成到哪一步→观察到什么→下一步；页面标题保持就事论事，但每章开头用一句问题或判断带入。

## visual_style
- visual_style: soft-rounded

## colors
- background: #FFFFFF
- secondary_bg: #F3F6FA
- primary: #143D63
- accent: #D97706
- secondary_accent: #4F86B8
- body_text: #1F2933
- secondary_text: #5A6B7B
- divider: #D9E1EA

## typography
- font_family: Microsoft YaHei, Arial, sans-serif
- title_family: SimSun, Georgia, serif
- body_family: Microsoft YaHei, Arial, sans-serif
- code_family: Consolas, monospace
- footnote_family: Microsoft YaHei, Arial, sans-serif
- body: 24
- title: 42
- subtitle: 32
- annotation: 18
- code: 18
- footnote: 14

## icons
- library: chunk-filled
- inventory: chunk-filled/microchip, chunk-filled/chart-line, chunk-filled/chart-bar, chunk-filled/code, chunk-filled/terminal, chunk-filled/database, chunk-filled/badge-check, chunk-filled/file, chunk-filled/target, chunk-filled/arrow-right, chunk-filled/list-ordered, chunk-filled/book-open, chunk-filled/clock, chunk-filled/wrench, chunk-filled/flag, chunk-filled/bug, chunk-filled/git-branch, chunk-filled/cube

## page_rhythm
- P01: anchor
- P02: dense
- P03: dense
- P04: dense
- P05: dense
- P06: dense
- P07: anchor
- P08: dense
- P09: dense
- P10: dense

## pptx_structure
- mode: flat

## page_visualizations
- P10: table/comparison_matrix

## forbidden
- `mask`, `<style>`, `class`, external CSS, `<foreignObject>`, `textPath`, `@font-face`, `<animate*>`, `<set>`, `<script>` / event attributes, `<iframe>`
- HTML named entities in text; write typography as raw Unicode and escape XML reserved characters
- 不使用图片素材；流程示意、对比表与代码框全部用原生 SVG 图形与等宽文本绘制 (user)
