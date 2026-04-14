---
name: skill-authoring-guide
description: "Agent Skills公式仕様に基づくスキル作成ガイド。スキル作成・編集時に参照し、公式仕様に準拠した構成を維持する。Use when creating new skills, editing existing skills, or reviewing skill structure."
user-invocable: false
---

# Agent Skills 作成ガイド

公式仕様に基づくスキル作成リファレンス。

## ディレクトリ構成

```
skill-name/
├── SKILL.md        # 必須（500行以下）
├── scripts/        # 実行可能コード（Python, Bash, JS）
├── references/     # 追加ドキュメント（オンデマンド読み込み）
└── assets/         # 静的リソース（テンプレート、画像、データ）
```

## SKILL.md フロントマター

### 必須フィールド
- `name`: 1-64文字、小文字英数字とハイフンのみ、ディレクトリ名と一致
- `description`: 1-1024文字、機能と使用タイミングを説明

### オプションフィールド
```yaml
---
name: my-skill
description: What this skill does. Use when [trigger condition].
argument-hint: [args]              # オートコンプリートヒント
disable-model-invocation: true     # Claude自動呼び出し禁止
user-invocable: false              # ユーザーメニュー非表示
allowed-tools: Read, Grep          # 許可ツール制限
model: claude-3-5-sonnet           # モデル指定
context: fork                      # サブエージェント実行
agent: Explore                     # エージェント型
---
```

## Description のベストプラクティス

**効果的な書き方**:
1. アクション動詞で始める（Explains, Generates, Validates）
2. 「Use when...」でトリガー条件を明記
3. ユーザーが実際に言う表現を含める
4. 英語と日本語を併記（マッチング精度向上）

```yaml
# 良い例（単一行で書く。複数行YAMLインジケータ | や >- は使わない）
description: "Guides development workflow from requirements to implementation. Use when starting new projects, adding major features, or when scope is unclear. 要件定義→基本設計→詳細設計→実装の4フェーズ開発。新規プロジェクト開始、大規模機能追加時に使用。"
```

## 呼び出し制御

| 設定 | ユーザー | Claude | 用途 |
|-----|:---:|:---:|-----|
| デフォルト | ✅ | ✅ | 通常のスキル |
| `disable-model-invocation: true` | ✅ | ❌ | deploy, commit等（副作用あり） |
| `user-invocable: false` | ❌ | ✅ | 背景知識、自動参照用 |

## 各ディレクトリの用途

### scripts/
- 実行可能なヘルパースクリプト
- 依存関係を明記、エラーハンドリング必須
- Claudeが実行時に呼び出す（読み込みではない）

### references/
- オンデマンド読み込みドキュメント
- 例: REFERENCE.md, API.md, FORMS.md
- SKILL.mdからリンクして参照

### assets/
- テンプレートファイル
- 画像、ダイアグラム
- ルックアップテーブル、スキーマ

## プログレッシブディスクロージャー

コンテキスト効率化の3段階:
1. **メタデータ** (~100トークン): name, description - 常時読み込み
2. **指示** (<5000トークン推奨): SKILL.md本文 - 起動時読み込み
3. **リソース** (必要時): references/, assets/ - オンデマンド

## サポートファイル参照方法

```markdown
## 追加リソース

- API詳細: [references/api.md](references/api.md)
- 使用例: [references/examples.md](references/examples.md)
- テンプレート: [assets/template.md](assets/template.md)
```

## 変数置換

| 変数 | 説明 |
|-----|------|
| `$ARGUMENTS` | 呼び出し時の引数 |
| `${CLAUDE_SESSION_ID}` | セッションID |

## 動的コンテキスト注入

```markdown
## Context
- Current branch: !`git branch --show-current`
- Recent commits: !`git log --oneline -5`
```

`!`command`` は前処理として実行され、結果が埋め込まれる。

## チェックリスト

新規スキル作成時:
- [ ] SKILL.md 500行以下
- [ ] name はディレクトリ名と一致
- [ ] description に「Use when...」を含む
- [ ] 詳細資料は references/ に分離
- [ ] テンプレートは assets/ に配置

---

**公式ドキュメント**:
- https://agentskills.io/specification
- https://code.claude.com/docs/en/skills
- https://github.com/anthropics/skills
