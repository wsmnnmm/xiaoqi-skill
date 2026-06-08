#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

echo "== Xiaoqi prepublish check =="

fail=0

check_no_matches() {
  local label="$1"
  local pattern="$2"
  if grep -RInE "$pattern" . \
    --exclude-dir=.git \
    --exclude=prepublish_check.sh; then
    echo "FAIL: $label"
    fail=1
  else
    echo "PASS: $label"
  fi
}

if find . -name ".DS_Store" -print | grep -q .; then
  find . -name ".DS_Store" -print
  echo "FAIL: .DS_Store files found"
  fail=1
else
  echo "PASS: no .DS_Store"
fi

check_no_matches "no absolute macOS home paths" "/Users/[A-Za-z0-9._-]+"
check_no_matches "no token-like strings" "(^|[^A-Za-z0-9_])(sk-[A-Za-z0-9]{12,}|ghp_[A-Za-z0-9]{20,}|glpat-[A-Za-z0-9_-]{20,}|xoxb-[A-Za-z0-9-]{20,}|AKIA[0-9A-Z]{16})"
check_no_matches "no private IP examples" "(^|[^0-9])(10\\.|192\\.168\\.|172\\.(1[6-9]|2[0-9]|3[0-1])\\.)"
check_no_matches "no private project residue" "(DeepSeaStudyTeam|ClaudeTeam|product-lab|qia-chat|Feishu group|private postmortem)"

python3 "$HOME/.codex/skills/.system/skill-creator/scripts/quick_validate.py" "$ROOT/skills/xiaoqi"

if [ "$fail" -ne 0 ]; then
  echo "Prepublish check failed."
  exit 1
fi

echo "Prepublish check passed."
