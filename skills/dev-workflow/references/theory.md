# 認知負荷理論の背景

**用途**: 理論的背景を知りたい人向け  
**読了時間**: 10-15分

---

## 認知負荷理論とは

### 概要

**開発者**: John Sweller（1980年代後半）

**核心概念**:
> 「ワーキングメモリには厳格な容量制限がある。複雑すぎる情報は処理できない。しかし、全体構造（スキーマ）を先に作ると、詳細を学ぶのが楽になる」

### ワーキングメモリの限界

**Miller's Law (1956)**:
- 人間は7±2個の情報を保持できる
- Miller, G. A. (1956). "The magical number seven, plus or minus two"

**Cowan's研究 (2001)**:
- 実際の数は4つに近い
- Cowan, N. (2001). "The magical number 4 in short-term memory"

**示唆**:
- コンポーネント数は3-7個が適切
- 機能は3-5個に絞る
- チェックリストは短く

---

## 3種類の認知負荷

### 1. Intrinsic Load（本質的負荷）

**定義**: ドメインの複雑さ

**特徴**:
- 変更できない
- 例：銀行システムは本質的に複雑

**対処法**:
- 段階的に学ぶ
- 前提知識を確認
- 一度に扱う情報を制限

---

### 2. Extraneous Load（外的負荷）★削減可能★

**定義**: 情報の提示方法による負荷

**原因**:
- 過度な抽象化
- 不適切な命名
- 散らかったコード
- 一貫性のないパターン

**対処法**:
- シンプルに保つ（KISS）
- 明確な命名
- 論理的な構成
- **必要最小限の抽象化**

**重要**:
> 「正しい原則（DRY、デザインパターン）も過度に適用すると害になる」

**出典**: GitHub - zakirullin/cognitive-load

---

### 3. Germane Load（本質的学習負荷）

**定義**: スキーマ構築に必要な生産的な努力

**方法**:
- Extraneous Loadを減らす
- 学習に集中できる環境
- 全体構造を先に理解

---

## スキーマ理論

### スキーマとは

**定義**: 知識の構造化された表現

**効果**:
> 「全体構造（スキーマ）を先に作ると、詳細を学ぶのが楽になる」

### 事前知識の活性化

**研究結果** (Marzano et al., 2000):
- 事前知識の活性化は学習成果を向上
- 効果量: 0.59（中〜大）

**示唆**:
- 全体構造図の重要性
- 「森を見てから木を見る」

---

## ソフトウェア工学への適用

### 要件定義での認知負荷

**重要な指摘** (Stephen Owens):
> 「アーキテクトはソフトウェアシステムの要件を理解し、適切なアーキテクチャを設計する必要がある。しかし、要件が複雑すぎたり不明確だと、アーキテクトは情報を処理して適切な判断を下すのに苦労する」

**つまり**:
```
要件が複雑
  ↓
認知負荷が高い
  ↓
判断ミス
  ↓
悪いアーキテクチャ
```

**対処法**:
- 要件を小さく分解
- スコープをシンプルに
- 段階的アプローチ

---

### 視覚化の効果

**研究結果**:
> 「視覚的表現は認知負荷を大幅に削減する」

**示唆**:
- 全体構造図を描く
- データフロー図を描く
- UML、フロー図の活用

**出典**: 
- The Intricacies of Cognitive Load in Software Engineering (Dennis Henry)

---

### 過度な抽象化の害

**問題点**:
- DRY原則の過度な適用
- 不要なデザインパターン
- 「将来のため」の機能

**対処法**:
- YAGNI原則（You Aren't Gonna Need It）
- 必要最小限の抽象化
- 今必要なことだけ

**出典**:
- GitHub - zakirullin/cognitive-load
- Cognitive Load: Reducing Mental Overhead in Software Design

---

## このフレームワークの理論的根拠

### v3.0の設計判断

**1. ファイル数を4個に削減**
- 根拠: ワーキングメモリの限界（Miller's Law, Cowan）
- 効果: 認知負荷の削減

**2. 要件定義を最重要視**
- 根拠: 要件での認知負荷が全体に影響（Stephen Owens）
- 効果: 後続フェーズの成功

**3. 全体構造を先に示す**
- 根拠: スキーマ理論、事前知識の活性化
- 効果: 詳細を学びやすくなる

**4. 機能を3-5個に絞る**
- 根拠: ワーキングメモリの限界
- 効果: 優先順位が明確

**5. 過度な文書化を避ける**
- 根拠: Extraneous Loadの削減
- 効果: 本質に集中

**6. 段階的アプローチ（MVP思考）**
- 根拠: リーン・スタートアップ
- 効果: フィードバックループ

---

## 主要参考文献

### 認知負荷理論の基礎

1. **Cognitive Load Theory - Wikipedia**
   - https://en.wikipedia.org/wiki/Cognitive_load
   - 概要: 認知負荷理論の基礎

2. **Cognitive Load Theory (MCW Education)**
   - https://www.mcw.edu/-/media/MCW/Education/Academic-Affairs/OEI/Faculty-Quick-Guides/Cognitive-Load-Theory.pdf
   - 概要: スキーマ理論、教育への適用

---

### ソフトウェア工学への適用

3. **GitHub - zakirullin/cognitive-load** ★必読★
   - https://github.com/zakirullin/cognitive-load
   - 概要: ソフトウェア開発における認知負荷
   - 重要な指摘: 過度な抽象化の害、DRY原則の過度な適用

4. **Software Architecture and Cognitive Load (Stephen Owens)** ★必読★
   - https://www.linkedin.com/pulse/software-architecture-cognitive-load-stephen-owens-cissp-
   - 概要: 要件定義での認知負荷管理
   - 重要な指摘: 要件が複雑だとアーキテクチャ全体に影響

5. **The Cognitive Load Theory in Software Development**
   - https://thevaluable.dev/cognitive-load-theory-software-developer/
   - 概要: 開発者向けの認知負荷理論、スキーマの重要性

6. **The Intricacies of Cognitive Load in Software Engineering**
   - https://www.linkedin.com/pulse/intricacies-cognitive-load-software-engineering-dennis-henry-ddhre
   - 概要: 視覚化の重要性、UML・フロー図の効果

7. **Cognitive Load: Reducing Mental Overhead in Software Design**
   - https://www.thecoder.cafe/p/cognitive-load
   - 概要: 3つの認知負荷（Intrinsic, Extraneous, Germane）

---

### 設計の基礎

8. **Clean Code** / Robert C. Martin
   - 概要: 読みやすいコードの書き方
   - 関連: Extraneous Loadを減らす

9. **リファクタリング（第2版）** / Martin Fowler
   - 概要: コードの改善手法
   - 関連: 段階的な改善

10. **Clean Architecture** / Robert C. Martin
    - 概要: アーキテクチャの原則
    - 関連: コンポーネント分割

---

### アジャイル・MVP思考

11. **リーン・スタートアップ** / Eric Ries
    - 概要: MVP（実用最小限の製品）の考え方
    - 関連: スコープの段階的アプローチ

12. **エクストリームプログラミング** / Kent Beck
    - 概要: XPの原則と実践
    - 関連: YAGNI原則

---

## 学習パス

### 初心者（0-6ヶ月）

1. このフレームワーク（v3.0）を読む
2. Clean Code を読む
3. リファクタリングを読む
4. 小さなプロジェクトで実践

### 中級者（6ヶ月-2年）

1. Clean Architecture を読む
2. リーン・スタートアップを読む
3. 認知負荷理論の論文を読む（文献4, 5）
4. 中規模プロジェクトで実践

### 上級者（2年以上）

1. 認知負荷理論の学術論文を読む
2. 自分のフレームワークを作る
3. チームに展開する

---

## まとめ

### 認知負荷理論の核心

**3つの原則**:
1. ワーキングメモリには限界がある（3-7個）
2. 外的負荷は削減できる（KISS、明確な命名）
3. 全体構造を先に作る（スキーマ構築）

### ソフトウェア開発への応用

**要件定義**:
- スコープをシンプルに（3-5機能）
- 全体構造を先に描く
- 段階的アプローチ

**設計**:
- コンポーネントは3-7個
- 過度な抽象化を避ける
- 必要最小限の設計

**実装**:
- 明確な命名
- 読みやすいコード
- 一貫したパターン

---

## 免責事項

- このフレームワークは「正解」ではなく「出発点」
- 認知負荷理論は学習科学の一つの視点
- プロジェクトに応じてカスタマイズ推奨

---

## 判断フレームワーク

### モジュール化のタイミング

```
ファイルが100行超過
OR クラスが3つ以上の責任
OR 名前に「と」「および」が含まれる
  ↓
分割を検討
```

### リファクタリングのタイミング

```
同じコードを3回書いた
OR 理解に5分以上かかる
OR 変更が怖い
  ↓
リファクタリング
```

### プロトタイプ作成のタイミング

```
技術的に不確実
AND 失敗時のリスクが高い
AND プロトタイプで検証可能
  ↓
プロトタイプ作成
```

---

**作成日**: 2026年1月13日
**更新日**: 2026年2月25日（SKILL.mdから判断フレームワークを移動）  
**理論的根拠**: 認知負荷理論（John Sweller, 1988）  
**参照**: ../SKILL.md, requirements-phase.md, design-checklist.md