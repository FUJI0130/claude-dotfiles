#!/bin/bash
# セッション開始時の自動実行スクリプト
# 作成: Session 154
# 更新: Session 356 — 日時注入を追加（セッション≠日付問題の恒久対策）

CURRENT_DATE=$(date '+%Y-%m-%d')
CURRENT_DOW=$(date '+%A')
CURRENT_TIME=$(date '+%H:%M')

cat << EOF
[SessionStart Hook]
セッション開始を検知しました。

【システム時刻】${CURRENT_DATE} (${CURRENT_DOW}) ${CURRENT_TIME}
⚠️ セッション資料の「今日」「明日」は書かれた時点の日付。上記システム時刻と照合してから使うこと。

以下を実施してください:
1. energy-management スキルで体調チェック
2. session-management スキルで前回コンテキスト確認

参照: ~/.claude/CLAUDE.md
EOF
