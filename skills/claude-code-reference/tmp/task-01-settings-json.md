# Task 01: settings.json に language 追加

**優先度**: 高
**難易度**: 低（1分で完了）
**リスク**: なし

---

## 現状

```json
// ~/.claude/settings.json
{
  "model": "claude-sonnet-4-5-20250929"
}
```

---

## 改善案

```json
{
  "model": "claude-sonnet-4-5-20250929",
  "language": "japanese"
}
```

---

## 根拠

### 公式ドキュメント（v2.1.0リリースノート）

> **language設定**: Configure Claude's response language (e.g., `language: "japanese"`)

v2.1.0で追加された機能。Claudeの応答言語を明示的に設定できる。

### 効果

- Claudeが日本語で応答することを保証
- 英語で応答される可能性を排除
- セッション開始時に毎回「日本語で」と指示する必要がなくなる

---

## 実施手順

```bash
# 1. 現在の内容を確認
cat ~/.claude/settings.json

# 2. バックアップ（任意）
cp ~/.claude/settings.json ~/.claude/settings.json.bak

# 3. 編集（Claudeに依頼するか、手動で編集）
```

### 編集内容

`~/.claude/settings.json` を以下に変更：

```json
{
  "model": "claude-sonnet-4-5-20250929",
  "language": "japanese"
}
```

---

## 確認方法

1. Claude Codeを再起動（またはVSCode再起動）
2. 新しいセッションを開始
3. 英語で質問しても日本語で応答されることを確認

---

## 注意事項

- JSON形式が崩れないよう注意（カンマの位置など）
- 変更後はVSCode再起動推奨
