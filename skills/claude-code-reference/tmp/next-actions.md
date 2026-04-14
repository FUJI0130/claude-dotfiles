# 次回やること

**作成日**: 2026-01-23

---

## 完了済み

- [x] Task 1: settings.json に language 追加 → **実施不可**（現バージョンで未対応）
- [x] Task 2: グローバル CLAUDE.md にスキル索引追加 → **完了**

---

## 次回やること（優先度順）

### 1. Task 3: プロジェクト CLAUDE.md 更新（5分）

**対象**: `/home/fujita/workspace/uav-dev-env/uav-sim-ws/CLAUDE.md`

「次のアクション」セクションを以下に置き換え:
```markdown
## 次のアクション

**セッション履歴は [docs/tmp/session-history/](docs/tmp/session-history/) で管理しています。**

作業開始時は、直近のセッション履歴ファイル（例: `session-118-127.md`）を確認してください。
```

### 2. Task 4: dev-workflow に作業サイクル追記（20-30分）

**対象**: `~/.claude/skills/dev-workflow/SKILL.md`

詳細は [task-04-dev-workflow-update.md](task-04-dev-workflow-update.md) 参照。

---

## 保留中（大きな作業）

### 優勝者構成への移行

現在の skills/ 一極集中から、以下の分散構成へ移行:

```
~/.claude/
├── rules/      # 常時適用ルール
├── agents/     # 専門エージェント
├── commands/   # スラッシュコマンド
├── skills/     # 参考資料
└── ...
```

詳細は [migration-plan-to-winner-structure.md](migration-plan-to-winner-structure.md) 参照。

**ステータス**: 保留（時間がある時に実施）
