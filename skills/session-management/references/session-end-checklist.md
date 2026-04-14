# セッション終了チェックリスト

## 1. 成果物の確認

- [ ] session-summary.md を作成した
- [ ] 次セッションの計画を作成した
- [ ] files-reviewed.md を作成した（背景調査を行った場合）
- [ ] 技術資料に背景情報を含めた
- [ ] 参照リンクを記載した
- [ ] CLAUDE.mdに重要資料の索引を追記した
- [ ] ルール/スキル作成時: 同セッションの成果物が準拠しているかチェック

## 2. 引き継ぎ情報の確認

- [ ] 次セッションでやることが明確か
- [ ] なぜその作業が必要か記載したか
- [ ] 必要なエビデンスは何か明記したか

## 3. 次セッションディレクトリの作成

```bash
mkdir -p sessions/session-XXX
# planファイルは次セッションディレクトリに配置
```

**禁止**: 現セッションに `session-XX+1-plan.md` を残すこと

## 3.5. アーカイブローテーション（10セッション区切り時）

N0セッション（370, 380, ...）終了時に実施:

1. `sessions/` 直下のセッションが20件超なら、古いものを `sessions/archives/` に移動
2. `sessions/session-history/` のファイルが3件超なら、古いものを `sessions/session-history/archives/` に移動

```bash
# 例: session380終了時 → session361以降を残す
# sessions/session351〜session360 を sessions/archives/ に移動
# session-history/session-351-360.md を session-history/archives/ に移動
```

## 4. セッション履歴ファイルへの追記

```markdown
## Session XXX (YYYY-MM-DD)

**概要**: [1行]

**重要な成果**（あれば）:
- ADR-XXX → `docs/adr/.../`
- [技術資料名] → `docs/missions/.../`

**詳細**: [session-summary.mdへのリンク]
```

**行数制限**: 基本2-3行、重要な成果がある場合は最大10行

## 5. progress.md の更新（該当プロジェクトのみ）

- [ ] 該当ミッションの「最新セッション」リンクを更新
- [ ] 状態が変わった場合のみ「状態」を更新

## 6. 削減効果メモ（Session 290-300 限定）

- [ ] session-summary.md に「削減効果メモ」セクションを記載

```markdown
## 削減効果メモ

- 問題: なし / [あれば1行で記述]
```

**注**: Session 300以降、このセクションを削除すること

---

## 重要な情報の配置先

| 情報の種類 | 配置先 |
|-----------|--------|
| 設計判断 | `docs/adr/` |
| 重要な発見・教訓 | プロジェクトCLAUDE.md |
| 技術調査結果 | `docs/missions/*/` |
| 新スキル・ルール | `~/.claude/skills/` or `rules/` |
