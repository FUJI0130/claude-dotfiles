# 第9章「モックのベスト・プラクティス」抽出

**出典**: 『単体テストの考え方/使い方』第9章（p.307-324）
**抽出日**: 2026-02-06
**セッション**: Session 08

---

## 概要

この章では、モックの価値を最大限に引き出す方法と、モックのベスト・プラクティスについて学ぶ。特に、モックを統合テストで使うことの重要性、スパイへの移行、ログ出力の検証、モックの呼び出し回数の確認など、実践的な知見が提供される。

---

## 9.1 モックの価値を最大限に引き出す方法

### 9.1.1 アプリケーションの境界を超えて行われるコミュニケーションの検証

**核心原則**:
- モックの使用において重要なのは、**モックに置き換える対象を管理下にない依存だけに限定すること**
- この原則の最初の1歩は、例を挙げて言いくつのがもっとも効果的

#### ユーザー管理システムの例

**現段階でのコントローラ（リスト9.1）**:
```csharp
public class UserController
{
    private readonly Database _database;
    private readonly EventDispatcher _eventDispatcher;

    public UserController(
        Database database,
        IMessageBus messageBus,
        IDomainLogger domainLogger)
    {
        _database = database;
        _eventDispatcher = new EventDispatcher(messageBus, domainLogger);
    }

    public string ChangeEmail(int userId, string newEmail)
    {
        object[] userData = _database.GetUserById(userId);
        User user = UserFactory.Create(userData);

        string error = user.CanChangeEmail();
        if (error != null)
            return error;

        object[] companyData = _database.GetCompany();
        Company company = CompanyFactory.Create(companyData);

        user.ChangeEmail(newEmail, company);

        _database.SaveCompany(company);
        _database.SaveUser(user);
        _eventDispatcher.Dispatch(user.DomainEvents);

        return "OK";
    }
}
```

**問題点**:
- `UserController`クラスは診断ログを出すために`IDomainLogger`を渡しがちだが、サポート・ログは記録しない
- `EventDispatcher`クラスを追加して、そのクラスに対してドメイン・モデルで発生したドメイン・イベントをもとに**管理下にない依存**を呼び出させている

#### EventDispatcherクラス（リスト9.2）

```csharp
public class EventDispatcher
{
    private readonly IMessageBus _messageBus;
    private readonly IDomainLogger _domainLogger;

    public EventDispatcher(
        IMessageBus messageBus,
        IDomainLogger domainLogger)
    {
        _domainLogger = domainLogger;
        _messageBus = messageBus;
    }

    public void Dispatch(List<IDomainEvent> events)
    {
        foreach (IDomainEvent ev in events)
        {
            Dispatch(ev);
        }
    }

    private void Dispatch(IDomainEvent ev)
    {
        switch (ev)
        {
            case EmailChangedEvent emailChangedEvent:
                _messageBus.SendEmailChangedMessage(
                    emailChangedEvent.UserId,
                    emailChangedEvent.NewEmail);
                break;
            case UserTypeChangedEvent userTypeChangedEvent:
                _domainLogger.UserTypeHasChanged(
                    userTypeChangedEvent.UserId,
                    userTypeChangedEvent.OldType,
                    userTypeChangedEvent.NewType);
                break;
        }
    }
}
```

#### 統合テスト（リスト9.3）

```csharp
[Fact]
public void Changing_email_from_corporate_to_non_corporate()
{
    // 準備 (Arrange)
    var db = new Database(ConnectionString);
    User user = CreateUser("user@mycorp.com", UserType.Employee, db);
    CreateCompany("mycorp.com", 1, db);

    var messageBusMock = new Mock<IMessageBus>();
    var loggerMock = new Mock<IDomainLogger>();
    var sut = new UserController(
        db, messageBusMock.Object, loggerMock.Object);

    // 実行 (Act)
    string result = sut.ChangeEmail(user.UserId, "new@gmail.com");

    // 確認 (Assert)
    Assert.Equal("OK", result);

    object[] userData = db.GetUserById(user.UserId);
    User userFromDb = UserFactory.Create(userData);
    Assert.Equal("new@gmail.com", userFromDb.Email);
    Assert.Equal(UserType.Customer, userFromDb.Type);

    object[] companyData = db.GetCompany();
    Company companyFromDb = CompanyFactory.Create(companyData);
    Assert.Equal(0, companyFromDb.NumberOfEmployees);

    messageBusMock.Verify(
        x => x.SendEmailChangedMessage(
            user.UserId, "new@gmail.com"),
        Times.Once);
    loggerMock.Verify(
        x => x.UserTypeHasChanged(
            user.UserId,
            UserType.Employee,
            UserType.Customer),
        Times.Once);
}
```

**この統合テストのポイント**:
- データベースを除くすべてのプロセス外依存がモックに置き換えられている
- メッセージ・バス（IMessageBus）とログ出力オブジェクト（IDomainLogger）の2つの管理下にない依存をモックに置き換えている

#### モック対象の選択: IMessageBusではなくIBusをモックにする

**2つのインターフェイスの違い**:

**IMessageBusインターフェイス（リスト9.4）**:
```csharp
public interface IMessageBus
{
    void SendEmailChangedMessage(int userId, string newEmail);
}

public class MessageBus : IMessageBus
{
    private readonly IBus _bus;

    public void SendEmailChangedMessage(
        int userId, string newEmail)
    {
        _bus.Send("Type: USER_EMAIL_CHANGED; " +
            $"Id: {userId}; " +
            $"NewEmail: {newEmail}");
    }
}

public interface IBus
{
    void Send(string message);
}
```

**インターフェイスの特性**:
- `IMessageBus`インターフェイスと`IBus`インターフェイスは、このプロジェクトが所有するコード
- `IBus`インターフェイスは、このプロジェクトで使用するメッセージ・バスのSDKライブラリ（サード・パーティ製のライブラリという想定）が提供するクラスやメソッド（たとえば、整備時のグレッシングの使用など）を隠すことで、メッセージを送る手段を簡潔で分かりやすくしたインターフェイス
- 一方、`IMessageBus`インターフェイスは先ほどの汎用的な`IBus`インターフェイスを取り込み、どのようなメッセージが送信されるのかをドメイン特有の用語を用いて具体的に定義したインターフェイス

**原則**:
- `IMessageBus`インターフェイスがアプリケーションの境界から離れていることに関する問題を解決するため、`IBus`インターフェイスと`IMessageBus`インターフェイスをマージして1つのインターフェイスにすることを考えたとします
- しかし、この2つのインターフェイスが担う責務はそれぞれ異なっているため（**外部ライブラリの複雑さを隠す責務、および、すべてのアプリケーションが発行するメッセージを1箇所で管理する責務**）、1つにまとめてしまうのはそれらを混乱させてしまうからです

**図9.1の説明**:
- `IBus`インターフェイスと`IMessageBus`インターフェイスがヘキサゴナル・アーキテクチャの観点においてどこに位置するのかを示すもの
- コントローラからメッセージ・バスに向かう連結の中で、`IBus`インターフェイスは最後に位置するコンポーネントであるのに対し、`IMessageBus`インターフェイスはその途中に存在するコンポーネントであることを示している

**重要な原則（TIP）**:
> モックを使うのは、アプリケーションの境界に位置する管理下にない依存が行うコミュニケーションを検証するときだけにする、という指針を常に守るようにしましょう。

**結論**:
- `IMessageBus`インターフェイスではなく、`IBus`インターフェイスのモックを作成するほうが、退行に対する保護を最大限に備えられることになります
- 第4章で見たように、退行に対する保護はテスト中に実行されるコードの量によって変わります
- そのため、管理下にない依存とのコミュニケーションの流れの中で、モックに置き換えるコンポーネントをアプリケーションの境界に近づくものにすれば、テストを実施する際に経由されるクラスの数が増え、より強力な退行に対する保護が備えられるようになります
- 加えて、この指針はEventDispatcherクラスをモックにすべきではないことにも繋がります
- なぜなら、EventDispatcherクラスはIMessageBusインターフェイスよりもアプリケーションの境界からかなり離れたところに位置するものだからです

#### IBusインターフェイスをモックにした統合テストのテスト・ケース（リスト9.5）

```csharp
[Fact]
public void Changing_email_from_corporate_to_non_corporate()
{
    // 準備 (Arrange)
    var busMock = new Mock<IBus>();
    var messageBus = new MessageBus(busMock.Object);
    var loggerMock = new Mock<IDomainLogger>();
    var sut = new UserController(db, messageBus, loggerMock.Object);

    // 実行 (Act)
    ...略

    // 確認 (Assert)
    busMock.Verify(
        x => x.Send(
            "Type: USER_EMAIL_CHANGED; " +
            $"Id: {user.UserId}; " +
            "NewEmail: new@gmail.com"),
        Times.Once);
    ...略
}
```

**この修正のポイント**:
- `IMessageBus`インターフェイスのモックは不要となりました
- そのため、このインターフェイス自体を取り除き、そのままMessageBusクラスを使うようにしています
- さらに、もう1つ、このリスト9.5で注目してほしいのは、確認する対象がメッセージ・バスに送るテキスト・メッセージになっていることです

**重要な原則**:
- **テストで確認する際はプロダクション・コードを信頼すべきではない**
- メッセージ・バスが期待しているのはテスト対象のアプリケーションからテスト・メッセージが送られてくることであり、特定のメソッドが呼び出されることではありません
- 実際、外部から観察できる副作用はテスト・メッセージだけになります

**false positiveの排除**:
- このように、モックに置き換えるコンポーネントが境界に限りなく近くなるにつれ、テスト・ケースに備わるリファクタリングへの耐性もより強力になります
- こうした理由は、**統合テストやE2E（End-to-End）テストのほうが単体テストよりもリファクタリングへの耐性が強くなるのと同じ理由になります**
- つまり、このようなテスト・ケースはコードベースとの結び付きが弱いため、実装の詳細がリファクタリングによってどのように変えられたとしても、その影響を受けることが少なくなるのです

**重要な原則（TIP）**:
> 管理下にない依存への呼び出しがアプリケーションの境界を超えるまで、その呼び出しは様々なコンポーネントを経由することになります。そのため、外部との境界にもっとも近いコンポーネントをモックに置き換えるようにします。そうすることで、外部システムとのやり取りにおいて、後方互換を保てるようになります。まさに、この後方互換の保証がテストに対して求められていることであり、モックを導入する目的なのです。

---

### 9.1.2 モックからスパイへの置き換え

**スパイとは**:
- **スパイはモックと同じ目的で使われるテスト・ダブルの一種**
- スパイとモックとの唯一の違いは、スパイは開発者の手で実装されるのに対し、モックはモック・フレームワークの助けを借りて作成される点
- 実際、スパイは「**手書きのモック**」と呼ばれることもあります

**スパイの利点**:
- テスト・ダブルの対象がアプリケーションの境界に位置するクラスである場合、そこで使用するテスト・ダブルも**モックよりもスパイのほうが優れている**と考えられています
- なぜなら、スパイであれば、実行結果を確認するためのコードをそこに記述でき、そのコードを複数なテスト・ケースが利用できるようになるため、テスト・ケースのコード量が減り、読みやすさが向上するからです

#### スパイの実装例（リスト9.6）

```csharp
public interface IBus
{
    void Send(string message);
}

public class BusSpy : IBus
{
    private List<string> _sentMessages = new List<string>();

    public void Send(string message)
    {
        _sentMessages.Add(message);
    }

    // 送信されたメッセージの数を確認する
    public BusSpy ShouldSendNumberOfMessages(int number)
    {
        Assert.Equal(number, _sentMessages.Count);
        return this;
    }

    // メール・アドレスが変えられたときのメッセージを確認する
    public BusSpy WithEmailChangedMessage(int userId, string newEmail)
    {
        string message = "Type: USER_EMAIL_CHANGED; " +
            $"Id: {userId}; " +
            $"NewEmail: {newEmail}";
        Assert.Contains(
            _sentMessages, x => x == message);
        return this;
    }
}
```

#### スパイを用いるように修正した統合テストのテスト・ケース（リスト9.7）

```csharp
[Fact]
public void Changing_email_from_corporate_to_non_corporate()
{
    // 準備 (Arrange)
    var busSpy = new BusSpy();
    var messageBus = new MessageBus(busSpy);
    var loggerMock = new Mock<IDomainLogger>();
    var sut = new UserController(db, messageBus, loggerMock.Object);

    // 実行 (Act)
    ...略

    // 確認 (Assert)
    busSpy.ShouldSendNumberOfMessages(1)
        .WithEmailChangedMessage(user.UserId, "new@gmail.com");
    ...略
}
```

**スパイの利点のまとめ**:
- こうすることで、メッセージ・バスとのコミュニケーションの検証をより簡潔で明確に表現できるようになりました
- こうなった理由は、メッセージ・バスのスパイ（BusSpy）に対して流れるようなインターフェイス（**Fluent Interface**）[^注釈1]を適用した擬似用語のメソッドを提供させるようにしたからです
- このように、流れるようなインターフェイスを適用することでいくつもの確認項目を繋げられるようになり、その結果、確認する内容を一箇所にまとめて、適所の英文に近い形で表現できるようになります

[^注釈1]: ここで考えるインターフェイスとは、型の観察のことではなく、外部との境界を行う集合という意味のインターフェイスなたりです。流れるようなインターフェイスの詳細については[Martin Fowler氏による記事](https://martinfowler.com/bliki/FluentInterface.html)や[Rinat Abdullin氏による解説](https://bliki-ja.github.io/FluentInterface/)も参考

**注意（TIP）**:
> もし、望むのであれば、「BusSpy」を「BusMock」と名付けても構いません。なぜなら、前述したように、モックとスパイとの違いは実装方法だけだからです。加えて、用語者の中には「スパイ」という用語を知らない人も多いため、このスパイを「BusMock」と名付けることで、そのような用語者を不必要に混乱させずに済むようにもなります。

**1つの疑問が浮かんできます**:
- その疑問とは、厳密的に最初の問題に戻っただけなのではないのか、ということです
- 言うのも、今回のリスト9.7で示したテスト・ケースのコードは前述のリスト9.3で`IMessageBus`インターフェイスのモックを作ったときのコードと非常に似ているからです

```csharp
messageBusMock.Verify(
    x => x.SendEmailChangedMessage(
        user.UserId, "new@gmail.com"),
    Times.Once);  // ← スパイのShouldSendNumberOfMessages(1)と同じ
```

**スパイとモックの違い（重要）**:
- このように確認する際のコードがお互いに似てしまうのは両方ともIBusインターフェイスの振る舞いを模しているからです
- しかしながら、両者のあいだには決定的に大きな違いがあります
- その違いとは、そのコードの一部であるのに対し、`IMessageBus`インターフェイス（および、その実装クラスであるMessageBusクラス）は**プロダクション・コードの一部である**、ということです
- この違いは重要です。なぜなら、**テストで確認する際はプロダクション・コードを信頼すべきではない**からです

**なぜプロダクション・コードを信頼してはいけないのか**:
- たとえば、テストがスパイを使わずに検証していると仮定してみれば、監査人は監査される人の言葉をそのまま信じることはなく、すべての発言の裏を取ります
- まさに、これと同じことがスパイを使ったテストでも行われなくてはならないのです
- BusSpyクラスは、その内部で、送信されるメッセージが想定通りであることを確認しているため、メッセージ自体が実際とテストは失敗するようになります
- しかしながら、`IMessageBus`インターフェイスを置き換えたモックでは、送信されるメッセージを検証しておらず、特定のメソッドが呼び出されたことしか検証していません
- そのため、このことはプロダクション・コードを選択的に信頼していることになります
- つまり、テストでは、プロダクション・コードから影響を受けずに検証を行える場所を提供しなくてはならない、ということであり、そうしないと、実装の詳細がリファクタリングによってどのように変えられたとしても、その影響を受けることが少なくなるのです

---

### 9.1.3 ログ出力の検証でもテスト・ダブルの対象を変えるべきか？

先ほどまでは、テスト・ダブルの対象を`IMessageBus`インターフェイスからシステムの境界に位置する`IBus`インターフェイスに変えることで、どのようにテストが変わるのか、ということを見てきました。現在、統合テストの確認フェーズは次のリスト9.8のようになっています。

#### モックを用いた確認（リスト9.8）

```csharp
busSpy.ShouldSendNumberOfMessages(1)
    .WithEmailChangedMessage(
        user.UserId, "new@gmail.com");

loggerMock.Verify(
    x => x.UserTypeHasChanged(
        user.UserId,
        UserType.Employee,
        UserType.Customer),
    Times.Once);
```

**考察**:
- `MessageBus`クラスが`IBus`インターフェイスのオブジェクトを内部に保持して使うようになっているのと同じように、`DomainLogger`クラスもILoggerインターフェイスのオブジェクトを保持して使うようになっている点です（DomainLoggerクラスの詳細については第8章を参照）
- こうなると、ログ出力を検証する際に用いるテスト・ダブルもアプリケーションの境界に位置する`ILogger`インターフェイスを対象とすべきなのではないのでしょうか？

**答え**: しかしながら、ログ出力に関しては、ほとんどの場合、システムの境界に位置するILoggerインターフェイスをテスト・ダブルに置き換える必要はありません

**理由**:
- 確かに、ログ出力オブジェクトもメッセージ・バスと同じ管理下にない依存であり、両方とも後方互換を維持しなくてはなりません
- しかしながら、ログ出力に求められる後方互換の程度はメッセージ・バスの構造とは異なります
- メッセージ・バスの場合、送信するメッセージの構造に対していかなる変更も**許されません**
- なぜなら、その変更によって外部システムがどのような反応をするのかを予測できないからです
- しかしながら、ログ出力の場合、出力されるテストの構造はログの監視者（今回の場合だと、システムのサポート・スタッフやシステム管理者）にとってそれほど重要なことではありません
- この場合に重要になるのは、**意図したログ出力がされること、および、そのログに含まれる情報は何か**のです
- そのため、モックの対象を`IDomainLogger`インターフェイスにしたとしても、十分な保護を得られることになります

---

## 9.2 モックのベスト・プラクティス

本書では、ここまでに、モックに関する次の2つのベスト・プラクティスについて見てきました:

- モックを適用するのは管理下にない依存のみにする。
- そのような依存とのコミュニケーションを検証する際、モックの置き換え対象とするのはシステムの境界に位置するものにする。

そこで、この9.2節では、次に挙げるその他のベスト・プラクティスについて見ていきます:

- モックの利用は統合テストに限定する（単体テストでは使わない）。
- モックに対して行われた呼び出しの回数を常に確認する。
- モックの対象になる型は自身のプロジェクトが所有する型のみにする。

---

### 9.2.1 モックの利用は統合テストに限定する

**原則**:
- モックを使うのは統合テストのみとし、単体テストでは使わないようにしましょう
- このベスト・プラクティスは、**ビジネス・ロジックとそれ以外のコードと連携を担当するコードとを分離する**、という基本原則（第7章を参照）から来ています
- つまり、テスト対象とするコードはプロセス外依存とのやり取りを行うコードか、もしくは、複雑さを持つコードかのどちらかにすべきであり、両方の性質を持つコードにすべきではない、ということです

**そうなると**:
- ドメイン・モデルに対する検証は単体テストで行われ、コントローラに対する検証は統合テストで行われることになります
- そして、前述したように、モックに置き換えるのは管理下にない依存だけであり、そのような依存を扱うのはコントローラだけであるため、モックを使うのはコントローラのテスト、つまり、統合テストのときだけになります

---

### 9.2.2 1つのテスト・ケースには複数のモックを持たせてはならない、という誤解

**誤解**:
- 読者の中には、1つのテスト・ケースには1つのモックだけしか持たせるべきではない、という指針を聞いたことがある人もいるかもしれません
- この指針は、**1つのテスト・ケースで複数のモックを持つことは、そのテスト・ケースで複数のことを検証している可能性がある**、という考え方から来たものです

**真実**:
- しかしながら、これは正しくありません
- この誤解は、第2章で見た、単体テストの「**単体**（unit）」は「**1単位のコード**」のことを意味し、そのような単体をそれぞれ隔離してテストすべきである、という単体テストの本質に関する誤解が誤りとも言えています
- しかしながら、単体テストの「単体」が意味することは「1単位のコード（a unit of code）」ではなく「**1単位の振る舞い（a unit of behavior）**」です
- そして、1単位の振る舞いを実装することとコード量とのあいだには何も関係がないことから、単体テストが複数のクラスにまたがることもあり、さらには、1つの小さなメソッドで済むこともあります

**結論**:
- これと同じことがモックにも当てはまります
- つまり、**1単位の振る舞いを検証することとモックの数とのあいだには何も関係がない**、ということです
- この章で見たサンプル・プロジェクトでは、メール・アドレスを変更するといった1つの振る舞い名を含むものから言えそうにも見えると、ユーザーの種類が「従業員（Employee）」から「顧客（Customer）」に変わる、というシナリオにおいて、ログ出力オブジェクト（logger）とメッセージ・バスの2つのモックを使うようにしていました
- **このモックの数は検証するシナリオが変われば更に多くなる可能性もあります**
- 実際、統合テストの1つのテスト・ケースの中で使われるモックの数は制限されることはできません
- なぜなら、モックの数はテスト対象の処理を行っているときに呼び出される管理下にない依存の数によって変わるからです

---

### 9.2.3 モックの呼び出し回数を常に確認する

**原則**:
管理下にない依存とのコミュニケーションを検証する際に重要なことは次の2つのことを両方とも保証することです:

- 想定する呼び出しが行われていること
- 想定しない呼び出しは行われていないこと

これらのことを検証する重要性もまた管理下にない依存との後方互換を維持する必要性から来ています。後方互換を維持するためには、**アプリケーションは外部システムが想定するメッセージを省略してはならないこと、および、外部システムが想定していないメッセージを送ってはならないこと**の両方を保証しなくてはなりません。そのため、次に示すように、テスト対象のアプリケーションが想定するメッセージを送信していることだけを確認しても十分な検証をしているとは言えません:

```csharp
messageBusMock.Verify(
    x => x.SendEmailChangedMessage(user.UserId, "new@gmail.com"))
```

このときに加えて、次に示すように、このメッセージが一度しか送られていないことも確認しなくてはなりません:

```csharp
messageBusMock.Verify(
    x => x.SendEmailChangedMessage(user.UserId, "new@gmail.com"),
    Times.Once);  // ← このメソッドが一度しか呼ばれていないことを確認
```

**さらに**:
さらに、ほとんどのライブラリでは、モックに対して、想定した呼び出しを確認したあとに、想定していない別の呼び出しが行われていないことも明示的に確認できるようになっています。たとえば、Moq（本書で使っているモック・ライブラリ）では、次のようにすることでそのことを検証できます:

```csharp
messageBusMock.Verify(
    x => x.SendEmailChangedMessage(user.UserId, "new@gmail.com"),
    Times.Once);

messageBusMock.VerifyNoOtherCalls();  // ← 余分な呼び出しが行われていないことの確認
```

**実は、前述のメッセージ・バスのスパイ（BusSpy）にも、この機能は実装されていました**:

```csharp
busSpy
    .ShouldSendNumberOfMessages(1)
    .WithEmailChangedMessage(user.UserId, "new@gmail.com");
```

このスパイの`ShouldSendNumberOfMessages(1)`は送信されたメッセージが1件のみであることを確認するものです。そのため、この確認では、想定する呼び出しが一度だけしか行われていないこと（Times.Once）、および、その他の呼び出しが行われていないこと（VerifyNoOtherCalls()）の2つのことを同時に確認していたことになります。

---

### 9.2.4 モックの対象になる型は自身のプロジェクトが所有する型のみにする

**原則**:
最後に見ていくベスト・プラクティスは、**モックの対象になる型は自身のプロジェクトが所有する型のみにする**、というちのです。これはSteve Freeman氏とNat Pryce氏によって初めて紹介された指針です[1]。モックを作成する際は、サード・パーティ製のライブラリが提供するものを直接モックに置き換えるのではなく、そのライブラリに対するアダプタを独自に作成し、そのアダプタに対してモックを作成する、というちのです。このようなことをするのには、次の理由があります:

[1] 参照 Steve Freeman、Nat Pryce、『Growing Object-Oriented Software, Guided by Testing』（Addison-Wesley Professional、2009年）、p.69、共訳書『実践テスト駆動開発』（翔泳社、2012年）、第8章『サード・パーティ・コードとに統合する』

**理由**:
- サード・パーティ製のライブラリが実際にどのように機能しているのかを深く知ること
- サード・パーティ製のライブラリ自体が利用可能なインターフェイスを既に提供していた場合、そのインターフェイスをモックに置き換える対象にすると、モックの振る舞いとサード・パーティ製のライブラリの実際の振る舞いとが一致することを保証しなくてはならなくなり、リスクを招くことになるから。
- アダプタを挟むことで、サード・パーティ製のライブラリに含まれるビジネス的に本質ではない技術的な詳細を隠蔽できるようになり、さらに、自身のアプリケーションの用語を用いてライブラリとの関係を定義できるようになるから。

**前述のIBusインターフェイスとの関係**:
このアダプタの役割を担うのが、まさに、前述の`IBus`インターフェイスなのです。仮に、メッセージ・バスのライブラリが`IBus`インターフェイスと同じく簡潔で扱いやすいインターフェイスを提供していたとしても、それを内包する独自のアダプタを導入するほうが賢いでしょう。なぜなら、ライブラリのコードがどのように変わるとき、そのライブラリのコードがどのように変わるのかを予測できないからです。さらに、このような外部のコードを直接使っていると、そのコードに変更があったときに自身のコードベースが全体的に影響を受けてしまう可能性が出てきます。しかしながら、このような抽象化層を追加しておけば、変更による影響をそのアダプタだけに抑えられるようになります。

**重要**:
- ただし、ここで言いたいのは、自身のプロジェクトが所有する型のみをモックに置き換える、という指針は**同じプロセス内の依存に対しては該当しない**、ということです
- 前述したように、モックに置き換えるのは管理下にない依存のみです
- そのため、同じプロセス内の依存や管理下にある依存を抽象化する必要はありません
- たとえば、ライブラリが自身に関するAPIを提供しているのであれば、そのAPIが管理下にない依存に繋がることはないため、そのAPIをそのまま使うべきです
- 同じように、O/Rマッパー（Object-Relational mapper）も外部アプリケーションがテスト対象のアプリケーションと同じデータベースにアクセスしていない限り独自のアダプタを導入する必要はありません
- もちろん、どのようなライブラリであれアダプタを導入することは可能です
- しかしながら、管理下にある依存に対してアダプタを導入したとしても、それが労力に見合う価値をもたらすことは滅多にありません

---

## まとめ

### モックの価値を最大限に引き出す方法

1. **管理下にない依存とのコミュニケーションを検証する場合、コントローラから その依存に向かう連結の中で、モックに置き換える対象をなるべくアプリケーションの境界に近い位置に配置する**
   - こうすることで、退行に対する保護とリファクタリングへの耐性の両方を強化できるようになる
   - なぜなら、退行に対する保護に関しては、統合テストによってより多くのコードが検証されるようになるからであり、リファクタリングへの耐性に関しては、実装の詳細から離れることができるからである

2. **スパイは「手書きのモック」と呼ばれることもあるテスト・ダブルである**
   - システムの境界にあるクラスをテスト・ダブルに置き換えるのであれば、モックよりもスパイのほうが優れている
   - なぜなら、スパイであれば、確認する際のコードをそこに記述でき、そのコードをそのコードから呼び出すようにすれば、各テスト・ケースに各テスト・ケース内のコード量が減り、読みやすさが向上するからである

3. **確認の際はプロダクション・コードを信頼してはならない**
   - **テストではプロダクション・コードから影響を受けずに検証を行える場所を提供しなくてはならない**、ということである
   - そうしないと、実装的に何も検証していない**同義語反復（tautology）**のテスト・ケースが作成されることになってしまう

4. **管理下にない依存がすべて同じレベルでの後方互換を必要とするわけではない**
   - たとえば、もし、メッセージの構造の正確さが重要ではなく、メッセージの存在とそのメッセージが含む情報だけが重要であれば、システムの境界に位置する管理下にない依存とのコミュニケーションをテスト・ダブルに置き換えて検証する、という指針に従う必要はなくなる
   - この典型的な例がログ出力である

5. **モックは管理下にない依存だけしか使わず、そのような管理下にない依存を扱うのはコントローラだけであるため、モックを使うのはコントローラを検証するとき、つまり、統合テストを行うときだけになる**
   - 言い換えると、単体テストでは、モックを使ってはならない

### モックのベスト・プラクティス

6. **1つのテスト・ケースの中で複数のモックを使っても問題はない**
   - 使用されるモックの数は、テスト対象のアプリケーションがその動作の中でコミュニケーションを取る管理下にない依存の数によって変わる
   - つまり、1単位の振る舞いを検証することとモックの数とのあいだには何も関係がない

7. **モックの呼び出し回数を常に確認する**
   - 管理下にない依存とのコミュニケーションを検証する際に重要なことは次の2つのことを両方とも保証すること:
     - 想定する呼び出しが行われていること
     - 想定しない呼び出しは行われていないこと

8. **モックの対象になる型は自身のプロジェクトが所有する型のみにする**
   - サード・パーティ製のライブラリが提供するものを直接モックに置き換えるのではなく、そのライブラリに対するアダプタを独自に作成し、そのアダプタに対してモックを作成する
   - 理由:
     - サード・パーティ製のライブラリが持つ複雑さを抽象化できるようになる
     - サード・パーティ製のライブラリが提供する機能の中で、必要な機能のみを公開できるようになる
     - 自身のプロジェクトで使っているドメインの用語を使えるようになる
   - **ただし、この指針は同じプロセス内の依存に対しては該当しない**
     - モックに置き換えるのは管理下にない依存のみです
     - そのため、同じプロセス内の依存や管理下にある依存を抽象化する必要はありません
     - たとえば、ライブラリが自身に関するAPIを提供しているのであれば、そのAPIが管理下にない依存に繋がることはないため、そのAPIをそのまま使うべきです
     - 同じように、O/Rマッパー（Object-Relational mapper）も外部アプリケーションがテスト対象のアプリケーションと同じデータベースにアクセスしていない限り独自のアダプタを導入する必要はありません

---

## 参考資料

- [session-07/session-summary.md](../session-07/session-summary.md) - 前セッションのサマリー
- [results/ch08-why-integration-testing.md](ch08-why-integration-testing.md) - 第8章「統合テスト」の抽出ファイル

---

**次の作業**: 第10章はスキップ（データベースは使わないため）。Session 09で第8章と第9章の内容を `skills/tdd-practice/references/` に統合する。
