---
name: session-management
description: "Session handoff framework to prevent rework and ensure continuity. Use when starting a new session, ending a session, or reviewing previous session materials. セッション間の引き継ぎを徹底し、手戻りを防ぐフレームワーク。セッション開始時、終了時、前セッション資料確認時に使用。"
---

# セッション管理スキル

## 概要

セッション間の引き継ぎを徹底し、手戻りを防ぐためのフレームワーク。

**重要原則**:
1. 前セッションの資料を必ず読む
2. 推測で進めない（資料・質問・コード確認）
3. 複数のMarkdownファイルで整理
4. 背景情報と参照リンクを明記

---

## セッション開始時の必須チェックリスト

**IMPORTANT: 以下の手順を完全に実施すること。省略は禁止。**

### 1. セッションディレクトリの特定

1. **CLAUDE.mdを確認**: 「セッションディレクトリ」の記載を探す
2. **記載がなければ**: `ls -d sessions/session[0-9]* | sort -V | tail -10`
3. **見つからなければ**: ユーザーに報告

#### アーカイブ構造

セッションディレクトリは最新20件のみ `sessions/` 直下に配置。それ以前は `sessions/archives/` に格納。

```
sessions/
├── archives/              ← 古いセッション（session1〜）
├── session-history/
│   ├── archives/          ← 古い履歴ファイル
│   └── (最新3ファイル)    ← 直近30セッション分
├── session351/
└── ...（最新20件）
```

- **通常の作業**: `sessions/` 直下のみ参照すれば十分
- **過去セッション参照**: `sessions/archives/sessionN/` を探す
- **セッション終了時**: アーカイブローテーションを実施（後述）

### 2. セッション履歴ファイルを読む

- [ ] 最新の履歴ファイルを読む（例: `session-361-370.md`）
- [ ] 関連するセッションがあれば、そのsession-summary.mdを読む

**目的**: インデックスとして使用（全セッションの詳細を読む必要はない）

### 3. 前セッションの資料を読む

- [ ] **前セッションの`session-summary.md`を必ず読む**
- [ ] 前セッションで作成した技術資料を読む
- [ ] **現セッションの計画（`session-plan.md`）を必ず読む**

**禁止**: コードを読む前に資料を読まない、推測で進める

### 4. 背景情報の確認

- なぜこの判断をしたのか
- どういう経緯でこうなったのか
- 過去にどんな試行錯誤があったのか

**資料にない場合**: ユーザーに質問する（推測禁止）

---

## セッション開始時の確認完了

上記を全て完了したら報告:

```
✅ セッション開始チェックリスト完了:
- [x] セッション履歴ファイル確認済み
- [x] 前セッションの資料確認済み
- [x] 背景情報確認済み

本セッション（Session XXX）の目的: [session-plan.mdから要約]

不明点: [あれば記載]
```

---

## セッション計画・資料作成

詳細は `references/` を参照:

| 資料 | ファイル |
|------|---------|
| session-plan テンプレート | `references/session-plan-template.md` |
| セッション中の資料作成ルール | `references/session-artifacts.md` |
| セッション終了チェックリスト | `references/session-end-checklist.md` |
| 大きなファイル対応 | `references/large-file-handling.md` |

---

## 禁止事項

1. **推測での作業** - 資料を読む、質問する、コードを確認する
2. **コードの再読み** - 過去の資料を参照する
3. **資料の不足** - 背景情報を省略しない
4. **1ファイルへの詰め込み** - 目的ごとにファイルを分ける

---

## 関連Skills

- **dev-workflow**: 開発フェーズの具体的な進め方
- **adr-management**: 設計判断の記録方法

---

---

## アーカイブローテーション（セッション終了時）

10セッション区切り（N0セッション終了時）にローテーションを実施:

1. **sessions/**: 最新20件を残し、それ以前を `sessions/archives/` に移動
2. **session-history/**: 最新3ファイルを残し、それ以前を `sessions/session-history/archives/` に移動

```bash
# 例: session370終了時 → session351以降を残す
# session350以前を archives/ に移動
```

**しきい値**: sessions/ = 最新20件、session-history/ = 最新3ファイル（30セッション分）

---

**目的**: セッション間の引き継ぎを徹底し、手戻りを防ぐ
**適用対象**: 複数セッションにまたがる全作業
**作成日**: 2026-01-15
**更新日**: 2026-04-10（S370: アーカイブ構造追加）
