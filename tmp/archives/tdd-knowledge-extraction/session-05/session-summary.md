# Session 05 サマリー

**日時**: 2026-02-04
**目的**: 第11章「単体テストのアンチパターン」をPDFから抽出 + TDDスキルへの統合

---

## 実施内容

### 1. 第11章の抽出

PDFから第11章「単体テストのアンチ・パターン」（p.371-393）を読み込み、知見を抽出。

**抽出した6つのアンチパターン**:
1. プライベートメソッドを直接テスト
2. プライベートな状態の公開
3. テストへのドメイン知識の漏洩
4. プロダクションコードへの汚染
5. 具象クラスに対するテスト・ダブル
6. 環境コンテキストとしての現在日時

### 2. TDDスキルへの統合

既存のTDDスキルファイル群を更新し、第11章の知見を統合。

---

## 主な発見

### アンチパターンの核心

| アンチパターン | 問題点 | 対処法 |
|---------------|--------|-------|
| プライベートメソッドを直接テスト | リファクタリングへの耐性を失う | 観察可能な振る舞いの一部として間接検証、複雑なら抽象化を抽出 |
| ドメイン知識の漏洩 | テストがプロダクションコードのコピーになる | 期待値をハードコード |
| プロダクションコードへの汚染 | 保守コスト増大 | インターフェイスで分離 |
| 具象クラスへのテスト・ダブル | 単一責任の原則（SRP）違反 | 責務を分割して2つのクラスにする |

### 和田卓人さんの知見との対応

- 「プライベートメソッドをテストしたい = クラス分割のサイン」は第11章の「抽象化の欠落」と一致
- 「テストが書きにくい = 設計が悪い」という教えがKhorikov本で体系化されている

---

## 成果物

| ファイル | 内容 |
|----------|------|
| [results/ch11-anti-patterns.md](../results/ch11-anti-patterns.md) | 第11章抽出（アンチパターン詳細） |
| [skills/tdd-practice/SKILL.md](../../../skills/tdd-practice/SKILL.md) | アンチパターンセクション追加 |
| [skills/tdd-practice/references/wada-takuto.md](../../../skills/tdd-practice/references/wada-takuto.md) | エビデンス・Khorikov対応追加 |
| [skills/tdd-practice/references/khorikov-anti-patterns.md](../../../skills/tdd-practice/references/khorikov-anti-patterns.md) | 新規作成 |
| [agents/tdd-guide.md](../../../agents/tdd-guide.md) | アンチパターンセクション追加 |
| [results/INDEX.md](../results/INDEX.md) | 統合状況を追記 |

---

## 残った課題

- [ ] **エージェントテンプレート構造の整理**（次セッションで対応）
  - `agent-templates/base/tdd-guide.md` と `agents/tdd-guide.md` の関係
  - モードチェンジ構成の理解
  - 正しい更新箇所の特定
- [ ] ADRとして統合作業を記録（`.claude/docs/adr/`）
- [ ] EARSフレームワークでの精査（任意）
- [ ] 調査結果のアーカイブ（tmp → 永続的な場所へ）

**次セッション計画**: [session-06/session-plan.md](../session-06/session-plan.md)

---

## 参照

- [Session 05 計画](./session-plan.md)
- [Session 04 サマリー](../session-04/session-summary.md)
- [セッション履歴](../session-history/session-01-10.md)
