# テストスタイル（常時適用）

## テーブルテスト形式を使う

**IMPORTANT**: テストは**テーブルテスト形式**で書くこと。

### 理由

- テストケースの追加が簡単
- 入力と期待値が一目で分かる
- 正常系・異常系を同じ構造で表現できる

### 必須パラメータ

全てのテーブルテストに`should_succeed`パラメータを含めること。

| パラメータ | 型 | 説明 |
|-----------|-----|------|
| `should_succeed` | `bool` | `True`: 成功を期待、`False`: 失敗/例外を期待 |

### テストケースのコメント

テーブル内の各ケースにはコメントでカテゴリを示す:
- `# 正常系: 説明`
- `# 境界値: 説明`
- `# 異常系: 説明`

---

## テスト名の命名規則

テスト名は**仕様書**として機能する。`should_xxx`形式を使う。

**良い例**:
- `should_reject_order_when_inventory_is_insufficient`
- `should_apply_altitude_limit_of_30m_in_residential_area`

**悪い例**:
- `test1`, `test_calc`, `test_process`

---

## 言語別実装例

| 言語 | 参照先 |
|------|--------|
| Python | `references/test-style-python.md` |
| Rust | `references/test-style-rust.md` |

---

## 禁止

- テストケースごとに個別のメソッドを作成すること（テーブルテストで統合できる場合）
- `should_succeed`パラメータを省略すること
- 意味のないテスト名を付けること
