# Architecture Decision Records

個人グローバルClaude設定（`~/.claude/`）に関するADR一覧。

## ADR一覧

| ADR | タイトル | 状態 | 日付 |
|-----|---------|------|------|
| [001](001-agent-mode-switching.md) | エージェントのモード切り替え機能 | 実装済み | 2026-01-28 |
| [002](002-hooks-hierarchy-and-merge.md) | Hooksの階層構造とマージ挙動 | 承認済み | 2026-01-28 |
| [003](003-tdd-skill-integration.md) | TDDスキルへの知識統合 | 実装済み | 2026-02-04 |

## ADRの書き方

`adr-management` スキルを参照。

```bash
# スキルを呼び出す
claude
> adr-management スキルを使って新しいADRを作成
```
