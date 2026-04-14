#!/bin/bash
# PreToolUse hook: Read toolでPDFファイルを読もうとしたらブロック
# 正しい手順: python tools/pdf_page_extractor.py を使うこと

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

if echo "$FILE_PATH" | grep -qiE '\.pdf$'; then
  echo "BLOCK: PDFをRead toolで直接読むのは禁止です。python tools/pdf_page_extractor.py を使ってください。" >&2
  exit 2
fi
exit 0
