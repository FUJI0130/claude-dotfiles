---
name: linear-management
description: Linear管理スキル
---

# Linear管理スキル

## 概要

Linearを使用したプロジェクトの進捗管理。セッション開始時の自動監視とAPI操作手順を提供。

**運用ルール**: `~/.claude/rules/18-linear-auto-update.md` を参照（Issue作成・更新・優先順位のルール）

---

## このスキルを使うタイミング

- プロジェクトのCLAUDE.mdに「Linear運用」セクションがある場合
- セッション開始時（session-managementから自動呼び出し）
- Issue作成・完了時

---

## progress.md との関係

| 対象 | 管理場所 | 更新タイミング |
|------|---------|--------------|
| ミッション全体の状態 | progress.md | ミッション状態が変わったとき |
| タスク進捗（Issue単位） | Linear | タスクの進捗が変わったとき |

**禁止**: 同じ情報を両方に書くこと（二重管理）

---

## セッション開始時チェック（自動実行）

### 1. アクティブissue数の確認

```bash
curl -s -X POST https://api.linear.app/graphql \
  -H "Authorization: $(source .env && echo $LINEAR_API_KEY)" \
  -H "Content-Type: application/json" \
  -d '{"query":"{ issues(filter: { state: { type: { in: [\"unstarted\", \"started\", \"backlog\"] } } }) { nodes { id } } }"}'
```

| アクティブissue数 | 状態 | 対応 |
|-----------------|------|------|
| 0-100件 | ✅ 余裕 | 継続 |
| 100-150件 | 🟡 注意 | 監視強化 |
| 150-200件 | 🟠 警告 | 副部門長・部門長に相談 |
| 200-250件 | 🔴 限界 | Basicプラン移行（$10/月） |

### 2. プロジェクト進捗の確認

```bash
curl -s -X POST https://api.linear.app/graphql \
  -H "Authorization: $(source .env && echo $LINEAR_API_KEY)" \
  -H "Content-Type: application/json" \
  -d '{"query":"{ projects { nodes { id name startDate targetDate health state projectMilestones { nodes { id name targetDate } } } } }"}'
```

**通知フォーマット**:
```
📊 プロジェクト進捗チェック (YYYY-MM-DD)

✅ [プロジェクトA] タスク名 — onTrack（4/30まで残り XX日）
⚠️ [プロジェクトB] タスク名 — atRisk（放置中、再開予定）
```

---

## API操作リファレンス

### Workflow State ID

プロジェクトのCLAUDE.mdまたは`.env`で定義。Linear APIの `workflowStates` クエリで取得可能。

| State | Type | State ID |
|-------|------|----------|
| Backlog | backlog | (プロジェクト固有) |
| Todo | unstarted | (プロジェクト固有) |
| In Progress | started | (プロジェクト固有) |
| Done | completed | (プロジェクト固有) |
| Canceled | canceled | (プロジェクト固有) |

### Issue作成

```bash
curl -s -X POST https://api.linear.app/graphql \
  -H "Authorization: $(source .env && echo $LINEAR_API_KEY)" \
  -H "Content-Type: application/json" \
  -d '{"query":"mutation { issueCreate(input: { teamId: \"QA\", title: \"タイトル\", priority: 2, projectId: \"PROJECT_ID\", projectMilestoneId: \"MILESTONE_ID\" }) { success issue { identifier title } } }"}'
```

### Issueステータス変更

```bash
curl -s -X POST https://api.linear.app/graphql \
  -H "Authorization: $(source .env && echo $LINEAR_API_KEY)" \
  -H "Content-Type: application/json" \
  -d '{"query":"mutation { issueUpdate(id: \"ISSUE_UUID\", input: { stateId: \"STATE_ID\" }) { success issue { identifier state { name } } } }"}'
```

### projectUpdate投稿

```bash
curl -s -X POST https://api.linear.app/graphql \
  -H "Authorization: $(source .env && echo $LINEAR_API_KEY)" \
  -H "Content-Type: application/json" \
  -d '{"query":"mutation { projectUpdateCreate(input: { projectId: \"PROJECT_ID\", body: \"更新内容\", health: onTrack }) { success } }"}'
```

### 認証ヘッダー

`$(source .env && echo $LINEAR_API_KEY)` を使用。`.env`はプロジェクトルートに配置し、`.gitignore`で管理外にすること。`.bashrc`等への直書きは禁止。

---

## マイルストーン運用

### いつ作るか

| 場面 | 例 |
|------|-----|
| 段階的な期限がある | 4月完成 → 5月デバッグ → 6月運用開始 |
| フェーズの区切り | Phase 1完了 → Phase 2完了 |
| レビューポイント | 上司への中間報告 |

### 作成ルール

- マイルストーン名は**達成状態**で書く（「実装」ではなく「実装完了」）
- targetDateは必須
- descriptionに達成条件を書く
- プロジェクト新規作成時に段階的な期限が見えていればマイルストーンも同時に作成

### 作成クエリ

```bash
curl -s -X POST https://api.linear.app/graphql \
  -H "Authorization: $(source .env && echo $LINEAR_API_KEY)" \
  -H "Content-Type: application/json" \
  -d '{"query":"mutation { projectMilestoneCreate(input: { projectId: \"PROJECT_ID\", name: \"マイルストーン名\", description: \"達成条件\", targetDate: \"YYYY-MM-DD\" }) { success projectMilestone { id name targetDate } } }"}'
```

---

## Issue粒度

```
Phase > Epic > Issue（作業単位）> チェックリスト（サブタスク）
```

- 細かすぎるタスクはIssueにせずチェックリストで管理
- Freeプラン（250件）のアクティブissue数を抑制

---

## プロジェクト名の命名規則

`[ミッション] プロジェクト名` 形式:
- `[ミッション名-サブ] プロジェクト名`（例: `[M1-A] 評価タスクA`）

Issueタイトルにはプレフィックス不要（プロジェクトに紐付いているため）

---

## 禁止事項

- アクティブissueの放置（完了したらすぐDone）
- 粒度が細かすぎるIssue作成（サブタスクはチェックリストで）
- 上限到達してから相談（150件で事前相談）

---

## 参照

- `~/.claude/rules/18-linear-auto-update.md` — Issue作成・更新の必須ルール
- `docs/adr/common/ADR-017-linear-free-plan-operation.md` — Freeプラン運用方針（ADR）
- `docs/tools/linear/hybrid-operation-rules.md` — Linear vs Markdown の情報配置・コラボレーション
- `docs/tools/linear/workflow-state-operation.md` — 各Stateの使い分け（通常フロー・例外フロー）

---

**目的**: Freeプランでの持続可能なLinear運用
**作成日**: 2026-03-19（Session 270）
**更新日**: 2026-03-31（Session 338 — ルール分離・スリム化）
