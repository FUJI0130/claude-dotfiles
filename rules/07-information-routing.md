# 情報配置ルール（常時適用）

## 目的

CLAUDE.md / MEMORY.md / SKILL.md / session-history の役割を明確にし、
情報の重複・肥大化を防ぐ。

## 判断フロー

情報を記録する際、以下の順で判断すること:

1. Claudeの振る舞いを変える指示か？
   - 全セッション共通 → `rules/*.md`
   - 特定タスク時のみ → `SKILL.md`
2. プロジェクト固有の事実（安定）か？
   - → プロジェクトの `CLAUDE.md`
3. 時系列の作業記録か？
   - → `session-history/`
4. 頻繁に変動する状態値か？
   - → `MEMORY.md`（厳密な制限あり。`08-memory-management.md` 参照）
5. 上記に該当しない → 書かない

## 各層の定義

| 層 | 読み込み | 役割 | 書く人 |
|---|---|---|---|
| rules/*.md | 常時 | Claudeへのグローバルルール | ユーザー |
| CLAUDE.md（プロジェクト） | 常時 | プロジェクト固有のルール+安定した事実 | ユーザー |
| SKILL.md | 発動時のみ | 特定タスクの手順・知識 | ユーザー |
| MEMORY.md | 常時 | 変動する状態値のみ | Claude（制限あり） |
| session-history/ | 手動参照 | 時系列の作業記録 | Claude（セッション終了時） |

## 知識の分類（Living Documentation）

情報を記録する前に、何の知識かを判断すること。

| 分類 | 説明 | 住処 |
|------|------|------|
| Core Knowledge | ビジネスドメインの本質 | コード + 明示的ドキュメント |
| Implementation Knowledge | コードの詳細 | コード自体（別途書かない） |
| Tribal Knowledge | 暗黙知 | 可視化してdocs/に |
| Transient Knowledge | 意思決定の経緯 | ADR |

## Living Documentation 運用指針

情報を記録・更新する際は以下の原則に従うこと:

1. **コードが真実（Single Source of Truth）**: コードと矛盾するドキュメントはドキュメント側を修正する
2. **ドキュメントはコードから導出**: Implementation Knowledgeは別途書かない。コード自体が説明する
3. **セッション終了時の整合チェック**: コードを変更した場合、関連ドキュメントが古くなっていないか確認する
4. **テストが仕様書**: TDD Phase 2.5で合意した前提・振る舞いはテストファイル冒頭に記録する

---

## 禁止

- MEMORY.md にルールや手順を書くこと
- MEMORY.md にセッション履歴を書くこと
- MEMORY.md にスキルやCLAUDE.mdと重複する情報を書くこと
- SKILL.md に全セッション共通ルールを書くこと（rules/ に書く）
