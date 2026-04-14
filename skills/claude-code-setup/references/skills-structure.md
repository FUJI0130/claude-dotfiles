# Claude Code Skills 構造 調査レポート

**調査日**: 2026-01-09  
**調査者**: Claude (Thread 77)  
**公式ドキュメント**: https://code.claude.com/docs/en/skills

---

## 1. Skillsの基本構造

### 1.1 必須要素と任意要素

```
skill-name/
├── SKILL.md              # 必須：メインファイル
├── scripts/              # 任意：実行可能スクリプト
│   └── process.py
├── references/           # 任意：参照ドキュメント
│   └── api-docs.md
└── assets/               # 任意：テンプレート、アイコン等
    └── template.html
```

### 1.2 SKILL.md の構造

```markdown
---
name: skill-name
description: このSkillの説明。Claudeはこの説明を見て使用するかどうか判断する
---

# Skill Name

## Instructions
具体的な指示を記述

## Examples
使用例を記述

## Guidelines
ガイドラインを記述
```

---

## 2. YAML Frontmatter（必須）

### 2.1 必須フィールド

| フィールド | 最大長 | 説明 |
|-----------|--------|------|
| `name` | 64文字 | Skillの名前 |
| `description` | 200文字 | **重要**: Claudeはこれを見て使用判断する |

### 2.2 任意フィールド

| フィールド | 説明 |
|-----------|------|
| `dependencies` | 必要なパッケージ（pip, npm等） |
| `allowed-tools` | Skill使用時に許可するツール |

**例**:
```yaml
---
name: pdf-processor
description: PDFからテキスト抽出・分析。PDFの処理や読み込みを依頼された時に使用
dependencies:
  - pypdf
  - pdfplumber
---
```

---

## 3. Progressive Disclosure（段階的開示）

### 3.1 概念

Skillsはコンテキストウィンドウを共有するため、**必要な時に必要な情報だけ**をロードする設計が推奨される。

```
ロード順序:
1. Frontmatter (name, description) → 常にロード（Skill選択の判断用）
2. SKILL.md本文 → Skill起動時にロード
3. references/*.md → SKILL.mdから参照された時のみロード
4. scripts/*.py → 実行時のみ（コンテキストに読み込まない場合もある）
```

### 3.2 SKILL.md内からの参照方法

```markdown
# PDF Processor Skill

## Instructions
PDFのテキスト抽出には `scripts/extract_text.py` を実行してください。

詳細なAPIドキュメントは `references/api-docs.md` を参照してください。
```

---

## 4. 他のMarkdownファイルの扱い

### 4.1 references/ ディレクトリ

**用途**: SKILL.mdから参照される補足ドキュメント

```
skill-name/
├── SKILL.md
└── references/
    ├── api-docs.md        # API仕様
    ├── examples.md        # 詳細な使用例
    └── troubleshooting.md # トラブルシューティング
```

**特徴**:
- 各ファイルに個別のYAML frontmatterは**不要**
- SKILL.mdから明示的に参照された時のみロード
- コンテキスト節約のため、詳細情報はここに分離

### 4.2 ベストプラクティス

| 推奨 | 非推奨 |
|------|--------|
| SKILL.mdは500行以下 | 1ファイルに全て詰め込む |
| 参照は1階層まで | 深いネスト（A→B→C） |
| 必要な時だけ参照 | 全ファイルを常にロード |

---

## 5. Skillsの配置場所と優先度

### 5.1 配置場所

| 優先度 | 配置場所 | 用途 |
|--------|----------|------|
| 最高 | Managed | 組織管理（Enterprise） |
| 高 | `~/.claude/skills/` | 個人グローバル |
| 中 | `<project>/.claude/skills/` | プロジェクト固有 |
| 低 | Plugin提供 | 外部プラグイン |

### 5.2 同名Skillの競合

同じ名前のSkillがある場合、**上位が優先**される。

---

## 6. Skillsの自動発動

### 6.1 発動の仕組み

1. Claude Codeは起動時に全Skillsの**name + description**をロード
2. ユーザーのリクエストがdescriptionにマッチすると発動
3. 発動時にSKILL.md本文がコンテキストに追加

### 6.2 descriptionの書き方（重要）

```yaml
# 良い例
description: PDFからテキスト抽出・分析。PDF処理、PDF読み込み、PDF解析を依頼された時に使用

# 悪い例
description: PDFを処理する
```

**ポイント**: ユーザーが使いそうなキーワードを含める

---

## 7. Scripts の扱い

### 7.1 用途

- 決定論的な処理（毎回同じ結果が必要な場合）
- 繰り返し実行される処理
- 複雑なバリデーションロジック

### 7.2 実行方法

```markdown
# SKILL.md内で指示
このスクリプトを実行してください: `python3 scripts/process.py <input>`
```

**特徴**: スクリプトは**実行のみ**で、コンテキストに読み込まない選択も可能

---

## 8. フジタさんのSkills構成例

### 8.1 現在の構成

```
~/.claude/skills/
├── claude-code-reference/
│   └── SKILL.md
└── design-review/
    └── SKILL.md
```

### 8.2 拡張案

```
~/.claude/skills/
├── claude-code-reference/
│   ├── SKILL.md
│   └── references/
│       └── hooks-guide.md       # Hooks詳細
├── design-review/
│   ├── SKILL.md
│   └── references/
│       └── adr-template.md      # ADRテンプレート
└── usage-tracker/               # 新規：使用量追跡
    ├── SKILL.md
    └── scripts/
        └── log-usage.sh
```

---

## 9. 参考URL

| 内容 | URL |
|------|-----|
| 公式Skillsドキュメント | https://code.claude.com/docs/en/skills |
| Skill作成ガイド | https://support.claude.com/en/articles/12512198-how-to-create-custom-skills |
| 公式Skillsリポジトリ | https://github.com/anthropics/skills |
| skill-creator SKILL.md | https://github.com/anthropics/skills/blob/main/skills/skill-creator/SKILL.md |

---

## 変更履歴

| 日付 | 内容 |
|------|------|
| 2026-01-09 | 初版作成（Thread 77） |
