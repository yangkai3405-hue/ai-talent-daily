# Feishu / Lark Automation

## Runner variables

| Variable | Required | Purpose |
|---|---:|---|
| `REPORT_DATE` | Yes | Report date |
| `OUTPUT_DIR` | Yes | Output folder |
| `CODEX_BIN` | Yes | AI coding-agent CLI |
| `SEND_TO_FEISHU` | No | Set to `1` to send |
| `LARK_BIN` | Conditional | Required when sending |
| `LARK_PROFILE` | Conditional | Required when sending |
| `LARK_CHAT_ID` | Conditional | Required when sending |
| `RUNNER_TIMEOUT_SECONDS` | No | Generation timeout |
| `CODEX_SANDBOX` | No | Codex sandbox mode |

## Generate only

```bash
REPORT_DATE="2026-12-13" \
OUTPUT_DIR="$PWD/output" \
CODEX_BIN="codex" \
scripts/run-daily.sh
```

## Generate and send

```bash
SEND_TO_FEISHU=1 \
REPORT_DATE="2026-12-13" \
OUTPUT_DIR="$PWD/output" \
CODEX_BIN="codex" \
LARK_BIN="lark-cli" \
LARK_PROFILE="your-lark-cli-profile" \
LARK_CHAT_ID="your-target-chat-id" \
scripts/run-daily.sh
```

## launchd notes

- Launch at 09:15 if you want delivery around 09:30.
- Use absolute paths.
- launchd may not inherit your shell `PATH`; add tool paths explicitly.
- Keep logs under the repository's ignored `output/` folder.
- Do not place credentials in the plist.
