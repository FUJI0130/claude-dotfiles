#!/bin/bash
# モード切り替えスクリプト
# Usage: switch-mode.sh [mode]
#   mode: uav-dev, general (default: general)

set -e

MODE=${1:-general}
CLAUDE_DIR="$HOME/.claude"
BASE_DIR="$CLAUDE_DIR/agent-templates/base"
MODE_DIR="$CLAUDE_DIR/agent-templates/modes/$MODE"
AGENTS_DIR="$CLAUDE_DIR/agents"

echo "Switching to mode: $MODE"
echo ""

# モードが存在するか確認
if [ ! -d "$MODE_DIR" ]; then
    echo "Error: Mode '$MODE' not found"
    echo ""
    echo "Available modes:"
    ls "$CLAUDE_DIR/agent-templates/modes/"
    exit 1
fi

# agents/ をクリア（バックアップ）
if [ -d "$AGENTS_DIR" ]; then
    rm -rf "$AGENTS_DIR.bak"
    mv "$AGENTS_DIR" "$AGENTS_DIR.bak"
    echo "Backed up existing agents/ to agents.bak/"
fi
mkdir -p "$AGENTS_DIR"

# ベースエージェントを処理
for base in "$BASE_DIR"/*.md; do
    [ -f "$base" ] || continue
    name=$(basename "$base")
    addon="$MODE_DIR/${name%.md}-addon.md"

    if [ -f "$addon" ]; then
        # ベース + addon を結合
        cat "$base" > "$AGENTS_DIR/$name"
        echo "" >> "$AGENTS_DIR/$name"
        echo "---" >> "$AGENTS_DIR/$name"
        echo "" >> "$AGENTS_DIR/$name"
        echo "## Mode-specific additions ($MODE)" >> "$AGENTS_DIR/$name"
        echo "" >> "$AGENTS_DIR/$name"
        cat "$addon" >> "$AGENTS_DIR/$name"
        echo "  Combined: $name + $(basename $addon)"
    else
        # ベースのみコピー
        cp "$base" "$AGENTS_DIR/$name"
        echo "  Copied: $name (base only)"
    fi
done

# モード専用エージェント（addonでないもの）をコピー
for mode_only in "$MODE_DIR"/*.md; do
    [ -f "$mode_only" ] || continue
    name=$(basename "$mode_only")

    # -addon.md で終わるものはスキップ（既に処理済み）
    if [[ "$name" == *-addon.md ]]; then
        continue
    fi

    # baseに同名ファイルがあればスキップ（既に結合済み）
    if [ -f "$BASE_DIR/$name" ]; then
        continue
    fi

    # モード専用エージェントをコピー
    cp "$mode_only" "$AGENTS_DIR/$name"
    echo "  Copied: $name ($MODE only)"
done

# 現在のモードを記録
echo "$MODE" > "$CLAUDE_DIR/current-mode.txt"

echo ""
echo "Done! Current mode: $MODE"
echo ""
echo "Agents in $AGENTS_DIR:"
ls "$AGENTS_DIR"
