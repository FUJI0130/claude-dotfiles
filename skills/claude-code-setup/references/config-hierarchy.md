# Claude Code 設定階層 調査レポート

**調査日**: 2026-01-09  
**調査者**: Claude (Thread 77)  
**公式ドキュメント**: https://code.claude.com/docs/en/settings

---

## 1. 設定ファイルの種類と配置場所

### 1.1 settings.json の階層

| 優先度 | 種類 | 配置場所 | 用途 |
|--------|------|----------|------|
| 最高 | Managed settings | システムディレクトリ（管理者設定） | Enterprise用、組織ポリシー強制 |
| 高 | Project shared | `<project>/.claude/settings.json` | チーム共有設定（Git管理） |
| 中 | Project local | `<project>/.claude/settings.local.json` | 個人のプロジェクト設定（Git除外） |
| 低 | User settings | `~/.claude/settings.json` | 全プロジェクト共通の個人設定 |
| 最低 | User local | `~/.claude/settings.local.json` | 個人のローカル設定 |

**重要**: 上位の設定が下位を**上書き（override）**する

### 1.2 その他の設定ファイル

| ファイル | 配置場所 | 用途 |
|----------|----------|------|
| `~/.claude.json` | ホームディレクトリ | OAuth、MCP設定、プロジェクト状態、キャッシュ |
| `.mcp.json` | プロジェクトルート | プロジェクト固有のMCPサーバー設定 |

---

## 2. CLAUDE.md の階層

CLAUDE.mdはClaude Codeの「メモリ」として機能し、起動時に自動読み込みされる。

### 2.1 配置場所と優先度

| 優先度 | 配置場所 | 読み込みタイミング |
|--------|----------|-------------------|
| 1 | `~/.claude/CLAUDE.md` | 常に読み込み（グローバル） |
| 2 | `<project>/CLAUDE.md` | プロジェクト起動時 |
| 3 | `<project>/.claude/CLAUDE.md` | プロジェクト起動時 |
| 4 | `<project>/subdir/CLAUDE.md` | そのディレクトリのファイルアクセス時のみ |

### 2.2 Nested CLAUDE.md

サブディレクトリに配置したCLAUDE.mdは、**そのディレクトリにアクセスした時のみ**コンテキストに追加される。

```
project/
├── CLAUDE.md              # 常に読み込み
├── src/
│   └── db/
│       └── CLAUDE.md      # src/db/配下のファイルアクセス時のみ
└── tests/
    └── CLAUDE.md          # tests/配下のファイルアクセス時のみ
```

---

## 3. 設定のマージ動作

### 3.1 permissions の例

```json
// ~/.claude/settings.json (User)
{
  "permissions": {
    "allow": ["Bash(npm run:*)"]
  }
}

// <project>/.claude/settings.json (Project)
{
  "permissions": {
    "deny": ["Bash(npm run:*)"]
  }
}
```

**結果**: Project設定が優先され、`npm run:*` は**ブロックされる**

### 3.2 hooks の例

```json
// ~/.claude/settings.json
{
  "hooks": {
    "PostToolUse": [...]
  }
}

// <project>/.claude/settings.json
{
  "hooks": {
    "UserPromptSubmit": [...]
  }
}
```

**結果**: 両方のhooksがマージされて有効になる

---

## 4. 推奨構成（フジタさん向け）

### 4.1 現在の構成

```
~/.claude/                        # claude-dotfiles リポジトリ
├── CLAUDE.md                     # グローバル設定（全プロジェクト共通）
├── settings.json                 # グローバルsettings
├── skills/                       # グローバルSkills
│   ├── claude-code-reference/
│   │   └── SKILL.md
│   └── design-review/
│       └── SKILL.md
└── .credentials.json             # 認証情報（Git除外）
```

### 4.2 プロジェクト固有設定の追加案

```
~/workspace/uav-dev-env/uav-sim-ws/
├── .claude/
│   ├── settings.json             # チーム共有設定
│   ├── settings.local.json       # 個人設定（Git除外）
│   └── skills/                   # プロジェクト固有Skills
│       └── lidar-debug/
│           └── SKILL.md
└── CLAUDE.md                     # プロジェクト固有の指示
```

---

## 5. 重要な注意点

### 5.1 シンボリックリンクの問題

- `~/.claude/` や `settings.json` へのシンボリックリンクは**非推奨**
- GitHub Issue #3575, #14836, #764 で問題報告あり
- **推奨**: リポジトリを直接 `~/.claude/` として配置

### 5.2 settings.local.json の自動Git除外

- Claude Codeは `settings.local.json` 作成時に自動で `.gitignore` に追加
- 個人設定はこちらに書くことで、チーム設定との分離が可能

---

## 6. 参考URL

| 内容 | URL |
|------|-----|
| 公式設定ドキュメント | https://code.claude.com/docs/en/settings |
| Hooksガイド | https://code.claude.com/docs/en/hooks-guide |
| Skills公式リポジトリ | https://github.com/anthropics/skills |

---

## 変更履歴

| 日付 | 内容 |
|------|------|
| 2026-01-09 | 初版作成（Thread 77） |
