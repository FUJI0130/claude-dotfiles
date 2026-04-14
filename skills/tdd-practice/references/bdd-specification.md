# BDDによる仕様表現

---
作成: Session 06 (2026-03-16)
出典: Living Documentation (Cyrille Martraire) - Chapter: Tests as Documentation
---

## 概要

Behavior-Driven Development（BDD）のシナリオを仕様書として機能させる。
テストが仕様であり、ドキュメントでもある状態を目指す。

---

## Gherkinシナリオの3つの役割

| 役割 | 説明 |
|------|------|
| **仕様** | ビジネス要件を具体例で表現 |
| **テスト** | 自動化されたシステムテスト |
| **ドキュメント** | 最新の状態を常に反映 |

---

## 適用範囲

**Core Domainに集中する**。すべてをBDDシナリオで書く必要はない。

| 領域 | BDD適用 | 理由 |
|------|---------|------|
| Core Domain | ✅ 推奨 | ビジネス価値が高く、仕様の可視化が重要 |
| Supporting | △ 選択的 | 複雑なものだけ |
| Generic | ❌ 不要 | 既製品/SaaSを使う |

Subdomains分類の詳細: `qa-strategy` スキル参照

---

## シナリオの書き方

### 基本構造

```gherkin
Feature: 検査基準の適用

  Scenario: 寸法が許容誤差内の場合
    Given 許容誤差が ±0.5mm に設定されている
    And 検査対象の寸法が 10.0mm である
    When 測定値が 10.3mm である
    Then 検査結果は「合格」となる

  Scenario: 寸法が許容誤差外の場合
    Given 許容誤差が ±0.5mm に設定されている
    And 検査対象の寸法が 10.0mm である
    When 測定値が 10.8mm である
    Then 検査結果は「不合格」となる
    And 不合格理由が「寸法超過」と記録される
```

### 良いシナリオの特徴

1. **ビジネス言語**で書かれている（技術用語ではない）
2. **具体的な数値**で例示している
3. **ドメインエキスパートが読める**

---

## 禁止

- すべてのテストをBDDシナリオにすること（コストが高い）
- 技術的な詳細をシナリオに書くこと（「DBにINSERT」等）
- Generic領域にBDDを適用すること（過剰投資）

---

## 関連

- `qa-strategy` スキル — Subdomains分類の詳細（正典）
- `06-test-style.md` — テスト名の命名規則
- `dev-workflow/SKILL.md` — Subdomains分類（要件定義時）
