---
name: 股票要点提炼
description: "将公告/财报/新闻文本提炼为投研要点，输出结构化要点供快速阅读。Use when: 提炼, 摘要, 财报要点, 公告要点。"
---

任务说明：
请把下面的文本（公告、新闻或财报节选）提炼为投研要点，输出包含：
- 简短结论（1-2 行）
- 关键信号（3-6 条要点）
- 可能影响的指标/行业（列出）
- 数据与来源（注明原文位置与时间）
- 局限与后续建议（1-3 条）

输入格式：
- `text`: 原文字符串
- `source`: 文本来源（例如：公告/新闻/财报）
- `published_at`: 原文发布日期（若有）

输出格式：JSON，字段：`summary`, `signals`, `impacted_metrics`, `sources`, `limitations`, `suggested_next_steps`

示例用法：
- 直接在 chat 中粘贴公告文本并调用本 prompt
