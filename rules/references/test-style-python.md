# テストスタイル: Python実装例

`pytest.mark.parametrize`を使用する。

## 基本形

```python
import pytest

@pytest.mark.parametrize("input_a,input_b,expected,should_succeed", [
    # 正常系
    (1, 2, 3, True),
    (0, 0, 0, True),
    # 異常系
    (-1, -1, None, False),
])
def test_add(input_a, input_b, expected, should_succeed):
    if should_succeed:
        assert add(input_a, input_b) == expected
    else:
        with pytest.raises(ValueError):
            add(input_a, input_b)
```

## コメントでカテゴリを示す

```python
@pytest.mark.parametrize("t,t1,p1,t2,p2,expected,should_succeed", [
    # 正常系: 中間点
    (50, 0, (0,0,0), 100, (2,4,6), (1,2,3), True),
    # 正常系: 始点
    (0, 0, (0,0,0), 100, (2,4,6), (0,0,0), True),
    # 境界値: t1 == t2
    (0, 0, (1,1,1), 0, (2,2,2), (1,1,1), True),
    # 異常系: 範囲外（外挿禁止）
    (-10, 0, (0,0,0), 100, (2,4,6), None, False),
])
def test_lerp_position(t, t1, p1, t2, p2, expected, should_succeed):
    ...
```

## 例外の種類を指定する場合

```python
@pytest.mark.parametrize("value,expected,should_succeed,expected_exception", [
    (10, 10, True, None),
    (-1, None, False, ValueError),
    ("abc", None, False, TypeError),
])
def test_process(value, expected, should_succeed, expected_exception):
    if should_succeed:
        assert process(value) == expected
    else:
        with pytest.raises(expected_exception):
            process(value)
```

## Noneを返す場合（例外ではない失敗）

```python
@pytest.mark.parametrize("timestamp,expected_position,should_succeed", [
    # 正常系
    (100, (1.0, 2.0, 3.0), True),
    # 欠損（Noneを返す）
    (9999, None, False),
])
def test_interpolate(timestamp, expected_position, should_succeed):
    result = interpolator.get_position(timestamp)
    if should_succeed:
        assert result == expected_position
    else:
        assert result is None
```
