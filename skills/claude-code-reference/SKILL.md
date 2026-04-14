---
name: claude-code-reference
description: "Claude Code公式ドキュメント参照、モデル設定、運用ルール。設定方法がわからないとき、公式情報を確認したいとき。"
---

# Claude Code 参照情報

## 公式ドキュメント

| 項目 | URL |
|------|-----|
| モデル設定 | https://code.claude.com/docs/en/model-config |
| メモリ管理 | https://code.claude.com/docs/en/memory |
| Skills | https://code.claude.com/docs/en/skills |
| Settings | https://code.claude.com/docs/en/settings |

## モデル運用ルール

- **デフォルト**: Sonnet
- **Opus使用**: ユーザーから明示的に指示があった場合のみ
- **切り替え方法**: `/model opus` または `/model sonnet`

## settings.json

場所: `~/.claude/settings.json`
```json
{
  "model": "sonnet"
}
```

## よく使うコマンド

| コマンド | 用途 |
|---------|------|
| `/model` | モデル切り替え |
| `/memory` | CLAUDE.md内容確認 |
| `/clear` | コンテキストクリア |
| `/compact` | コンテキスト圧縮 |
