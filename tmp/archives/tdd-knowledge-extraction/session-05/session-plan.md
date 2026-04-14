# Session 05 計画

**前セッション**: Session 04
**プロジェクト**: 単体テスト本 知識抽出 → TDDスキル統合

---

## 目的

1. 第11章「単体テストのアンチ・パターン」をPDFから抽出
2. 既存TDDスキルとの統合（和田さん知見 + Khorikov本の知見）
3. 調査結果のアーカイブ

---

## なぜ必要か

- 第11章（★★★重要度）はまだ未読
- 既存の `skills/tdd-practice/references/wada-takuto.md` と今回の調査結果を統合する必要がある
- tmp/sessionsは一時ディレクトリだが、今回の調査は意義があるのでアーカイブしたい

---

## やること

### 1. 第11章の抽出

PDFから第11章「単体テストのアンチ・パターン」を読み込み、知見を抽出する。

**対象PDF**: `tmp/9784839981723.pdf`
**抽出観点**:
- テストへのドメイン知識の漏洩
- その他のアンチパターン

### 2. TDDスキルへの統合

**既存ファイル**:
- `skills/tdd-practice/SKILL.md` - スキル本体
- `skills/tdd-practice/references/wada-takuto.md` - 既存の和田さん知見

**統合する内容**:
- 今回の調査結果（`results/wada-takuto-tdd-insights.md`）
- 第11章の知見（Session 05で抽出予定）
- Khorikov本との対応関係

### 3. 調査結果のアーカイブ

**方針の検討**:
- tmp/sessions → どこかにアーカイブ
- 勝手に読み込まれないが履歴として残す
- 候補: `archives/` ディレクトリ？

---

## 必要なエビデンス

- 第11章のPDFページ（ページ番号は確認必要）
- 既存TDDスキルの内容確認

---

## 参照資料

- [Session 04 サマリー](../session-04/session-summary.md)
- [和田さんの知見（エビデンス付き）](../results/wada-takuto-tdd-insights.md)
- [第4章抽出](../results/ch04-four-pillars.md)
- [第5章抽出](../results/ch05-mocks-fragility.md)
- [INDEX](../session-01/INDEX.md)

### 既存TDDスキル

- [skills/tdd-practice/SKILL.md](../../../skills/tdd-practice/SKILL.md)
- [skills/tdd-practice/references/wada-takuto.md](../../../skills/tdd-practice/references/wada-takuto.md)
