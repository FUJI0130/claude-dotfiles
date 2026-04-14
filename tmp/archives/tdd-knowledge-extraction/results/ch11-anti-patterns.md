# 第11章: 単体テストのアンチ・パターン

> 抽出日: 2026-02-04
> 出典: Vladimir Khorikov「単体テストの考え方/使い方」第11章 (p.371-393)

---

## 概要

アンチ・パターンとは、表面上は問題を適切に対処しているように見えても、あとになってより大きな問題として遭遇することになる間違った解決方法のパターン。

**この章で扱うアンチ・パターン**:
1. プライベートなメソッドをテストすること
2. テストを行えるようにするために、プライベートな状態を公開すること
3. テストへのドメイン知識の漏洩
4. プロダクション・コードへの汚染
5. 具象クラスに対するテスト・ダブルの作成
6. 単体テストにおける現在日時の扱い

---

## 11.1 プライベートなメソッドに対する単体テスト

### 原則

**プライベートなメソッドを直接テストすべきではない。**

理由:
- プライベートなメソッドは**実装の詳細**であり、テストされると実装と結びつく
- テストが実装の詳細と結びつくと、**リファクタリングへの耐性**を失う
- 4本の柱（退行に対する保護、リファクタリングへの耐性、迅速なフィードバック、保守のしやすさ）のうち、最も重要な「リファクタリングへの耐性」が損なわれる

### 対処法

プライベートなメソッドを**観察可能な振る舞いの一部に含め、間接的に検証**する。

### 網羅率が不十分な場合

プライベートなメソッドが複雑で、観察可能な振る舞いの一部として検証しても網羅できない場合:

| 問題 | 対処法 |
|-----|-------|
| デッド・コード | そのコードは削除する |
| **抽象化の欠落** | 複雑なロジックを別のクラスとして抽出する |

**抽象化の欠落の例**:

```csharp
// Before: 複雑なロジックがプライベートメソッドに埋もれている
public class Order
{
    private decimal GetPrice() { /* 複雑な計算 */ }
}

// After: 別のクラスとして抽出
public class PriceCalculator
{
    public decimal Calculate(Customer customer, List<Product> products)
    { /* 複雑な計算 */ }
}
```

### 例外: プライベートでも観察可能な振る舞いの一部となる場合

まれに、プライベートなメソッドが観察可能な振る舞いの一部となる場合がある。

**典型例**: O/Rマッパーやファクトリ・クラスがインスタンス生成時に呼び出すプライベートなコンストラクタ

| コード公開 | 観察可能な振る舞い | 実装の詳細 |
|---------|---------------|---------|
| 公開 | すべき | すべきではない |
| プライベート | 該当なし | すべき |

---

## 11.2 プライベートな状態の公開

### アンチ・パターン

**テストを行えるようにするためだけに、プライベートな状態を公開する**

### なぜダメか

> **テストでは、本番環境とまったく同じ方法でテスト対象のコードとやり取りをしなくてはならない**

テストだからと言って特別なことが許されるわけではない。

### 例

```csharp
public class Customer
{
    private CustomerStatus _status = CustomerStatus.Regular;

    public void Promote() { _status = CustomerStatus.Preferred; }
    public decimal GetDiscount()
    {
        return _status == CustomerStatus.Preferred ? 0.05m : 0m;
    }
}
```

`_status`フィールドを公開してテストで直接アクセスするのは**アンチ・パターン**。

### 正しいアプローチ

プロダクション・コードで`Customer`クラスがどのように使われているかを見る:
- 新規に作成された顧客であれば、割引がされないこと
- `Promote`メソッドが呼ばれた顧客であれば、5%の割引がされること

**テストでは`GetDiscount()`の戻り値を検証する**（`_status`の値を直接検証しない）

> **NOTE**: テストのためにプライベートなAPIを公開してはならない。

---

## 11.3 テストへのドメイン知識の漏洩

### 定義

**テストにドメイン知識が漏洩する** = プロダクション・コードのアルゴリズムやロジックをテスト・コードに持ってくること

### 悪い例

```csharp
// プロダクション・コード
public static int Add(int value1, int value2)
{
    return value1 + value2;
}

// テスト・コード（ドメイン知識の漏洩）
[Fact]
public void Adding_two_numbers()
{
    int value1 = 1;
    int value2 = 3;
    int expected = value1 + value2;  // ← ドメイン知識の漏洩

    int actual = Calculator.Add(value1, value2);

    Assert.Equal(expected, actual);
}
```

### なぜダメか

- プロダクション・コードをテスト・コードにコピー&ペーストしているのと同じ
- テストは**実装の詳細**と結び付く
- **リファクタリングへの耐性**がほぼ持てない
- プロダクション・コードに変更があるたびにテストが失敗し、開発者はテストが失敗した本来の原因を調べなくなる

### 正しいアプローチ

**期待値を直接書き込む（ハードコードする）**

```csharp
[Theory]
[InlineData(1, 3, 4)]      // ← 期待値を直接書き込む
[InlineData(11, 33, 44)]
[InlineData(100, 500, 600)]
public void Adding_two_numbers(int value1, int value2, int expected)
{
    int actual = Calculator.Add(value1, value2);

    Assert.Equal(expected, actual);
}
```

### 期待値のベストプラクティス

| 方法 | 推奨度 |
|-----|-------|
| 期待値を直接書き込む | ✅ 推奨 |
| ドメイン・エキスパートと共に算出 | ✅ 推奨（複雑な場合） |
| レガシー・アプリケーションの結果を使用 | ✅ 許容（リファクタリング時） |
| プロダクション・コードのロジックを複製 | ❌ 禁止 |

> **ブラック・ボックス・テスト**の観点でプロダクション・コードをテストする = ドメイン知識がテストに漏洩することを避ける

---

## 11.4 プロダクション・コードへの汚染

### 定義

> **プロダクション・コードへの汚染** = テストでのみ必要とされるコードをプロダクション・コードに加えること

### 悪い例

```csharp
public class Logger
{
    private readonly bool _isTestEnvironment;

    public Logger(bool isTestEnvironment)
    {
        _isTestEnvironment = isTestEnvironment;
    }

    public void Log(string text)
    {
        if (_isTestEnvironment)  // ← テスト用の切り替え
            return;

        // ログの出力
    }
}
```

### なぜダメか

- テストに関するコードがプロダクション・コードに混ざる
- プロダクション・コードの保守コストが増える

### 正しいアプローチ

**インターフェイスを導入**して、本番環境とテスト環境で異なる実装を使う

```csharp
// プロダクション・コード
public interface ILogger
{
    void Log(string text);
}

public class Logger : ILogger
{
    public void Log(string text) { /* ログの出力 */ }
}

// テスト・コード
public class FakeLogger : ILogger
{
    public void Log(string text) { /* 何もしない */ }
}
```

### インターフェイス導入のメリット

- プロダクション・コードとテスト・コードを明確に分離
- インターフェイスにはバグを含められない（具体的なコードを持たないため）
- 本番環境でテスト用コードが間違って呼び出されることがない

---

## 11.5 具象クラスに対するテスト・ダブル

### アンチ・パターン

**既存の機能をそのまま使えるようにするために、具象クラスをテスト・ダブルの対象にする**

### なぜダメか

その具象クラスが**単一責任の原則（SRP）を遵守していない**ことが原因。

### 例

```csharp
public class StatisticsCalculator
{
    // 責務1: ドメイン・ロジック
    public (double, double) Calculate(int customerId)
    {
        var records = GetDeliveries(customerId);
        // 統計の計算...
    }

    // 責務2: プロセス外依存とのコミュニケーション
    public List<DeliveryRecord> GetDeliveries(int customerId)
    {
        // データベースからの取得
    }
}
```

### 正しいアプローチ

**2つの責務を2つのクラスに分割**

```csharp
// 責務1: プロセス外依存とのコミュニケーション
public class DeliveryGateway : IDeliveryGateway
{
    public List<DeliveryRecord> GetDeliveries(int customerId) { /* ... */ }
}

// 責務2: ドメイン・ロジック（純粋な計算）
public class StatisticsCalculator
{
    public (double, double) Calculate(List<DeliveryRecord> records) { /* ... */ }
}
```

このリファクタリング後:
- `DeliveryGateway`はインターフェイスの実装クラス → モックに置き換え可能
- `StatisticsCalculator`は純粋なドメイン・ロジック → そのままテスト可能
- **質素なオブジェクト（Humble Object）**パターンの適用

---

## 11.6 単体テストにおける現在日時の扱い

### 問題

現在日時に依存する機能をテストする場合、何も考慮しないと**テスト・ケースに偽陽性（false positive）が含まれる可能性が高い**。

実行フェーズで扱う現在日時は、確認フェーズに移ったときには変わっている可能性がある。

### 3つの方法

| 方法 | 推奨度 | 理由 |
|-----|-------|------|
| 環境コンテキスト（ambient context） | ❌ アンチ・パターン | プロダクション・コードを汚染、静的フィールドで共有される依存 |
| サービスとして注入 | ✅ 許容 | 依存の注入を扱うフレームワークとの相性が悪い |
| **値として注入** | ✅ 推奨 | 最もシンプル |

### 環境コンテキスト（アンチ・パターン）

```csharp
public static class DateTimeServer
{
    private static Func<DateTime> _func;
    public static DateTime Now => _func();
    public static void Init(Func<DateTime> func) { _func = func; }
}

// 本番環境
DateTimeServer.Init(() => DateTime.Now);

// 単体テスト
DateTimeServer.Init(() => new DateTime(2020, 1, 1));
```

**問題点**:
- プロダクション・コードを汚染
- 静的フィールドを使うことでテスト・ケース間で共有される依存を持ち込む
- 単体テストではなく統合テストになってしまう

### 値として注入（推奨）

```csharp
public interface IDateTimeServer
{
    DateTime Now { get; }
}

public class InquiryController
{
    private readonly IDateTimeServer _dateTimeServer;

    public InquiryController(IDateTimeServer dateTimeServer)
    {
        _dateTimeServer = dateTimeServer;
    }

    public void ApproveInquiry(int id)
    {
        Inquiry inquiry = GetById(id);
        inquiry.Approve(_dateTimeServer.Now);  // ← 値として注入
        SaveInquiry(inquiry);
    }
}
```

**メリット**:
- プロダクション・コードにおいて、現在日時を単に値として扱うほうが簡単
- テストにおいても、値を置き換えるほうが簡単

---

## まとめ

| アンチ・パターン | 問題点 | 対処法 |
|---------------|--------|-------|
| プライベートなメソッドを直接テスト | リファクタリングへの耐性が失われる | 観察可能な振る舞いの一部として間接的に検証。複雑なら抽象化を抽出 |
| プライベートな状態を公開 | 本番環境と異なるやり取りになる | プロダクション・コードと同じ方法でテスト |
| ドメイン知識の漏洩 | テストがプロダクション・コードのコピーになる | 期待値を直接書き込む（ハードコード） |
| プロダクション・コードへの汚染 | 保守コストが増える | インターフェイスを導入して分離 |
| 具象クラスへのテスト・ダブル | 単一責任の原則に違反 | 責務を分割して2つのクラスにする |
| 環境コンテキストとしての現在日時 | プロダクション・コードを汚染 | 値として明示的に注入 |

---

## 和田卓人さんの知見との対応

| 第11章の知見 | 和田卓人さんの知見 |
|------------|------------------|
| プライベートメソッドを直接テストしない | 「プライベートメソッドをテストしたい = クラス分割のサイン」 |
| ドメイン知識の漏洩を避ける | 「振る舞いをテストし、実装の詳細は検証しない」 |
| テストのために実装を歪めない | 「テストが書きにくい = 設計が悪い」 |
| 具象クラスへのテスト・ダブルはSRP違反 | 「テスト容易性の3要素（観測・制御・対象の小ささ）」 |

---

## 参照

- 第4章: 良い単体テストを構成する4本の柱
- 第5章: 観察可能な振る舞いと実装の詳細
- 第7章: 質素なオブジェクト（Humble Object）パターン
- [wada-takuto-tdd-insights.md](./wada-takuto-tdd-insights.md)
