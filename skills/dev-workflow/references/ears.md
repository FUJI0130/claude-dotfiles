# EARS (Easy Approach to Requirements Syntax)

## 概要

**EARS** = 自然言語の要求記述から曖昧さを排除するためのフレームワーク。

- **開発者**: Rolls-Royce の Alistair Mavin ら
- **発表**: 2009年（IEEE RE'09）
- **目的**: ステークホルダー要求（What）を明確に記述する

### EARSの位置づけ

| レベル | 説明 | EARSの適用 |
|--------|------|-----------|
| **Stakeholder Requirements** | ユーザーが何を求めているか（What） | ✅ 適用対象 |
| System Requirements | システムがどう実現するか（How） | ❌ 対象外 |

**重要**: EARSは「要求（What）」を明確にするためのもの。「要件定義（How）」の前段階で使う。

---

## 5つのパターン

### 1. Ubiquitous（普遍的要求）

**キーワード**: なし
**テンプレート**: `The <system> shall <action>.`

常に成り立つ要求。条件やトリガーがない。

**例**:
- 「システムは日本語UIを提供する」
- 「システムはログを記録する」

**注意**: 最もシンプルだが、条件がないため適用範囲が広くなりすぎる可能性あり。

---

### 2. State-driven（状態駆動型）

**キーワード**: While
**テンプレート**: `While <state>, the <system> shall <action>.`

ある状態が続いている間の要求。

**例**:
- 「充電中、LEDは点滅する」
- 「飛行中、高度を1秒ごとに記録する」
- 「待機モードの間、消費電力を5W以下に維持する」

---

### 3. Event-driven（イベント駆動型）

**キーワード**: When
**テンプレート**: `When <event>, the <system> shall <action>.`

特定のイベントが発生したときの要求。

**例**:
- 「ボタンが押されたとき、システムは停止する」
- 「温度センサーが異常値を検知したとき、アラートを発する」
- 「ユーザーがログインしたとき、ダッシュボードを表示する」

---

### 4. Optional（オプション機能）

**キーワード**: Where
**テンプレート**: `Where <feature>, the <system> shall <action>.`

オプション機能が有効な場合の要求。

**例**:
- 「夜間モードが有効な場合、画面の明るさを30%に下げる」
- 「GPS機能が搭載されている場合、位置情報をログに含める」
- 「プレミアムプランの場合、エクスポート機能を有効にする」

---

### 5. Unwanted（異常系・例外）

**キーワード**: If/Then
**テンプレート**: `If <unwanted condition>, then the <system> shall <action>.`

望ましくない状況への対処。

**例**:
- 「もし温度が100℃を超えたら、シャットダウンする」
- 「もし通信が途絶えたら、ローカルモードに切り替える」
- 「もしバッテリー残量が10%以下なら、自動帰還を開始する」

---

## 複合パターン

複数のパターンを組み合わせることも可能。

**State + Event**:
`While <state>, when <event>, the <system> shall <action>.`

例: 「飛行中、障害物を検知したとき、回避動作を実行する」

**State + Unwanted**:
`While <state>, if <unwanted condition>, then the <system> shall <action>.`

例: 「飛行中、もしGPS信号をロストしたら、ホバリングに移行する」

---

## 適用例

### UAV（ドローン）の要求例

```
[Ubiquitous]
システムは起動時にセルフテストを実行する。

[State-driven]
飛行中、システムは高度を100ms間隔で記録する。

[Event-driven]
帰還ボタンが押されたとき、システムは離陸地点に帰還する。

[Optional]
カメラが搭載されている場合、システムは映像をリアルタイム配信する。

[Unwanted]
もしバッテリー残量が20%以下になったら、システムは自動帰還を開始する。
```

---

## 要求チェックリスト

要求文を書いたら以下を確認:

- [ ] **主語は明確か？** - 「システム」「ユーザー」など
- [ ] **トリガー/条件は明確か？** - When/While/If で示したか
- [ ] **動作は具体的か？** - 「〇〇する」で明確に
- [ ] **曖昧な言葉を排除したか？**

### 禁止ワード

以下の曖昧な表現は避ける:

| 禁止 | 代替 |
|------|------|
| 「適切に」 | 具体的な基準を示す |
| 「速やかに」 | 「1秒以内に」など数値で |
| 「など」 | すべて列挙するか、範囲を明確に |
| 「必要に応じて」 | 条件を明示 |
| 「できるだけ」 | 具体的な目標値を |

---

## いつEARSを使うか / 使わないか

### 使うべき場面

- ユーザーの要求をヒアリングして文書化するとき
- 曖昧な要求を明確にしたいとき
- ステークホルダー間で認識を合わせたいとき

### 使わない方がいい場面

- 実装方法（How）を検討するとき
- 低レベルの技術仕様を書くとき
- すでに明確な要求を形式化し直す必要がないとき

---

## 参考資料

- [Alistair Mavin's EARS page](https://alistairmavin.com/ears/) - 公式サイト
- [IEEE Xplore - EARS Original Paper](https://ieeexplore.ieee.org/document/5328509/) - 2009年の原論文
- [QRA - When Not to Use EARS](https://qracorp.com/when-not-to-use-ears/) - 適用しない方がいい場面
- [Jama Software - Adopting EARS](https://www.jamasoftware.com/requirements-management-guide/writing-requirements/adopting-the-ears-notation-to-improve-requirements-engineering/) - 導入ガイド

---

**作成日**: 2026-02-03
**関連**: `rules/05-requirement-first.md`, `SKILL.md`
