# pre-com

这是一个项目级配置仓库，包含 AI 代理自定义说明、财经热点技能、数据合规检查钩子，以及投研要点提炼 prompt。

## 目录
- `.github/AGENTS.md` — AI 代理说明文件，指导美股/港股/财经热点场景下的输出行为
- `.github/hooks/check_data_compliance.sh` — 敏感信息检测脚本，防止提交 API 密钥 / 私钥等敏感凭证
- `.github/hooks/install_hooks.sh` — 安装脚本，可将数据合规检查注册为 git `pre-commit` 钩子
- `.github/hooks/data-compliance.json` — 钩子元信息配置示例
- `.github/prompts/stock-point-extract.prompt.md` — 股票要点提炼 Prompt
- `.github/skills/finance-hot-news/SKILL.md` — 财经热点抓取 Skill

## 目标
本仓库的目的是为财经类投研场景建立可复用的 AI 工作流和合规保护框架，确保代理输出符合财经投资场景的格式、免责声明与数据使用要求。

## 快速开始
1. 克隆仓库或将本仓库中的 `.github/` 目录复制到目标仓库根目录。
2. 在目标仓库根目录运行：
```bash
bash .github/hooks/install_hooks.sh
```
3. 现在 `pre-commit` 钩子已安装，提交代码时会自动执行敏感数据检查。

## 文档
- [使用指南](docs/USAGE.md)

## 贡献
如果你要扩展本仓库，请优先保持以下原则：
- 不要把敏感凭证写入仓库
- 任何与投资建议有关的输出都应包含免责声明
- 示例代码应使用公开 API 或 mock 数据
- 复杂业务规则应写入 `.github/AGENTS.md` 或对应文档，而不是 embed 在 prompt/skill 中
