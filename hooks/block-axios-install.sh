#!/bin/bash
# PreToolUse hook: npm/yarn/pnpmでaxiosをインストールしようとしたらブロック
# 対象: Bash tool

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

if echo "$COMMAND" | grep -qE "npm.*(install|add|i)[[:space:]]+.*axios|yarn add.*axios|pnpm add.*axios"; then
  echo "BLOCK: axiosは禁止パッケージです（サプライチェーン攻撃 2026-03-31）。HTTPクライアントはfetchを使用してください。" >&2
  exit 2
fi
exit 0
