---
name: adr-management
description: "Architecture Decision Record (ADR) creation and management framework. Use when creating new nodes/classes, making architecture changes, or selecting technologies. ADR（Architecture Decision Record）の作成・管理手法。新規ノード/クラス作成、アーキテクチャ変更、技術選定時に使用。"
---

# ADR（Architecture Decision Record）管理

## 強制ルール

**IMPORTANT**: ADRに関わる判断時は、必ずユーザーに確認を取ること。
詳細: `~/.claude/rules/10-adr-enforcement.md`

## 概要

設計判断を記録・管理するフレームワーク。「なぜその設計にしたか」を文書化し、将来の開発者が判断の背景を理解できるようにする。

**重要原則**:
1. 設計判断は必ず記録する
2. 代替案とトレードオフを明記
3. 実装後の結果を追記
4. 軽量で継続可能な形式

---

## このSkillを使うタイミング

### ADR作成が必須の場合

**1. 新規作成時**:
- ROS2ノード作成
- ShowBase継承クラス作成
- DB接続クラス作成
- 新規モジュール作成

**2. 大規模変更時**:
- ノード構成変更
- データフロー変更
- モジュール分割・統合
- アーキテクチャ変更

**3. 技術選定時**:
- ライブラリ選定
- フレームワーク選定
- ツール選定
- DB選定

**4. トレードオフ発生時**:
- パフォーマンス vs 保守性
- シンプルさ vs 拡張性
- 開発速度 vs 品質

### ADR不要の場合

- バグ修正（設計変更なし）
- 小さなリファクタリング
- コメント追加
- 変数名変更

---

## ADR作成の流れ

### Step 1: 問題の明確化

**質問**:
- 何の問題を解決するのか？
- なぜ今決定が必要なのか？
- 影響範囲はどこか？

### Step 2: 代替案の検討

**最低2つ以上の案を検討**

**各案で記録すべき内容**:
- 実装方法
- メリット
- デメリット
- 実装コスト（時間・リスク）

### Step 3: 決定と理由

**記録すべき内容**:
- 選択した案
- なぜその案を選んだか
- トレードオフの判断
- リスクと緩和策

### Step 4: 実装後の追記

**記録すべき内容**:
- 実装日
- 実際の結果（予想と比較）
- メトリクス（パフォーマンス、メモリ等）
- 分かったこと・改善点

---

## ADR配置とファイル構成

### ディレクトリ構造

```
<プロジェクトルート>/docs/adr/
├── README.md          # ADR一覧（インデックス）
├── 001-title.md
├── 002-title.md
└── 003-title.md
```

### 命名規則

**フォーマット**: `<連番3桁>-<kebab-case-title>.md`

**例**:
- `001-showbase-integration.md`
- `002-lidar-sensor-selection.md`

**ルール**:
- 連番は3桁（001, 002, ...）
- タイトルは小文字・ハイフン区切り
- 英語推奨（日本語でもOK）

---

## ADR状態管理

| 状態 | 説明 |
|-----|------|
| 提案中（Proposed） | 検討中、レビュー・議論段階 |
| 承認済み（Accepted） | チーム合意完了、実装可能 |
| 実装済み（Implemented） | 実装完了、結果追記済み |
| 廃止（Superseded） | 別のADRで置き換え |

---

## ADRは不変（Immutable）

**IMPORTANT - 2026-03-16 から適用（Living Documentation準拠）**

一度書いたADRは変更しない。判断が変わった場合は**新しいADRを作成**し、元のADRを「Superseded（置き換え）」にする。

**理由**: ADRは「その時点での判断の記録」。後から書き換えると、なぜ判断が変わったかの経緯が失われる。

詳細ルール: `~/.claude/rules/10-adr-enforcement.md`

### 判断変更時の手順

1. セッション内で変更の必要性を議論・決定
2. **新しいADR**を作成（ADR-NNN-新タイトル.md）
3. 新ADRの「Context」に「ADR-XXXを置き換える」と明記
4. 元のADRのStatusを「Superseded by ADR-NNN」に変更（これだけは許容）
5. CLAUDE.mdのADR一覧を更新

### 新ADRの書式例

```markdown
# ADR-015: PostgreSQLからSQLiteに変更

## Status
Accepted（2026-03-16）

## Context
ADR-010 でPostgreSQLを採用したが、プロトタイプ段階ではオーバースペック。
開発速度を優先し、SQLiteに変更する。

## Decision
SQLiteを使用する。

## Consequences
- 良い点: セットアップ不要、開発速度向上
- 悪い点: 将来の移行が必要になる可能性
```

### 禁止

- **ADRの内容を直接書き換えること**（Statusの「Superseded」変更のみ許容）
- セッション内で決定を変更し、新ADRを作成しないまま終了

---

## ADRテンプレート

```markdown
# ADR-XXX: <タイトル>

**日付**: YYYY-MM-DD
**状態**: [提案中/承認済み/実装済み/廃止]
**決定者**: <名前>
**関連Thread**: Thread XX

## 背景

<なぜ必要か、問題は何か>

## 検討案

### 案A: <案名>（推奨/代替/却下）

<説明>

- **メリット**:
  - <メリット1>
- **デメリット**:
  - <デメリット1>
- **実装コスト**: <時間・リスク>

### 案B: <案名>

（同様に記載）

## 決定

**選択**: 案A

**理由**: <トレードオフの判断>

**リスクと緩和策**:
- リスク: <リスク内容>
- 緩和策: <対策>

## 結果（実装後追記）

**実装日**: YYYY-MM-DD

**実際の結果**: <わかったこと>

**メトリクス**:
- パフォーマンス: <数値>
- メモリ: <数値>

## 参考資料

- <ドキュメント、外部リンク>
```

---

## ADRレビューのポイント

### レビュー時のチェックリスト

- [ ] 背景が明確か？
- [ ] 代替案が2つ以上あるか？
- [ ] 各案のメリット・デメリットが明記されているか？
- [ ] 実装コストが見積もられているか？
- [ ] 決定理由が論理的か？
- [ ] トレードオフが明確か？
- [ ] リスクと緩和策が記載されているか？

### よくある問題

| 問題 | 対処 |
|-----|------|
| 代替案がない | 最低2つ以上の案を検討 |
| トレードオフ不明確 | デメリットも正直に記載 |
| 実装後の追記忘れ | 実装完了時にリマインダー設定 |

---

## 詳細資料

実践例:
- [references/examples.md](references/examples.md) - ShowBase統合、LiDARセンサー選定

ADRテンプレート:
- [references/template.md](references/template.md) - コピー用テンプレート

---

## 関連Skills

- **dev-workflow**: 設計フェーズでADR作成
- **team-communication**: ADRを使った合意形成

---

**参考**: Michael Nygard "Documenting Architecture Decisions" (2011)
**ツール**: ADR Tools (https://github.com/npryce/adr-tools)
