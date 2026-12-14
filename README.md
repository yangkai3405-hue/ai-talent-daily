# AI Talent Daily

AI Talent Daily is an open-source prompt-and-automation kit for building a daily **AI / technology talent-flow briefing** for recruiters, HR business partners, talent researchers, and organization leaders.

It focuses on:

- Executive and founder movement at large technology and AI companies
- Research, engineering, product, infrastructure, and go-to-market leadership changes
- AI recruiting and talent-market signals
- Practical `AI for HR / BP` skills
- A domestic-first source strategy for China-focused reporting

The repository is deliberately generic: it contains prompts, templates, examples, and a configurable runner. It does not contain private Feishu credentials, chat IDs, logs, or historical internal reports.

## What you get

- A reusable daily-report prompt
- A fixed report template
- A deduplication index template
- A domestic-first information-source strategy
- An optional Feishu/Lark sending workflow
- A macOS launchd scheduling example
- A complete [usage guide](docs/usage-guide.md)
- Operational lessons from running a daily report in production

## Quick start

```bash
git clone https://github.com/YOUR_GITHUB_USERNAME/ai-talent-daily.git
cd ai-talent-daily

REPORT_DATE="$(TZ=Asia/Shanghai date -v-1d +%F)" \
OUTPUT_DIR="$PWD/output" \
CODEX_BIN="codex" \
scripts/run-daily.sh
```

The generated report is written to:

```text
output/YYYY-MM-DD.md
```

## Optional Feishu sending

```bash
export SEND_TO_FEISHU=1
export LARK_PROFILE="your-lark-cli-profile"
export LARK_CHAT_ID="your-target-chat-id"
export LARK_BIN="lark-cli"

REPORT_DATE="2026-12-13" scripts/run-daily.sh
```

Feishu sending is opt-in. The default mode only writes a local Markdown file.

## Report structure

```markdown
## 🧭 AI 招聘与高端人才流动日报 | YYYY-MM-DD

### 👥 国内大厂与创业领军人才流动
### 🧠 AI 招聘与人才市场
### 🌏 海外高影响动态
### 🛠️ AI for BP 技能提升
### ✅ 今日 BP 可执行动作
```

## Repository map

```text
ai-talent-daily/
├── README.md
├── LICENSE
├── CONTRIBUTING.md
├── SECURITY.md
├── prompts/daily-talent-report.md
├── templates/report-template.md
├── templates/dedup-index.md
├── examples/example-report-cn.md
├── examples/example-index.md
├── docs/usage-guide.md
├── docs/source-strategy.md
├── docs/feishu-automation.md
├── docs/lessons-learned.md
├── docs/privacy.md
├── scripts/run-daily.sh
├── scripts/launchd-example.plist
└── scripts/validate.sh
```

## Safety boundaries

This project is for public-information research. Do not use it to collect private candidate data, contact information, non-public compensation, or unverifiable personal claims.

See [docs/privacy.md](docs/privacy.md).

## License

MIT. See [LICENSE](LICENSE).
