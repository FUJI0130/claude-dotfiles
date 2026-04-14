# Session 09 計画

**目的**: 第8章・第9章の抽出内容を `skills/tdd-practice/references/` に統合

---

## 前セッション（Session 08）の確認

- [session-08/session-summary.md](../session-08/session-summary.md) を必ず読むこと
- 第9章の抽出が完了済み
- 第10章はスキップ（データベースは使わないため）

---

## やること

### 1. 抽出ファイルの確認

以下の抽出ファイルを確認する:
- [results/ch08-why-integration-testing.md](../results/ch08-why-integration-testing.md) - 第8章抽出（統合テストの定義、プロセス外依存、ベスト・プラクティス、ログ）
- [results/ch09-mock-best-practices.md](../results/ch09-mock-best-practices.md) - 第9章抽出（モックの価値を最大限に引き出す方法、モックのベスト・プラクティス）

### 2. TDDスキルへの統合

既存ファイル:
- `skills/tdd-practice/references/khorikov-integration-testing.md` - Session 07で作成済み（第8章の内容を集約）

やること:
- 既存の `khorikov-integration-testing.md` を更新し、第9章の内容を追加
- または、新規ファイル `khorikov-mock-best-practices.md` を作成するか検討
- `skills/tdd-practice/SKILL.md` に統合テスト・モックのベスト・プラクティスを追加（必要に応じて）

### 3. 統合後の確認

- [ ] 抽出内容が適切に集約されているか
- [ ] TDDスキルとして実用的な形になっているか
- [ ] 参照リンクが正しく設定されているか

---

## 注記

- 第8章と第9章は密接に関連（統合テストとモックのベスト・プラクティス）
- 統合する際は、Session 07で作成した `khorikov-integration-testing.md` をベースにする
- 第9章の内容は特に「モックの対象選定」「スパイ」「プロダクション・コードの信頼禁止」が重要
