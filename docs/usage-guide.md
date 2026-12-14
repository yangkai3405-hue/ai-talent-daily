# 使用说明 / Usage Guide

This guide explains how to generate a local report, send it to Feishu/Lark, schedule it on macOS, customize it, and troubleshoot common issues.

## 1. Who is this for

- Recruiters and sourcing researchers
- HR business partners
- Talent-intelligence analysts
- Organization and workforce planners
- Teams building an AI talent-market briefing

## 2. Prerequisites

### Report generation

- macOS or Linux
- Bash
- An AI coding-agent CLI that can run non-interactively, such as `codex`
- Internet access

Check the command:

```bash
codex --version
```

### Optional Feishu sending

- `lark-cli` installed and authenticated
- A configured Lark CLI profile
- A target chat ID
- Permission to send messages to that chat

Check the command:

```bash
lark-cli --version
lark-cli profile list
```

## 3. Install

```bash
git clone https://github.com/YOUR_GITHUB_USERNAME/ai-talent-daily.git
cd ai-talent-daily
```

If you downloaded a ZIP file, unzip it and enter the folder.

## 4. Generate a report locally

Generate yesterday's report:

```bash
REPORT_DATE="$(TZ=Asia/Shanghai date -v-1d +%F)" \
OUTPUT_DIR="$PWD/output" \
CODEX_BIN="codex" \
scripts/run-daily.sh
```

Generate a specific date:

```bash
REPORT_DATE="2026-12-13" \
OUTPUT_DIR="$PWD/output" \
CODEX_BIN="codex" \
scripts/run-daily.sh
```

Expected outputs:

```text
output/2026-12-13.md
output/2026-12-13.pending-index.md
output/2026-12-13.generation-result.txt
```

## 5. Preview before sending

```bash
open output/2026-12-13.md   # macOS
less output/2026-12-13.md   # Linux/macOS terminal
```

Review:

- Date
- People, companies, and role changes
- Source links
- Credibility labels
- Privacy boundaries
- Whether every item is useful for recruiting or BP work

## 6. Send to Feishu / Lark

### 6.1 Configure

```bash
export SEND_TO_FEISHU=1
export LARK_BIN="lark-cli"
export LARK_PROFILE="your-lark-cli-profile"
export LARK_CHAT_ID="your-target-chat-id"
```

### 6.2 Run

```bash
REPORT_DATE="2026-12-13" \
OUTPUT_DIR="$PWD/output" \
CODEX_BIN="codex" \
scripts/run-daily.sh
```

The script sends the generated Markdown as a rich-text Feishu message.

### 6.3 Keep credentials outside the repository

Do not put real values in `.env`, committed scripts, or the launchd plist. Use environment variables or your platform's secret manager.

## 7. Run without the AI-agent runner

You can also use the prompt manually:

1. Open `prompts/daily-talent-report.md`.
2. Replace `REPORT_DATE` and `OUTPUT_DIR` with your values.
3. Paste it into your AI assistant.
4. Ask it to write the Markdown report.
5. Copy the output into `output/YYYY-MM-DD.md`.
6. Send it manually if needed.

## 8. Schedule on macOS with launchd

1. Copy the example plist:

```bash
cp scripts/launchd-example.plist ~/Library/LaunchAgents/com.example.ai-talent-daily.plist
```

2. Edit it and replace:
   - `/absolute/path/to/ai-talent-daily`
   - `your-lark-cli-profile`
   - `your-target-chat-id`
   - log paths

3. Load it:

```bash
launchctl bootstrap gui/$(id -u) \
  ~/Library/LaunchAgents/com.example.ai-talent-daily.plist
```

4. Test it:

```bash
launchctl kickstart gui/$(id -u)/com.example.ai-talent-daily
```

5. Check logs:

```bash
tail -f /absolute/path/to/ai-talent-daily/output/launchd.out.log
tail -f /absolute/path/to/ai-talent-daily/output/launchd.err.log
```

The example runs Monday-Friday at 09:15 so the report can be ready around 09:30.

## 9. Customize

### Change content ratio

Edit `prompts/daily-talent-report.md`:

```text
Domestic China-focused content: 70%-80%
Overseas content: no more than 20%-30%
```

### Add sources

Edit the `Source strategy` section. Keep sources public and credible.

### Change the report structure

Edit `templates/report-template.md` and the output-section list in the prompt together. Keeping them synchronized makes automation more reliable.

### Change timeout

```bash
RUNNER_TIMEOUT_SECONDS=600 scripts/run-daily.sh
```

## 10. Deduplication workflow

The generated report also writes `YYYY-MM-DD.pending-index.md`.

After a successful send, append its unique index lines to your own persistent index. The next report should read that index and avoid repeating the same event or skill.

Template:

```text
templates/dedup-index.md
```

## 11. Troubleshooting

### `command not found: codex`

Set the full path:

```bash
CODEX_BIN="/absolute/path/to/codex" scripts/run-daily.sh
```

### `command not found: lark-cli`

Set the full path:

```bash
LARK_BIN="/absolute/path/to/lark-cli" scripts/run-daily.sh
```

### Sources time out

- Use the fixed RSS feeds first.
- Count failures by domain, not by query.
- Do not treat four failed queries on one domain as four failed sources.
- Continue to credible domestic media pages.

### Feishu sending fails

Check:

```bash
lark-cli profile list
lark-cli auth status --json --verify
```

Then confirm the profile and chat ID. Do not commit these values.

### launchd cannot find commands

launchd may not inherit your shell `PATH`. The example runner explicitly adds common paths. If your tools are elsewhere, set `CODEX_BIN` and `LARK_BIN` to absolute paths.

## 12. Validation

Before contributing or publishing changes:

```bash
scripts/validate.sh
```

This checks required files, report structure, script syntax, and private identifiers.
