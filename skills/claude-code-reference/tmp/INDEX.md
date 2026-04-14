# claude-code-reference ファイル索引

**作成日**: 2026-01-28
**目的**: 各ファイルの概要を3-4行でまとめ、必要な時に適切なファイルを参照できるようにする

---

## ディレクトリ構成

```
claude-code-reference/
├── SKILL.md                 # スキル定義（42行）
├── reports/                 # 調査レポート（2026-01-23作成）
│   ├── 2026-01-23-hackathon-winner-bestpractices.md
│   ├── 2026-01-23-comparison-analysis.md
│   └── 2026-01-23-official-update-report.md
└── tmp/                     # 作業用ファイル
    ├── INDEX.md             # このファイル
    ├── migration-plan-to-winner-structure.md
    ├── next-actions.md
    ├── next-session-overview.md
    ├── session-summary-2026-01-23.md
    ├── task-01-settings-json.md
    ├── task-02-global-claude-md.md
    ├── task-03-project-claude-md.md
    ├── task-04-dev-workflow-update.md
    ├── task-05-commands-creation.md
    ├── session-history/
    └── sessions/
        └── session-001-2026-01-27.md
```

---

## reports/ - 調査レポート

### 2026-01-23-hackathon-winner-bestpractices.md（498行）

**内容**: ハッカソン優勝者（Affaan Mustafa）の設定と公式ベストプラクティスの詳細レポート

- **優勝者の9つのコンポーネント**: agents, commands, contexts, rules, skills, hooks, mcp, plugins, examples
- **推奨ワークフロー**: 探索 → 計画 → 実装 → コミット（ステップ1-2を省略すると性能低下）
- **思考予算**: think < think hard < think harder < ultrathink
- **MCPサーバー**: 20-30個設定、10個以下を有効化（200kトークンが70kまで縮小の可能性）

**読むべき時**: 優勝者がどんな構成を使っているか知りたい時、公式ベストプラクティスを確認したい時

---

### 2026-01-23-comparison-analysis.md（381行）

**内容**: 現在の ~/.claude 構成と優勝者設定の比較分析

- **良かった点**: スキル充実（15個）、session-management（独自の強み）、禁止ワード設定
- **改善点**: agents/, commands/, rules/ がない、settings.jsonにlanguageがない
- **分類の考え方**: スキル（ワークフロー知識）vs エージェント（ツール制限付き専門家）vs ルール（常時適用）vs コマンド（ショートカット）
- **呼び出し制御パターン**: disable-model-invocation, user-invocable の使い分け

**読むべき時**: 現在の構成の何が良くて何が改善必要か確認したい時

---

### 2026-01-23-official-update-report.md（226行）

**内容**: Claude Code v2.1.0〜v2.1.17の公式情報調査レポート

- **v2.1.0新機能**: language設定、スキルのホットリロード、context: fork、フック対応
- **コンテキスト管理**: 最重要リソース、/clear で リセット、/compact で圧縮
- **一般的な失敗パターン**: キッチンシンクセッション、繰り返し修正、CLAUDE.mdオーバースペック
- **スキル設定仕様**: YAML Frontmatter、変数置換（$ARGUMENTS）、動的コンテキスト注入

**読むべき時**: Claude Codeの機能・設定オプションを確認したい時、公式仕様を参照したい時

---

## tmp/ - 作業用ファイル

### migration-plan-to-winner-structure.md（125行）

**内容**: skills/ 一極集中から優勝者の分散構成への移行計画

- **目標構成**: rules/（常時適用）、agents/（専門家）、commands/（ショートカット）、skills/（参考資料）、contexts/（作業モード）、hooks/（自動処理）
- **移行フェーズ**: Phase 1（rules/）→ Phase 2（commands/）→ Phase 3（agents/）→ Phase 4（整理）
- **現在のスキル移行先**: dev-workflow → rules/ + skills/、design-review → agents/、session-management → rules/
- **ステータス**: 保留（方針決定済み、実施は後日）

**読むべき時**: 移行作業を始める時、移行の全体像を確認したい時

---

### next-actions.md（55行）

**内容**: 次にやるべきタスクの一覧（優先度順）

- **完了済み**: Task 1（language追加）→ 実施不可、Task 2（スキル索引）→ 完了
- **次にやること**: Task 3（プロジェクトCLAUDE.md）、Task 4（dev-workflow更新）
- **保留中**: 優勝者構成への移行

**読むべき時**: 何から手をつけるか確認したい時

---

### next-session-overview.md（61行）

**内容**: 次セッション作業の概要（背景・作業一覧・原則）

- **背景**: 2026-01-23に公式ベストプラクティス・優勝者設定を調査・分析
- **作業一覧**: Task 01-05（settings.json、CLAUDE.md、dev-workflow、commands/）
- **重要な原則**: "Nothing is set in stone"（試行錯誤しながら自分に合った設定を見つける）
- **変更不要なもの**: スキル充実度、dev-workflow、tdd-practice、session-management、禁止ワード

**読むべき時**: 作業全体の背景・目的を確認したい時

---

### session-summary-2026-01-23.md（174行）

**内容**: 2026-01-23セッションの詳細な履歴

- **実施内容**: 公式情報調査、優勝者設定調査、比較分析、改善計画策定
- **重要な気づき**: 「探索→計画→実装→コミット」は各フェーズ内で回すサイクル（Phase 0/5ではない）
- **作成ファイル一覧**: reports/ 3ファイル、tmp/ タスクファイル群
- **方針転換**: skills/ 一極集中から優勝者の分散構成へ移行することを決定

**読むべき時**: 2026-01-23に何をしたか詳細に確認したい時

---

### task-01-settings-json.md（84行）

**内容**: settings.json に language: "japanese" を追加するタスク

- **現状**: model のみ設定
- **改善案**: language: "japanese" を追加
- **効果**: Claudeが日本語で応答することを保証
- **注意**: JSON形式が崩れないよう注意

**読むべき時**: settings.json を編集する時

---

### task-02-global-claude-md.md（169行）

**内容**: グローバル CLAUDE.md にスキル索引を追加するタスク

- **現状の問題**: スキル一覧がない、強調表現が弱い
- **改善案**: スキル索引（15個、カテゴリ分け）、IMPORTANT/YOU MUST追加、推奨ワークフロー追加
- **変更点**: frontmatter更新、強調表現追加、スキル索引追加

**読むべき時**: グローバルCLAUDE.md を編集する時

**注意**: この内容は既に `~/.claude/CLAUDE.md` に反映済みの可能性あり

---

### task-03-project-claude-md.md（78行）

**内容**: プロジェクト CLAUDE.md の「次のアクション」セクションを簡素化するタスク

- **現状の問題**: 「次のアクション」が Session 99 のまま古い、session-history と二重管理
- **解決策**: session-history 参照の指示に置き換え（Single Source of Truth）
- **良い点**: プロジェクト概要、背景・経緯、過去セッション資料の索引は変更不要

**読むべき時**: プロジェクトCLAUDE.md を編集する時

---

### task-04-dev-workflow-update.md（141行）

**内容**: dev-workflow に「作業サイクル」を追記するタスク

- **重要な認識**: 公式の「探索→計画→実装→コミット」は Phase 0/5 ではなく、各フェーズ内で回すサイクル
- **追加内容**: 探索（成果物まだ作らない）→ 計画（think hard）→ 成果物作成 → コミット
- **階層図**: 大きなフェーズ（要件定義→基本設計→詳細設計→実装）の各フェーズ内でサイクルを回す
- **注意**: 既存構造は維持、追加のみ

**読むべき時**: dev-workflow を編集する時

---

### task-05-commands-creation.md（194行）

**内容**: commands/ ディレクトリを作成するかの検討資料

- **commands/ と skills/ の違い**: commands は「これをやって」、skills は「こうやるべき」
- **作成候補**: /tdd、/plan、/explore
- **推奨**: まずは様子見。「毎回同じ指示をしている」と感じたら作成を検討

**読むべき時**: commands/ を作るかどうか検討する時

---

### sessions/session-001-2026-01-27.md（43行）

**内容**: 2026-01-27 の移行作業セッション記録

- **目的**: ~/.claude を優勝者構成に移行
- **ブランチ**: feature/migrate-to-winner-structure
- **状態**: Phase 1-4 全て未着手

**読むべき時**: 移行作業の進捗を確認したい時

---

## SKILL.md（42行）

**内容**: claude-code-reference スキルの定義

- **用途**: 公式ドキュメント参照、モデル設定、運用ルール
- **よく使うコマンド**: /model、/memory、/clear、/compact

**読むべき時**: スキル自体の定義を確認したい時

---

## 読む順序の推奨

### 初めて見る人向け

1. **next-session-overview.md** - 全体像を把握
2. **2026-01-23-comparison-analysis.md** - 現状と目標の差を理解
3. **migration-plan-to-winner-structure.md** - 移行計画を確認

### 作業を始める人向け

1. **next-actions.md** - 何から手をつけるか確認
2. **task-XX-*.md** - 該当タスクの詳細を読む

### 深く理解したい人向け

1. **2026-01-23-hackathon-winner-bestpractices.md** - 優勝者設定の詳細
2. **2026-01-23-official-update-report.md** - 公式仕様の詳細
