#!/bin/bash
# PreToolUse hook: Makefile編集時にスキル参照を促す
# 対象: Edit, Write ツール

# 標準入力からJSONを読む
INPUT=$(cat)

# file_path を取得
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

# Makefile または *.mk ファイルかチェック
if [[ "$FILE_PATH" == *"Makefile"* ]] || [[ "$FILE_PATH" == *.mk ]]; then
    echo "【Makefile編集】makefile-structure スキル（~/.claude/skills/makefile-structure/SKILL.md）を参照してください" >&2
fi

# 常に成功（編集をブロックしない）
exit 0
