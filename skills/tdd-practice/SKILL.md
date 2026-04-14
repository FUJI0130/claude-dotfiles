---
name: tdd-practice
description: "Behavioral TDD practices based on classical school (Detroit). Use when writing tests, refactoring code, or designing testable architecture. 古典派TDDの振る舞いテスト駆動開発。テスト作成、リファクタリング、テスタブルな設計時に使用。"
---

# テスト駆動開発（TDD）

## 概要

テスト駆動開発とは「動作するきれいなコード」を書くためのワークフロー。
ユニットテストとリファクタリングを両輪とした小さいサイクルで不確実性を制御する手法。

**ゴール**: 動作するきれいなコード（Ron Jeffries）

> 「複雑さを分解し、すばやいフィードバックから学びを得ながら、設計と実装を進めていく」— 和田卓人

**IMPORTANT**: 本スキルは**古典派（デトロイト派）**TDDを採用する。ロンドン派（モック多用）は採用しない。
古典派の詳細: [references/khorikov-mocks-fragility.md](references/khorikov-mocks-fragility.md)

---

## MUST: TDDワークフロー（Phase 0〜5）

**IMPORTANT**: テストに関わる作業は**必ず Phase 0 から始めること**。
ユーザーの承認なしに次の Phase へ進んではならない。
各Phaseの詳細手順・フォーマット: [references/behavioral-tdd-workflow.md](references/behavioral-tdd-workflow.md)

### Phase 0: プロジェクト文脈の相互確認（初回必須）

テスト設計の前に、AIと人間でプロジェクトの文脈を3ステップで確認する。
AIが誤認したまま進むことを構造的に防ぐ。

1. AIが読み取った情報を提示 → **確認を得る**
2. 推測付きで不明点を質問 → **確認を得る**
3. 理解の要約 → **承認を得るまで Phase 1 に進まない**

**ゲート条件**: ユーザーが「進んでよい」と言うまで Phase 1 に進んではならない。
**速度制約**: 3ステップを1回のレスポンスにまとめない。各ステップで確認を挟む。

Phase 0は初回のみ必須。同一プロジェクト内で文脈が確立された後はスキップ可。

**スコープ限定**: このフェーズで確認するのは「**このフィーチャーが解決するユーザーの問題は何か**」だけ。技術的な詳細や実装方針には踏み込まない。

**要求理解の詳細**: `rules/05-requirement-first.md` を参照（What vs How の区別、EARSパターン等）。

### Phase 1: 振る舞いの記述（人間が起点）

ユーザーの「何を作りたいか」から**振る舞い（＝外から見た What）**を明確にする。

- この機能を使う人は、何を入力し、何が起きることを期待するか？
- 正常系の振る舞いはどうあるべきか？
- 異常系・境界値ではどうなるべきか？

**YOU MUST NOT**: この段階で実装方針（How）に言及すること。

**スコープ限定**: 「**公開インターフェースから観測できる振る舞いだけ**」に限定する。内部状態や実装詳細に踏み込まない。

### Phase 2: テストシナリオリストのドラフト作成（AIが支援）

Phase 1 の振る舞い記述をもとに、テストシナリオのリストをドラフトとして提示する。

- 各シナリオは「入力→期待される振る舞い」の形式
- テスト戦略（単体/統合の振り分け）も含めて提示
- Phase 0で確認した「最重要ビジネスルール」のテストが含まれていることを確認
- **ユーザーの承認を得るまで Phase 3 に進まない**

**スコープ限定**: 「**正常系・異常系・境界値の3カテゴリで各2〜3件**」を目安とする。網羅性より重要なケースの優先を重視。

### Phase 2.5: 合意内容をコードに残す（Living Documentation）

**IMPORTANT**: Phase 0〜2 で合意した前提・振る舞い・テストシナリオは**テストファイルの冒頭コメント**に記録する。会話の中で消さない。

テストファイルに書く内容:
1. **前提（Phase 0）**: データ構造、判断根拠、品質上の制約
2. **振る舞い（Phase 1）**: 正常系・異常系・境界値の記述
3. **テストシナリオ（Phase 2）**: 承認済みのシナリオリスト

**理由**: Living Documentation の原則に従い、テストが仕様書として機能する状態を維持する。セッション会話は消えるが、テストファイルのコメントは残る。

**Living Doc運用指針の詳細**: `rules/07-information-routing.md`「Living Documentation 運用指針」を参照。

**フォーマット例**（Go）:
```go
// === Phase 0: 前提 ===
// - データソース: kintone 09-発送製品CSV（すべてビュー、52列）
// - 列名ベースでパース（列位置に依存しない）
//
// === Phase 1: 振る舞い ===
// - 各行をShipmentに変換したリストを返す
// - 発送日→出荷月（月変換）
// - 発送日が空 → ship_month=""で取り込む（エラーではない）
//
// === Phase 2: テストシナリオ ===
// 1. 正常系: 1行の出荷データをパース
// 2. 正常系: 複数行をパース
// ...
```

**関連**: `07-information-routing.md` の知識分類「Core Knowledge → コード + 明示的ドキュメント」

### Phase 3: テストコード作成（人間の承認後）

**ユーザーが Phase 2 のリストを承認するまで、テストコードを書いてはならない。**
テストコードの制約は後述の「MUST: テストコード作成ルール」に従う。
テスト構文スタイルは `rules/06-test-style.md` に従う。

### Phase 4: 実装コード作成（Red → Green）

承認されたテストシナリオから1つずつ:
1. テストを実行して失敗を確認する（Red）
2. テストを通す最小限のコードを書く（Green）
3. 次のテストに進む

**YOU MUST NOT**: 複数のテストを一度に通そうとすること。テストに書かれていない機能を先回りして実装すること。

### Phase 5: リファクタリング

全テストがグリーンの状態で、コードの構造を改善する。
リファクタリング後にテストが壊れた場合は「テスト失敗時の対応手順」に従う。

---

## IMPORTANT: フェーズ間の確認フレーズ

**背景**: 「抜け漏れはないか？」と聞くと、LLMは「なくても何か見つけようとするバイアス」がある。聞くたびに何か出てくるのは構造的に当然。

**YOU MUST NOT**: 「抜け漏れはありませんか？」「他に見落としはありませんか？」と広く聞くこと。

**代わりに使うフレーズ**:
> 「**この判断基準に照らして、優先度の高い見落としはありますか？**」

| フェーズ | 判断基準 |
|---|---|
| Phase 0 | 「このフィーチャーが解決するユーザーの問題」に直接関係するか |
| Phase 1 | 「公開インターフェースから観測できる振る舞い」に該当するか |
| Phase 2 | 「正常系・異常系・境界値」の優先ケースに入るか |

**期待される効果**:
- 「聞かれたから絞り出した」ノイズが減る
- 出てきたものの重要度を判断しやすくなる
- 「ここまでは承知の上で踏み倒す」ラインが明確になる

---

## MUST: テストコード作成ルール

### 必ず守ること

- **Arrange → Act → Assert** の構造で書く
- テスト名は振る舞いを明示する（英語、`should_xxx`形式）
  - 良い例: `test_should_apply_discount_when_buying_3_or_more`
  - 良い例: `test_should_return_zero_total_when_cart_is_empty`
- テーブルテスト内のコメントは日本語で振る舞いを説明する
  - 例: `# 正常系: 3個以上購入で10%割引が適用される`
- **公開インターフェース（public API）のみ**を使ってテストする
- 入力を与えて、**出力（戻り値・観測可能な状態変化・例外）だけ**を検証する

### YOU MUST NOT（禁止事項）

- プライベート属性・メソッド（`_items`, `_calculate` 等）にアクセスすること
- メソッドの呼び出し回数や呼び出し順序をアサートすること
- 内部データ構造（リスト、辞書、DBスキーマ等）の形状を検証すること

詳細: [references/khorikov-anti-patterns.md](references/khorikov-anti-patterns.md)

### モック使用の制約（古典派）

**使ってよい場合（限定的）:**
- 外部依存（DB、外部API、ファイルシステム等）の分離

**YOU MUST NOT:**
- 内部協調オブジェクト同士の相互作用検証にモックを使うこと
- 「AがBを呼んだか」「Bが何回呼ばれたか」をアサートすること
- **テスト失敗をモック追加で回避すること**

詳細: [references/khorikov-mocks-fragility.md](references/khorikov-mocks-fragility.md)

### テスト失敗時の対応手順（MUST）

1. 失敗原因が「振る舞いの変更」か「実装の変更」かを切り分ける
2. 振る舞いが変わった → テストの期待値を更新する
3. 実装だけ変わった → テストが実装に依存していないか確認する
4. **モック追加で失敗を回避する方法は原則禁止**

---

## MUST: 二重保証の防止

同じ振る舞いを複数の層で重複して検証しない。

**ルール:**
- 集約（上位）のテストで振る舞い全体を保証する
- 依存先（下位）にテストを書く場合は、集約テストでは担保しづらい**固有の契約**に絞る
  - 不変条件（「在庫は0未満にならない」等）
  - 境界値（「端数の丸め処理」等）
  - 複数の集約から使われる共通ロジック

**テスト追加時のセルフチェック:**
> 「この検証は、上位のテストで既にカバーされていないか？」

詳細・具体例: [references/behavioral-tdd-workflow.md](references/behavioral-tdd-workflow.md)

---

## MUST: セルフチェック

### テストの質の4つの問い

テストを書いたら以下で検証する:

1. **バグ検出力**: このテストがある状態でバグを混入させたら失敗するか？
2. **リファクタ耐性**: 振る舞いを変えず内部構造だけ変えたら壊れないか？
3. **フィードバック質**: 失敗したとき何が壊れたか特定できるか？
4. **保守性**: 半年後に読んで何を保証しているか理解できるか？

詳細: [references/test-quality-and-human-role.md](references/test-quality-and-human-role.md)
4本の柱の理論: [references/khorikov-four-pillars.md](references/khorikov-four-pillars.md)

### テスト作成後の3つの自問

1. 「このテストは、実装をリファクタリングしても壊れないか？」→ 壊れるなら書き直す
2. 「この検証は、上位のテストで既にカバーされていないか？」→ カバーされているなら削除
3. 「モックを使っているなら、それは外部依存の分離目的か？」→ 違うなら古典派に書き直す

---

## IMPORTANT: テスト戦略の判断基準

| 対象の性質 | テスト戦略 | 理由 |
|---|---|---|
| 複雑な条件分岐・計算ロジック | 単体テスト | 分岐パターンを網羅的に検証する価値がある |
| ドメインの不変条件 | 単体テスト | ビジネスルールの違反を確実に検出する |
| シンプルなCRUD操作 | 統合テストのみ | 単体で検証する振る舞いが薄い |
| 外部連携（API呼び出し等） | 統合テスト | 実際の接続を含めて検証する意味がある |
| UIの表示ロジック | 状況に応じて判断 | ユーザーに確認を求める |

テストを書く場所の判断: [references/test-quality-and-human-role.md](references/test-quality-and-human-role.md)

---

## テスト容易性の3要素

| 要素 | 説明 | 質問 |
|-----|------|------|
| 観測容易性 | 結果が調べやすいか | 戻り値で確認できる？ |
| 制御容易性 | テストから動かしやすいか | 依存を注入できる？ |
| 対象の小ささ | テスト範囲が狭いか | 単一責任か？ |

---

## Red-Green-Refactor サイクル

### Red（失敗）
- 失敗するテストを1つだけ書く
- **インターフェースの設計**を行う（実装の設計ではない）

### Green（成功）
- テストを通す**最小限**のコードを書く
- きれいでなくてもいい、動けばいい

### Refactor（改善）
- テストが通った状態で設計を改善
- **実装の設計判断**はここで行う

**重要**: 一度に1つだけのことを行う

---

## TDDの5ステップ（Kent Beck）

```
1. テストリストを書く
   ↓
2. リストから「ひとつだけ」選び、失敗するテストを書く
   ↓
3. テストを通す最小限のコードを書く
   ↓
4. リファクタリングで設計を改善
   ↓
5. テストリストが空になるまで2に戻る
```

---

## テストリスト戦略

- システムが満たすべき動作を**網羅的に考える**（実装の設計判断は行わない）
- 最も簡単なものから始める
- 気づいたことは随時追加

---

## 詳細資料

- [references/behavioral-tdd-workflow.md](references/behavioral-tdd-workflow.md) - Phase 0〜5の詳細手順・フォーマット
- [references/test-quality-and-human-role.md](references/test-quality-and-human-role.md) - テストの質・人間の役割・ミューテーション戦略
- [references/wada-takuto.md](references/wada-takuto.md) - 和田卓人氏の詳細な知見
- [references/khorikov-four-pillars.md](references/khorikov-four-pillars.md) - テストの4本の柱
- [references/khorikov-mocks-fragility.md](references/khorikov-mocks-fragility.md) - モック・古典派vsロンドン派
- [references/khorikov-anti-patterns.md](references/khorikov-anti-patterns.md) - アンチパターン詳細
- [references/khorikov-integration-testing.md](references/khorikov-integration-testing.md) - 統合テスト・モックのベストプラクティス
- [references/refactoring-patterns.md](references/refactoring-patterns.md) - リファクタリングパターン
- [references/functional-core.md](references/functional-core.md) - 関数型コア設計

---

## 関連Skills

- **dev-workflow**: 開発フェーズ全体
- **design-review**: 設計レビュー
- **adr-management**: 設計判断の記録

---

## 参考文献

- Kent Beck『テスト駆動開発』（和田卓人訳）
- Kent Beck, "Canon TDD" (2023), "Programmer Test Principles" (2019), "Test Desiderata" (2019)
- Kent Beck, "TDD's Missing Skill: Behavioral Composition" (2024)
- Vladimir Khorikov, "単体テストの考え方/使い方"
- [t-wada氏インタビュー（レバテック）](https://levtech.jp/media/article/interview/detail_477/)
- [テスト駆動開発（TDD）t_wadaさんが語る（Agile Journey）](https://agilejourney.uzabase.com/entry/2023/11/30/103000)
- [AIエージェント時代のTDD（Agile Journey）](https://agilejourney.uzabase.com/entry/2025/08/29/103000)
