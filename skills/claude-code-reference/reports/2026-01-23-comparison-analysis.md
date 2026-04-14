# 現在の .claude 構成 vs ハッカソン優勝者設定 比較分析

**分析日**: 2026年1月23日
**目的**: 現在の設定と優勝者設定を比較し、改善点を特定する

---

## 現在の構成

```
~/.claude/
├── CLAUDE.md                    # グローバル設定（29行）
├── settings.json                # モデル設定のみ
├── skills/                      # 15個のスキル（全てここに集約）
│   ├── requirements-definition/
│   ├── tdd-practice/
│   ├── team-communication/
│   ├── claude-code-reference/
│   ├── diagram-design/
│   ├── design-review/
│   ├── adr-management/
│   ├── skill-authoring-guide/
│   ├── dev-workflow/
│   ├── panda3d-source-verification/
│   ├── session-management/
│   ├── kougo-response/
│   ├── claude-code-setup/
│   └── token-monitoring/
├── session-env/                 # セッション環境
├── file-history/                # ファイル履歴
├── todos/                       # Todo管理
└── plans/                       # プラン
```

### 現在の CLAUDE.md 内容

```markdown
# 個人グローバル設定

## 基本方針
- 推測禁止：データ未確認での断定的表現を避ける
- 段階的検証：1つずつ仮説を検証する
- 設計レビュー：新規ノード/クラス作成時は `design-review` Skill参照

## 禁止ワード
❌ 「完璧です」「これで解決です」「間違いありません」
✅ 「ログを確認させてください」「3つの可能性があります」

## コーディングスタイル
- 日本語コメント推奨
- 1ファイル350行以下
- 既存パターンを踏襲

## ADR管理
設計判断は `docs/adr/` に記録すること。
```

### 現在の settings.json 内容

```json
{
  "model": "claude-sonnet-4-5-20250929"
}
```

---

## 優勝者の構成

```
~/.claude/
├── CLAUDE.md                    # ユーザーグローバル設定（技術スタック、エージェント一覧等）
├── settings.json                # モデル + language + その他設定
├── agents/                      # 専門エージェント（スキルと別管理）
│   ├── planner.md
│   ├── architect.md
│   ├── tdd-guide.md
│   ├── code-reviewer.md
│   └── security-reviewer.md
├── commands/                    # スラッシュコマンド
│   ├── tdd.md
│   ├── plan.md
│   ├── code-review.md
│   └── build-fix.md
├── contexts/                    # 作業モード切替
│   ├── dev.md
│   ├── research.md
│   └── review.md
├── rules/                       # 常時適用ルール
│   ├── security.md
│   ├── coding-style.md
│   └── testing.md
├── skills/                      # ワークフロー定義・ドメイン知識
│   ├── backend-patterns.md
│   ├── coding-standards.md
│   └── tdd-workflow/
├── hooks/                       # ツール実行時の自動化
│   └── hooks.json
└── plugins/                     # 拡張機能
```

---

## 比較表

### ディレクトリ構成

| 項目 | 現在 | 優勝者 | 評価 |
|------|------|--------|------|
| agents/ | ❌ なし | ✅ あり | **要検討** |
| commands/ | ❌ なし | ✅ あり | **要検討** |
| contexts/ | ❌ なし | ✅ あり | 任意 |
| rules/ | ❌ なし | ✅ あり | **要検討** |
| skills/ | ✅ あり（15個） | ✅ あり | ✅ OK |
| hooks/ | ❌ なし | ✅ あり | 任意 |
| plugins/ | ❌ なし | ✅ あり | 任意 |

### CLAUDE.md の内容

| 項目 | 現在 | 優勝者 | 評価 |
|------|------|--------|------|
| 基本方針 | ✅ あり | ✅ あり | ✅ OK |
| 禁止ワード | ✅ あり | - | ✅ OK（独自の良い点） |
| コーディングスタイル | ✅ あり（簡潔） | ✅ あり（詳細） | 要拡充 |
| Bashコマンド一覧 | ❌ なし | ✅ あり | **要追加** |
| 技術スタック | ❌ なし | ✅ あり | プロジェクト依存 |
| エージェント一覧 | ❌ なし | ✅ あり | agents/作成後 |
| テスト手順 | ❌ なし | ✅ あり | プロジェクト依存 |
| リポジトリルール | ❌ なし | ✅ あり | 任意 |
| スキル索引 | ❌ なし | - | **要追加** |

### settings.json

| 項目 | 現在 | 優勝者 | 評価 |
|------|------|--------|------|
| model | ✅ あり | ✅ あり | ✅ OK |
| language | ❌ なし | ✅ あり | **要追加** |

---

## 詳細分析

### 1. 良かった点（現在の設定で正しかったこと）

#### ✅ スキルの充実
現在15個のスキルがあり、優勝者より多い。特に：
- **dev-workflow**: 4フェーズ開発（探索→計画→実装→コミット）に近い
- **tdd-practice**: TDDワークフローを明確に定義
- **session-management**: セッション引き継ぎ（優勝者にない独自機能）
- **design-review**: 設計レビューフロー

#### ✅ CLAUDE.md の禁止ワード
「完璧です」「間違いありません」を禁止するのは**優勝者にはない良い点**。
推測禁止の方針も正しい。

#### ✅ 段階的検証の方針
「1つずつ仮説を検証する」は公式ベストプラクティスと一致。

### 2. 改善が必要な点

#### ⚠️ agents/ がない

**問題**: スキルとエージェントが混在している可能性

**優勝者の考え方**:
- **エージェント**: タスク専門の「専門家」。ツール制限・モデル選択可能
- **スキル**: ワークフロー定義・ドメイン知識

**例**:
```yaml
# agents/code-reviewer.md
---
name: code-reviewer
description: コード品質・セキュリティを審査
tools: Read, Grep, Glob  # ツール制限
model: opus              # 重要タスクはOpus
---
```

**現在の問題点**:
- design-review はエージェントとして分離すべきかも
- tdd-practice の一部はエージェント化すべきかも

#### ⚠️ commands/ がない

**問題**: スラッシュコマンドがない

**優勝者の使い方**:
```markdown
# commands/tdd.md
/tdd を実行すると RED→GREEN→REFACTOR サイクルを開始
```

**現在の状況**:
- tdd-practice スキルはあるが、`/tdd` で呼び出せない
- 毎回「TDDで」と指示する必要がある

#### ⚠️ rules/ がない

**問題**: 常時適用ルールがスキルと混在

**優勝者の考え方**:
- **ルール**: 常に適用（例：セキュリティ、コーディングスタイル）
- **スキル**: 必要時のみ呼び出し

**現在の問題点**:
- CLAUDE.md の「禁止ワード」「コーディングスタイル」は rules/ に分離すべき
- セキュリティルールがない

#### ⚠️ settings.json に language がない

**問題**: 応答言語が明示的に設定されていない

**推奨**:
```json
{
  "model": "claude-sonnet-4-5-20250929",
  "language": "japanese"
}
```

#### ⚠️ CLAUDE.md にBashコマンド一覧がない

**公式ベストプラクティス**:
> 「Common bash commands」を記載すべき

**追加すべき例**:
```markdown
## Bash commands
- npm run build: プロジェクトビルド
- npm run test: テスト実行
- git status: 変更確認
```

#### ⚠️ CLAUDE.md にスキル索引がない

**問題**: どんなスキルがあるか一覧がない

**追加すべき**:
```markdown
## 利用可能なスキル一覧

| スキル | 用途 | 呼び出し条件 |
|--------|------|--------------|
| dev-workflow | 4フェーズ開発 | 新規プロジェクト、大規模機能 |
| tdd-practice | TDD | テスト作成時 |
| session-management | セッション引き継ぎ | セッション開始/終了時 |
```

---

## 分類の考え方（理解のため）

### スキル vs エージェント vs ルール vs コマンド

| 分類 | 特徴 | 例 |
|------|------|-----|
| **スキル** | ワークフロー定義、ドメイン知識 | backend-patterns, coding-standards |
| **エージェント** | ツール制限・モデル選択可能な専門家 | code-reviewer, security-reviewer |
| **ルール** | 常時適用の強制ガイドライン | security, coding-style |
| **コマンド** | `/xxx` で呼び出すショートカット | /tdd, /plan |

### 呼び出し制御パターンの解説

```yaml
# デフォルト（何も指定しない）
# → ユーザーも Claude も呼び出し可能

# disable-model-invocation: true
# → ユーザーのみ呼び出し可能（Claude は自動で呼ばない）
# → deploy, commit など副作用があるものに使う

# user-invocable: false
# → Claude のみ呼び出し可能（ユーザーメニューに出ない）
# → 背景知識、自動参照用
```

**現在の skill-authoring-guide**:
```yaml
user-invocable: false  # ← これは正しい使い方
```
これは「Claude が自動で参照するが、ユーザーが `/skill-authoring-guide` で呼び出す必要がない」という意味。

---

## 質問への回答

### Q: 「無慈悲にプルーン」とは？

**意味**: CLAUDE.md が長すぎると重要なルールが見落とされる。自明なことは削除すべき。

**判断基準**: 「これを削除したらClaudeが間違える？」
- Yes → 残す
- No → 削除

### Q: 「キッチンシンクセッション」とは？

**意味**: 1つのセッションに複数の無関係なタスクを詰め込むこと。

**症状**: タスクAで始まり、別のタスクBの質問をして、またAに戻る

**対策**: `/clear` でタスク間をリセット

### Q: 思考予算の段階

```
think < think hard < think harder < ultrathink
```

**使い方**: 計画を策定させるときに指示に含める

**例**:
- 簡単な計画: 「think して計画を立てて」
- 複雑な設計: 「think harder でアーキテクチャを検討して」
- 超重要判断: 「ultrathink で全選択肢を検討して」

### Q: 「正解はない」について

**優勝者のコメント**（公式ベストプラクティスより）:
> "nothing in this list is set in stone nor universally applicable"
> （このリストの内容は固定でも普遍的でもない）

> "最適なものは状況に応じて変わる"

> "素晴らしい出力の時、何をしたか注視。苦戦の時、理由を考察。時間とともに直感が磨かれる"

**つまり**: 試行錯誤しながら自分に合った設定を見つけていくしかない

---

## 推奨アクション（優先順位順）

### 即座に実施すべき（低コスト・高効果）

1. **settings.json に language 追加**
   ```json
   {
     "model": "claude-sonnet-4-5-20250929",
     "language": "japanese"
   }
   ```

2. **CLAUDE.md にスキル索引追加**
   - どんなスキルがあるか一覧を記載

3. **CLAUDE.md にBashコマンド追加**（プロジェクト依存があれば）

### 検討すべき（中コスト・中効果）

4. **commands/ ディレクトリ作成**
   - `/tdd`, `/plan` などのショートカット

5. **rules/ ディレクトリ作成**
   - セキュリティルール
   - コーディングスタイル（CLAUDE.mdから移動）

### 将来検討（高コスト・要検討）

6. **agents/ ディレクトリ作成**
   - design-review をエージェント化
   - code-reviewer エージェント追加

7. **hooks/ 導入**
   - 自動フォーマット
   - console.log 警告

---

## 現在の設定の評価サマリー

| 観点 | 評価 | コメント |
|------|------|----------|
| **スキルの充実度** | ⭐⭐⭐⭐⭐ | 優勝者より多い |
| **ワークフロー** | ⭐⭐⭐⭐ | dev-workflow, tdd-practice が良い |
| **セッション管理** | ⭐⭐⭐⭐⭐ | 独自の強み |
| **CLAUDE.md** | ⭐⭐⭐ | 基本はあるが、索引・コマンドが不足 |
| **構成の分離** | ⭐⭐ | agents/commands/rules が未分離 |
| **settings.json** | ⭐⭐ | language 未設定 |

**総評**: 基本的な方向性は正しい。スキルは充実している。構成の分離と CLAUDE.md の拡充が改善ポイント。
