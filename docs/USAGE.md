# 使用指南

本指南说明如何在本仓库中使用 AI 代理自定义、数据合规钩子、Prompt 和 Skill。

## 1. 安装钩子

在目标仓库根目录执行：

```bash
bash .github/hooks/install_hooks.sh
```

该脚本将：
- 创建 `.git/hooks/pre-commit`
- 使 `.github/hooks/check_data_compliance.sh` 可执行
- 让提交时自动运行数据合规检查

## 2. 手动运行合规检查

如果你想手动执行检查：

```bash
bash .github/hooks/check_data_compliance.sh
```

该脚本会扫描常见文本/代码文件，检测如下敏感信息：
- API Key / Access Token
- Bearer Token
- Client Secret
- Private Key 片段
- AWS Key 等

## 3. 使用 Prompt

Prompt 文件位于：`.github/prompts/stock-point-extract.prompt.md`

在 Copilot Chat 或其它 AI 方式中使用时，调用名称：

- `股票要点提炼`

该 prompt 会将公告、新闻或财报文本提炼成：
- 简短结论
- 关键信号
- 影响指标
- 数据来源
- 局限与建议

## 4. 使用 Skill

Skill 文件位于：`.github/skills/finance-hot-news/SKILL.md`

适用于需要抓取并规范化财经热点新闻、公告、交易所通告的场景。

调用它时，建议提供：
- `sources`: 支持 `news`, `exchange`, `sec`, `custom_url`
- `since`: ISO 8601 起始时间
- `max_items`: 最大条数

输出应包含：
- id
- title
- source
- url
- published_at
- summary
- entities
- raw_html

## 5. 代理说明文件

`.github/AGENTS.md` 说明了本项目中 AI 代理应当遵循的行为与输出格式，重点包括：
- 数据源与合规要求
- 输出结构与免责声明
- 样例代码约定

## 6. 在其他仓库中复用

如果你要在其他仓库复用这套配置：

1. 复制 `.github/` 目录到目标仓库根目录
2. 运行安装脚本
3. 检查是否存在目标仓库已有 `.git/hooks/pre-commit`，如有冲突请手动合并

## 7. 备注

本仓库主要用于演示与辅助 AI 投研流程，不应直接用于生产交易策略。任何投资建议类说明都应补充合法免责声明。
