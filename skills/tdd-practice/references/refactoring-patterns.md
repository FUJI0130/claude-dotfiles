# リファクタリングパターン

TDDのRefactorフェーズで使用する代表的なリファクタリングパターン。

---

## 基本原則

### リファクタリングとは

- **外部から見た振る舞いを変えずに**、内部構造を改善する
- テストが通っている状態で行う
- 小さなステップで進める

### いつリファクタリングするか

TDDのサイクル内で：
1. テストが**Green**になった後
2. 次のテストを書く**前**

---

## コード抽出系

### Extract Method（メソッドの抽出）

長いメソッドから一部を独立したメソッドに切り出す。

**Before**:
```python
def process_order(order):
    # 検証ロジック
    if order.total < 0:
        raise ValueError("Invalid total")
    if not order.items:
        raise ValueError("Empty order")

    # 計算ロジック
    subtotal = sum(item.price for item in order.items)
    tax = subtotal * 0.1
    total = subtotal + tax

    return total
```

**After**:
```python
def process_order(order):
    validate_order(order)
    return calculate_total(order)

def validate_order(order):
    if order.total < 0:
        raise ValueError("Invalid total")
    if not order.items:
        raise ValueError("Empty order")

def calculate_total(order):
    subtotal = sum(item.price for item in order.items)
    tax = subtotal * 0.1
    return subtotal + tax
```

### Extract Variable（変数の抽出）

複雑な式に名前を付ける。

**Before**:
```python
if user.age >= 18 and user.country == "JP" and user.verified:
    allow_access()
```

**After**:
```python
is_adult = user.age >= 18
is_japanese = user.country == "JP"
is_verified = user.verified
can_access = is_adult and is_japanese and is_verified

if can_access:
    allow_access()
```

### Extract Class（クラスの抽出）

1つのクラスが持つ責任が大きすぎる場合に分割。

---

## 移動系

### Move Method（メソッドの移動）

メソッドを、それが最も関連するクラスに移動。

**判断基準**: そのメソッドが最もよく使うデータはどこにあるか？

### Move Field（フィールドの移動）

フィールドを、それが最も使われるクラスに移動。

---

## 条件分岐の整理

### Replace Conditional with Polymorphism（条件分岐を多態性で置き換え）

**Before**:
```python
def calculate_fee(employee):
    if employee.type == "engineer":
        return employee.base_salary * 1.2
    elif employee.type == "manager":
        return employee.base_salary * 1.5
    elif employee.type == "director":
        return employee.base_salary * 2.0
```

**After**:
```python
class Engineer:
    def calculate_fee(self):
        return self.base_salary * 1.2

class Manager:
    def calculate_fee(self):
        return self.base_salary * 1.5

class Director:
    def calculate_fee(self):
        return self.base_salary * 2.0
```

### Replace Nested Conditional with Guard Clauses（ガード節による置き換え）

**Before**:
```python
def get_payment(employee):
    if employee.is_active:
        if employee.is_full_time:
            return employee.salary
        else:
            return employee.hourly_rate * employee.hours
    else:
        return 0
```

**After**:
```python
def get_payment(employee):
    if not employee.is_active:
        return 0
    if not employee.is_full_time:
        return employee.hourly_rate * employee.hours
    return employee.salary
```

### Decompose Conditional（条件記述の分解）

複雑な条件式を意味のある名前の関数に分解。

---

## パラメータ整理

### Introduce Parameter Object（パラメータオブジェクトの導入）

関連するパラメータをオブジェクトにまとめる。

**Before**:
```python
def search_reservations(start_date, end_date, room_type, guest_count):
    ...
```

**After**:
```python
@dataclass
class SearchCriteria:
    start_date: date
    end_date: date
    room_type: str
    guest_count: int

def search_reservations(criteria: SearchCriteria):
    ...
```

### Replace Parameter with Method（パラメータをメソッドで置き換え）

呼び出し側でパラメータを計算している場合、その計算をメソッド内に移動。

---

## 名前の改善

### Rename Method/Variable/Class

意図が明確になる名前に変更。

**判断基準**:
- 何をするかではなく、**なぜするか**が伝わる名前
- 略語を避ける
- ドメイン用語を使う

---

## 重複の除去

### Extract Superclass（スーパークラスの抽出）

複数のクラスに共通するコードを親クラスに移動。

### Pull Up Method/Field（メソッド/フィールドの引き上げ）

サブクラスの共通コードを親クラスに移動。

### Form Template Method（テンプレートメソッドの形成）

似たような処理の共通部分をテンプレートメソッドとして抽出。

---

## TDDとリファクタリングの関係

### リファクタリングのタイミング

```
Red → Green → Refactor
              ↑ここで設計判断
```

### 安全なリファクタリングのルール

1. **テストがGreenの状態で始める**
2. **小さなステップで進める**
3. **各ステップ後にテストを実行**
4. **テストがRedになったらすぐ戻す**

### 「3回ルール」

同じコードが3回出てきたらリファクタリングを検討。

---

## 参考文献

- Martin Fowler『リファクタリング（第2版）』
- Kent Beck『テスト駆動開発』
