#!/bin/bash
# PreToolUse hook: 破壊的コマンドをブロック
# Bash auto-allow時のガードレール

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

# 破壊的gitコマンド
if echo "$COMMAND" | grep -qE 'git\s+push\s+.*--force|git\s+push\s+-f\b'; then
  echo "BLOCK: git push --force は禁止です。通常のgit pushを使ってください。" >&2
  exit 2
fi

if echo "$COMMAND" | grep -qE 'git\s+reset\s+--hard'; then
  echo "BLOCK: git reset --hard は禁止です。変更が失われます。" >&2
  exit 2
fi

if echo "$COMMAND" | grep -qE 'git\s+clean\s+-[a-zA-Z]*f'; then
  echo "BLOCK: git clean -f は禁止です。未追跡ファイルが削除されます。" >&2
  exit 2
fi

# 危険なファイル削除（ルート・ホーム直下・ワークスペース直下）
if echo "$COMMAND" | grep -qE 'rm\s+-[a-zA-Z]*r[a-zA-Z]*f?\s+(/|~|\$HOME|/home/fuji0130)\s*$'; then
  echo "BLOCK: ルート・ホーム直下のrm -rfは禁止です。" >&2
  exit 2
fi

exit 0
