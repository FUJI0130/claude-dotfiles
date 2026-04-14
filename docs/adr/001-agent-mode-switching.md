# ADR-001: エージェントのモード切り替え機能

**日付**: 2026-01-28
**状態**: 実装済み
**決定者**: 藤田
**関連Session**: Session 151, 152

## 背景

### 問題
1. 個人グローバル（`~/.claude/`）とプロジェクト（`.claude/`）に同名エージェントが存在
2. Claude Code公式仕様では「個人 > プロジェクト」の優先順位
3. プロジェクト固有のUAV知識を持つエージェントが使われない
4. プロジェクト側はチーム共有のため、個人で自由に編集できない

### 要求（What）
「個人グローバルのエージェントを、プロジェクトに応じて動的に構成できるようにする」

## 検討案

### 案A: ベース + addon結合方式（採用）

汎用ベースとモード固有addonを結合して `agents/` に配置。

- **メリット**:
  - 汎用部分を共有できる
  - 差分のみ管理
  - 拡張しやすい
- **デメリット**:
  - 結合ロジックが必要（シェルスクリプト）
- **実装コスト**: 低（シェルスクリプト1つ）

### 案B: モードごとに完全なagents/

モードごとに完全なエージェントセットを持つ。

- **メリット**:
  - シンプル、結合不要
- **デメリット**:
  - 重複が多い
  - 保守性が低下
- **実装コスト**: 低

### 案C: シンボリックリンク切り替え

モードごとにシンボリックリンクを切り替える。

- **メリット**:
  - 高速
- **デメリット**:
  - addon結合ができない
- **実装コスト**: 低

## 決定

**選択**: 案A（ベース + addon結合方式）

**理由**:
- 汎用部分の重複を避けられる
- 新しいモードを追加しやすい（addonファイルを作るだけ）
- 実装がシンプル（bashスクリプト）

**リスクと緩和策**:
- リスク: 既存agents/の消失
- 緩和策: switch-mode.sh でバックアップ作成（agents.bak）

## 結果（実装後追記）

**実装日**: 2026-01-28

**実際の結果**:
- `switch-mode.sh general` → baseのみ（5ファイル）
- `switch-mode.sh uav-dev` → base + addon結合（5ファイル） + UAV専用（3ファイル）

**ファイル構成**:
```
~/.claude/
├── agents/                    # 実際に使われる（自動生成）
├── agent-templates/
│   ├── base/                  # 汎用ベース（5ファイル）
│   └── modes/
│       ├── general/           # 汎用モード（空）
│       └── uav-dev/           # UAV開発モード（8ファイル）
├── scripts/
│   └── switch-mode.sh         # モード切り替えスクリプト
└── current-mode.txt           # 現在のモード
```

**使い方**:
```bash
# UAV開発モードに切り替え
~/.claude/scripts/switch-mode.sh uav-dev

# 汎用モードに戻す
~/.claude/scripts/switch-mode.sh general

# 現在のモード確認
cat ~/.claude/current-mode.txt
```

## 参考資料

- [Session 151: mode-switching-design.md](../../workspace/uav-dev-env/uav-sim-ws/docs/tmp/session-151/mode-switching-design.md)
- [cctx](https://github.com/nwiizo/cctx) - settings.json切り替えツール（参考）
