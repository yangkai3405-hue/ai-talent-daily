#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

required=(
  README.md
  LICENSE
  CONTRIBUTING.md
  SECURITY.md
  .gitignore
  prompts/daily-talent-report.md
  templates/report-template.md
  templates/dedup-index.md
  examples/example-report-cn.md
  examples/example-index.md
  docs/usage-guide.md
  docs/source-strategy.md
  docs/feishu-automation.md
  docs/lessons-learned.md
  docs/privacy.md
  scripts/run-daily.sh
  scripts/launchd-example.plist
)

for file in "${required[@]}"; do
  if [[ ! -s "$file" ]]; then
    echo "Missing or empty file: $file" >&2
    exit 1
  fi
done

bash -n scripts/run-daily.sh

if [[ "$(uname)" == "Darwin" ]]; then
  plutil -lint scripts/launchd-example.plist >/dev/null
fi

python3 - <<'PY'
from pathlib import Path
import re

root = Path('.')
required_text = {
    'README.md': ['AI Talent Daily', 'usage-guide.md', 'MIT'],
    'docs/usage-guide.md': ['Generate a report locally', 'Send to Feishu', 'Schedule on macOS', 'Troubleshooting'],
    'prompts/daily-talent-report.md': ['Domestic China-focused content: 70%-80%', 'Fixed RSS feeds', 'Deduplication'],
    'templates/report-template.md': ['国内大厂与创业领军人才流动', 'AI 招聘与人才市场', '海外高影响动态', 'AI for BP 技能提升'],
    'docs/lessons-learned.md': ['Google News RSS', 'launchd has a minimal PATH'],
    'docs/privacy.md': ['Not allowed', 'Pending confirmation'],
}

for path, needles in required_text.items():
    text = (root / path).read_text(encoding='utf-8')
    for needle in needles:
        if needle not in text:
            raise AssertionError(f'{path}: missing {needle}')

forbidden_patterns = {
    'Feishu app/profile ID': re.compile(r'cli_[a-z0-9]{16,}'),
    'Feishu chat ID': re.compile(r'oc_[a-z0-9]{16,}'),
    'Feishu user/bot ID': re.compile(r'ou_[A-Za-z0-9]{16,}'),
    'macOS user path': re.compile(r'/Users/[A-Za-z0-9_.-]+/'),
    'private team name': re.compile(r'大企服 ?HR ?团队'),
    'token-like assignment': re.compile(r'(?i)(token|secret|password)\s*=\s*["\'][^"\']+["\']'),
}

for path in root.rglob('*'):
    if not path.is_file() or path.suffix not in {'.md', '.sh', '.plist', ''}:
        continue
    text = path.read_text(encoding='utf-8', errors='ignore')
    for label, pattern in forbidden_patterns.items():
        match = pattern.search(text)
        if match:
            raise AssertionError(f'{path}: possible private identifier ({label}): {match.group(0)}')

print('PASS: required files, sections, script syntax, and privacy checks')
PY

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git diff --check
fi
