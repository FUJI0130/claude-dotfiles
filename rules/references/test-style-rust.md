# テストスタイル: Rust実装例

`rstest`クレートを使用する。

## Cargo.toml

```toml
[dev-dependencies]
rstest = "0.18"
```

## 基本形

```rust
use rstest::rstest;

#[rstest]
#[case::正常系_足し算(1, 2, 3, true)]
#[case::正常系_ゼロ(0, 0, 0, true)]
#[case::異常系_負数(-1, -1, 0, false)]
fn test_add(
    #[case] input_a: i32,
    #[case] input_b: i32,
    #[case] expected: i32,
    #[case] should_succeed: bool,
) {
    if should_succeed {
        assert_eq!(add(input_a, input_b), expected);
    } else {
        let result = std::panic::catch_unwind(|| add(input_a, input_b));
        assert!(result.is_err());
    }
}
```

## 注意点

- `#[case::ケース名(...)]` でケース名を明示する
- `struct TestCase + for ループ` パターンは非推奨（1つ失敗すると後続が実行されない）
- rstest を使えばテストケースごとに独立して実行・表示される
