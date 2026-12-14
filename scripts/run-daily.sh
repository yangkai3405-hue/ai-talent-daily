#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"

REPORT_DATE="${REPORT_DATE:-$(TZ=Asia/Shanghai date -v-1d +%F)}"
OUTPUT_DIR="${OUTPUT_DIR:-$ROOT/output}"
CODEX_BIN="${CODEX_BIN:-codex}"
CODEX_SANDBOX="${CODEX_SANDBOX:-workspace-write}"
RUNNER_TIMEOUT_SECONDS="${RUNNER_TIMEOUT_SECONDS:-900}"
SEND_TO_FEISHU="${SEND_TO_FEISHU:-0}"
LARK_BIN="${LARK_BIN:-lark-cli}"
LARK_PROFILE="${LARK_PROFILE:-}"
LARK_CHAT_ID="${LARK_CHAT_ID:-}"
DRY_RUN="${DRY_RUN:-0}"

if [[ -z "$REPORT_DATE" || ! "$REPORT_DATE" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
  echo "REPORT_DATE must be YYYY-MM-DD" >&2
  exit 2
fi

mkdir -p "$OUTPUT_DIR"
DRAFT="$OUTPUT_DIR/$REPORT_DATE.md"
PENDING="$OUTPUT_DIR/$REPORT_DATE.pending-index.md"
RESULT="$OUTPUT_DIR/$REPORT_DATE.generation-result.txt"
PROMPT="$ROOT/prompts/daily-talent-report.md"

if [[ ! -f "$PROMPT" ]]; then
  echo "Missing prompt: $PROMPT" >&2
  exit 2
fi

if [[ "$DRY_RUN" == "1" ]]; then
  cat <<CONFIG
REPORT_DATE=$REPORT_DATE
OUTPUT_DIR=$OUTPUT_DIR
CODEX_BIN=$CODEX_BIN
CODEX_SANDBOX=$CODEX_SANDBOX
RUNNER_TIMEOUT_SECONDS=$RUNNER_TIMEOUT_SECONDS
SEND_TO_FEISHU=$SEND_TO_FEISHU
LARK_BIN=$LARK_BIN
LARK_PROFILE=${LARK_PROFILE:+configured}
LARK_CHAT_ID=${LARK_CHAT_ID:+configured}
DRAFT=$DRAFT
CONFIG
  exit 0
fi

if ! command -v "$CODEX_BIN" >/dev/null 2>&1; then
  echo "CODEX_BIN not found: $CODEX_BIN" >&2
  echo "Set CODEX_BIN to an absolute path if it is not on PATH." >&2
  exit 127
fi

if ! /usr/bin/perl -e 'alarm shift; exec @ARGV' "$RUNNER_TIMEOUT_SECONDS" \
  "$CODEX_BIN" -a never exec \
  --skip-git-repo-check \
  -C "$ROOT" \
  --sandbox "$CODEX_SANDBOX" \
  --output-last-message "$RESULT" \
  "$(cat "$PROMPT")"; then
  echo "Report generation failed or timed out after $RUNNER_TIMEOUT_SECONDS seconds." >&2
  exit 1
fi

if [[ ! -s "$DRAFT" ]]; then
  echo "Generated draft is missing or empty: $DRAFT" >&2
  exit 1
fi

if [[ "$SEND_TO_FEISHU" != "1" ]]; then
  echo "Report generated: $DRAFT"
  exit 0
fi

if [[ -z "$LARK_PROFILE" || -z "$LARK_CHAT_ID" ]]; then
  echo "SEND_TO_FEISHU=1 requires LARK_PROFILE and LARK_CHAT_ID." >&2
  exit 2
fi

if ! command -v "$LARK_BIN" >/dev/null 2>&1; then
  echo "LARK_BIN not found: $LARK_BIN" >&2
  echo "Set LARK_BIN to an absolute path if it is not on PATH." >&2
  exit 127
fi

"$LARK_BIN" --profile "$LARK_PROFILE" im +messages-send \
  --chat-id "$LARK_CHAT_ID" \
  --as user \
  --markdown "$(cat "$DRAFT")"

echo "Report generated and sent: $DRAFT"
