# 関数型コア設計

テスト容易性を最大化し、堅牢なコードを書くための設計思想。

---

## 基本概念

### Functional Core, Imperative Shell

システムを2つの層に分離：

```
┌─────────────────────────────┐
│   Imperative Shell          │  ← 副作用（I/O、DB、外部API）
│   （命令型シェル）            │
├─────────────────────────────┤
│   Functional Core           │  ← 純粋関数（ビジネスロジック）
│   （関数型コア）             │
└─────────────────────────────┘
```

- **Functional Core**: 純粋関数でビジネスロジックを記述
- **Imperative Shell**: 副作用を扱う薄い層

---

## 純粋関数の特徴

### 定義

同じ入力に対して常に同じ出力を返し、副作用を持たない関数。

### 特徴

1. **参照透過性**: 同じ引数なら同じ結果
2. **副作用なし**: 外部状態を変更しない
3. **自己完結**: 外部依存がない

### 例

**純粋関数**:
```python
def calculate_tax(price: float, rate: float) -> float:
    return price * rate
```

**非純粋関数**:
```python
def calculate_tax(price: float) -> float:
    rate = get_tax_rate_from_db()  # 外部依存
    log_calculation(price)          # 副作用
    return price * rate
```

---

## テスト容易性への影響

### 純粋関数のテスト

```python
def test_calculate_tax():
    assert calculate_tax(100, 0.1) == 10
    assert calculate_tax(200, 0.08) == 16
```

- モック不要
- セットアップ不要
- 高速
- 決定的（flaky testにならない）

### 非純粋関数のテスト

```python
def test_calculate_tax():
    with mock.patch('get_tax_rate_from_db', return_value=0.1):
        with mock.patch('log_calculation'):
            assert calculate_tax(100) == 10
```

- モック必要
- セットアップ複雑
- 遅い可能性
- 不安定になりやすい

---

## 設計パターン

### 依存性の注入（Dependency Injection）

副作用を持つ依存を外部から注入。

**Before**:
```python
class OrderService:
    def create_order(self, items):
        db = Database()  # 内部で生成
        return db.save(Order(items))
```

**After**:
```python
class OrderService:
    def __init__(self, db: Database):
        self.db = db  # 外部から注入

    def create_order(self, items):
        return self.db.save(Order(items))
```

### 戻り値での副作用表現

副作用を実行せず、**何をするか**を返す。

**Before**:
```python
def process_order(order):
    send_email(order.customer, "Order confirmed")
    update_inventory(order.items)
    return order
```

**After**:
```python
def process_order(order):
    return ProcessResult(
        order=order,
        actions=[
            SendEmail(order.customer, "Order confirmed"),
            UpdateInventory(order.items),
        ]
    )

# シェル層で実行
def execute_result(result):
    for action in result.actions:
        action.execute()
```

---

## トレードオフ

### 純粋関数を優先すべき場面

- ビジネスロジックの中核
- 計算処理
- バリデーション
- データ変換

### 副作用が許容される場面

- アプリケーションの境界（エントリーポイント）
- I/O処理（ファイル、ネットワーク）
- データベース操作
- ログ出力

### バランスの取り方

```
100% 純粋 ←──────────────→ 100% 副作用
         ↑
     現実的な落としどころ
```

- コアロジックは純粋に
- 境界は薄く
- **テスト容易性を判断基準に**

---

## 実践例

### Before: 混在したコード

```python
def calculate_discount(user_id: str, cart_items: list) -> float:
    user = db.get_user(user_id)  # 副作用
    log.info(f"Calculating for {user_id}")  # 副作用

    total = sum(item.price for item in cart_items)

    if user.is_premium:
        discount = total * 0.2
    elif total > 10000:
        discount = total * 0.1
    else:
        discount = 0

    db.save_discount_log(user_id, discount)  # 副作用
    return discount
```

### After: 分離されたコード

```python
# Functional Core（純粋関数）
def calculate_discount(is_premium: bool, total: float) -> float:
    if is_premium:
        return total * 0.2
    elif total > 10000:
        return total * 0.1
    return 0

def calculate_total(cart_items: list) -> float:
    return sum(item.price for item in cart_items)

# Imperative Shell（副作用層）
def process_discount(user_id: str, cart_items: list) -> float:
    user = db.get_user(user_id)
    log.info(f"Calculating for {user_id}")

    total = calculate_total(cart_items)
    discount = calculate_discount(user.is_premium, total)

    db.save_discount_log(user_id, discount)
    return discount
```

### テスト

```python
# Functional Core のテスト（純粋関数、シンプル）
def test_premium_discount():
    assert calculate_discount(is_premium=True, total=1000) == 200

def test_bulk_discount():
    assert calculate_discount(is_premium=False, total=15000) == 1500

def test_no_discount():
    assert calculate_discount(is_premium=False, total=5000) == 0
```

---

## 和田卓人氏の見解との関連

### 「テスト容易性の高いところの面を最大に」

> 腕が上がってくると、テスト容易性の低いところの面積を最小にして、テスト容易性の高いところの面を最大にできるようになる

関数型コア設計は、この考え方を実践する具体的な手法。

### 「身軽であることが備え」

純粋関数は：
- 依存が少ない
- 変更の影響範囲が限定的
- 再利用しやすい

→ 変化に対応しやすい「身軽な」設計

---

## 参考文献

- Gary Bernhardt "Boundaries" (RubyConf 2012)
- Mark Seemann『Dependency Injection』
- Scott Wlaschin『Domain Modeling Made Functional』
