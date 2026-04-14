#!/bin/bash
# PostToolUse hook: package.jsonにaxiosが追加されたらブロック
# 対象: Edit, Write で package.json を変更した場合

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

if echo "$FILE_PATH" | grep -q "package.json"; then
  if [ -f "$FILE_PATH" ] && grep -q '"axios"' "$FILE_PATH"; then
    echo "BLOCK: axiosは禁止パッケージです（サプライチェーン攻撃 2026-03-31）。HTTPクライアントはfetchを使用してください。" >&2
    exit 2
  fi
fi
exit 0
