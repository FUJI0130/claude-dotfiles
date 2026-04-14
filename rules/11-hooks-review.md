# Hooks振り返り（セッション終了時・常時適用）

## 必須ルール

**IMPORTANT - MUST**: セッション終了時、以下を必ず実施すること。ユーザーが「もういい」と言うまで継続する。

### 振り返り手順

1. **今回のセッションを振り返る**
   - hooks導入が有効だった場面はなかったか？
   - 「これhooksで防げたな」「これhooksで自動化できたな」という場面

2. **観察を記録する**
   - `~/.claude/hooks-observations.md` に追記
   - 状況、ユーザーの指摘、hooks候補、案を記載

3. **パターン分類**
   - PreToolUse: 失敗を事前に防ぐ
   - PostToolUse: 自動フォーマット、自動チェック
   - UserPromptSubmit: コンテキスト自動注入
   - Stop: 完了時の自動確認

### 記録フォーマット

```markdown
### Session XX (YYYY-MM-DD)

**観察N: [タイトル]**

- **状況**: [何が起きたか]
- **ユーザーの指摘**: [あれば]
- **hooks候補**: [PreToolUse / PostToolUse / UserPromptSubmit / Stop]
- **案**: [具体的な対策案]
```

---

## 禁止

- セッション終了時にhooks振り返りを省略すること（ユーザーが止めるまで継続）

---

## 関連ファイル

- `~/.claude/hooks-observations.md` — 観察記録の蓄積先
