#!/bin/sh
# Rejects AI attribution lines. Usage: guard-commit-msg.sh <message-file>
pattern='^co-authored-by:.*(claude|anthropic|codex|openai|copilot|chatgpt|gemini|cursor|opencode)|generated with.*(claude|codex|copilot)'
if grep -qiE "$pattern" "$1"; then
  echo "Bỏ dòng ghi nhận AI khỏi commit message." >&2
  exit 1
fi
exit 0
