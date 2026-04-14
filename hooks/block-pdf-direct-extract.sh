#!/bin/bash
# PreToolUse hook: Bash toolでPDFを直接テキスト抽出しようとしたらブロック
# pymupdf/fitz/pdftotext等での直接抽出を禁止
# 正しい手順: python tools/pdf_page_extractor.py を使うこと

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

# pdf_page_extractor.py自体の実行は許可
if echo "$COMMAND" | grep -q "pdf_page_extractor"; then
  exit 0
fi

# それ以外でPDF関連の直接抽出をブロック
if echo "$COMMAND" | grep -qE '\.pdf' && echo "$COMMAND" | grep -qE 'fitz|pdftotext|pymupdf|get_text|extract_text'; then
  echo "BLOCK: PDFの直接テキスト抽出は禁止です。python tools/pdf_page_extractor.py を使ってください。" >&2
  exit 2
fi
exit 0
