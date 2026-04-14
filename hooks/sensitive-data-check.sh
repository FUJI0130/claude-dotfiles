#!/bin/bash
# PreToolUse hook: git add/commit時に機密データファイルをブロック
# 対象: Bash ツール（git add, git commit を含むコマンド）

# 標準入力からJSONを読む
INPUT=$(cat)

# command を取得
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

# git add または git commit を含むコマンドかチェック
if echo "$COMMAND" | grep -qE 'git\s+(add|commit)'; then
    # 機密データ拡張子のパターン（CSV, Excel, DB等）
    SENSITIVE_PATTERNS='\.csv|\.xlsx|\.xls|\.db$|\.sqlite'

    if echo "$COMMAND" | grep -qiE "$SENSITIVE_PATTERNS"; then
        echo "⛔ 機密データファイル（CSV/Excel/DB）をgitに追加しようとしています。" >&2
        echo "生データはgit管理禁止です。分析結果はmdに書き出してからコミットしてください。" >&2
        exit 2
    fi

    # git add -A や git add . のような広範囲追加もチェック
    if echo "$COMMAND" | grep -qE 'git\s+add\s+(-A|--all|\.)'; then
        echo "⚠️ git add -A / git add . は機密データを含む可能性があります。" >&2
        echo "個別ファイル指定での git add を推奨します。" >&2
        echo ".gitignore に *.csv が含まれていることを確認してください。" >&2
        # 警告のみ（ブロックしない）。.gitignoreがあればCSVは除外される
    fi
fi

exit 0
