---
name: qa-strategy
description: "QA investment allocation and scope decision framework based on Subdomains classification and Context Mapping. Use when planning QA activities, setting quality standards, or prioritizing testing efforts. Subdomains分類とContext Mapに基づくQA投資配分とスコープ判断。QA計画、品質基準策定、テスト優先度決定時に使用。"
---

# QA戦略スキル

## 概要

QA活動の優先度判断とスコープ設定のフレームワーク。
リソースが限られた状況で「どこに品質投資を集中するか」を判断する。

---

## このSkillを使うタイミング

**使用すべき場面**:
- QA計画の策定時
- 品質基準・テスト戦略の決定時
- テスト工数の見積もり・配分時
- 「すべてを同じ品質で」から脱却したいとき

**使用すべきでない場面**:
- 個別テストの書き方（→ `tdd-practice`）
- 要件定義（→ `dev-workflow`）

---

## 1. Subdomains分類によるQA投資配分

すべてを同じ品質で作ろうとしない。ビジネス価値に応じて投資を配分する。

| 分類 | 説明 | QA投資 | テスト戦略 |
|------|------|--------|-----------|
| **Core Domain** | 競争優位の源泉 | 最優先・高密度 | BDDシナリオ + 単体テスト + 回帰テスト |
| **Supporting** | Coreを支えるが差別化ではない | 標準 | 単体テスト + 結合テスト |
| **Generic** | どこでも共通の課題 | 最小限 | 既製品/SaaSのテストに依存 |

### 判断基準

| 質問 | Core | Supporting | Generic |
|------|------|------------|---------|
| 差別化要因か？ | ✅ | ❌ | ❌ |
| 自社で作る必要があるか？ | ✅ | △ | ❌ |
| 既製品で代替できるか？ | ❌ | △ | ✅ |

---

## 2. Context MapによるQAスコープ判断

システム間の関係を可視化し、テストの責任範囲を明確にする。

### 境界の種類とテスト方針

| 境界パターン | 説明 | テスト責任 |
|-------------|------|-----------|
| **Partnership** | 対等に協調 | 両チームが共同でテスト |
| **Customer-Supplier** | 片方が依存 | 契約テスト（Consumer-Driven） |
| **Conformist** | 上流に従う | 上流の仕様に準拠テスト |
| **Anti-Corruption Layer** | 変換層を挟む | ACL層のテストを重点化 |
| **Shared Kernel** | 共有部分あり | 共有部分の変更は両チームでテスト |

### Context Mapの使い方

1. **境界を描く**: 各システム/サービスをBounded Contextとして識別
2. **関係を明示**: 上記パターンで関係を分類
3. **テスト責任を決定**: どのチームが何をテストするか

---

## 3. Knowledge DebtのQA視点

品質知識の負債を管理する。

### Knowledge Debtとは

- ドキュメント化されていない仕様
- 暗黙知に依存したテスト
- 「〇〇さんしか知らない」検査基準

### 対策

| 問題 | 対策 |
|------|------|
| 仕様が不明確 | テストを仕様として機能させる（BDD） |
| 暗黙の検査基準 | 明文化 → docs/に配置 |
| 属人化したテスト | ペアレビュー + ドキュメント化 |

---

## チェックリスト（QA計画時）

- [ ] 対象領域をSubdomains（Core/Supporting/Generic）に分類した
- [ ] Core Domainを特定し、最優先でテストを設計した
- [ ] Generic領域に過剰投資していないか確認した
- [ ] Context Mapでシステム間の責任範囲を明確にした
- [ ] Knowledge Debtを識別し、対策を計画した

---

## 禁止

- すべての領域に同じテスト密度を適用すること
- Core Domainの品質を妥協すること
- Generic領域に過剰なテスト投資をすること

---

## 関連Skills

- **dev-workflow**: Subdomains分類の詳細（Phase 1）
- **requirements-definition**: 要件定義時にQA投資配分を決定
- **tdd-practice**: テストの書き方
- **domain-modeling**: ドメイン概念の整理

---

## 出典

- Living Documentation (Cyrille Martraire) - Knowledge Debt
- IDDD (Vaughn Vernon) - Context Map, Subdomains
