---
name: designing-under-uncertainty
description: "不完全情報・曖昧な要件下での設計アプローチ。Tracer Bullet、LRM、Assumption Mapping等の方法論と著名人の知見。新規設計で情報が揃っていない時、プロト先行で進める時に使用。"
---

# 不完全情報下での設計アプローチ

## 概要

不確実性・曖昧な要件がある状態でシステム設計を進めるための方法論集。

**核心**: 事前に完全な設計を目指すのではなく、小さく試してフィードバックを得て修正するサイクルを回す。

---

## 著名人たちの共通見解

**全員が「不完全な情報のまま設計を進めること」を前提として受け入れている。**

| 人物 | キーメッセージ | 出典 |
|------|--------------|------|
| Kent Beck | 変化を抱擁せよ。変更を容易にしてから変更せよ | *XP Explained: Embrace Change* (1999) |
| Ward Cunningham | 理解の不完全さを自覚し、深まったら書き直せ（技術的負債の本来の意味） | OOPSLA 1992, "Debt Metaphor" (YouTube, 2009) |
| Martin Fowler | 進化的設計はリファクタリングとテストで成立する | "Is Design Dead?" (2000), *Refactoring* (1999) |
| Thomas & Hunt | 薄く全レイヤーを貫通させて検証せよ（Tracer Bullet） | *The Pragmatic Programmer* (1999) |
| Eric Evans | モデルは知識の蒸留。繰り返しの中で"Breakthrough"が起きる | *Domain-Driven Design* (2003) Ch.8 |
| Alistair Cockburn | 骨格を歩かせてアーキテクチャを検証せよ | *Crystal Clear* (2004) |
| Poppendieck夫妻 | 判断は最後の責任ある瞬間（LRM）まで遅延させよ | *Lean Software Development* (2003) |
| Jim Highsmith | 「計画」ではなく「推測」と認めよ | *Adaptive Software Development* (2000) |
| Dave Snowden | 複雑系では実験で学べ（Probe → Sense → Respond） | HBR "A Leader's Framework for Decision Making" (2007) |
| 和田卓人 | 質とスピードは両立する。テストで不安を自信に変える | 講演「質とスピード」、訳書 *テスト駆動開発* (2017) |

---

## 方法論カタログ

### 1. Tracer Bullet（トレーサーバレット）

**出典**: Thomas & Hunt, *The Pragmatic Programmer* (1999)

**いつ使うか**: 要件が不明瞭だが、システムの骨格を早期に検証したい時

**やること**:
- UI → ビジネスロジック → DBを貫通する最小のEnd-to-End実装を**本番品質**で作る
- プロトタイプとの違い: Tracer Bulletは**捨てないコード**。プロトタイプは捨てる前提

**長所**: 統合問題の早期発見、動くもので関係者と認識合わせ
**短所**: 最初の1本を通すのに時間がかかる場合がある

---

### 2. Walking Skeleton（ウォーキングスケルトン）

**出典**: Alistair Cockburn, *Crystal Clear* (2004)

**いつ使うか**: 新規プロジェクト立ち上げ時、技術スタックに不確実性がある時

**やること**:
- 全主要コンポーネントを接続した「骨格だけ」のEnd-to-End実装を最初に作る
- 最終アーキテクチャでなくてもよい。「動くことの証明」が目的
- CI/CDもこの段階で構築

**Tracer Bulletとの違い**: Walking Skeletonはアーキテクチャ検証が主目的。Tracer Bulletは機能の薄い実装が主目的

---

### 3. Assumption Mapping（仮定マッピング）

**出典**: Jeff Gothelf & Josh Seiden, *Lean UX* (2013)

**いつ使うか**: どの前提から検証すべきか分からない時

**やること**:
1. 前提（仮定）を洗い出す
2. 2軸マトリクスにプロット: **リスクの大きさ** × **理解度の低さ**
3. 「リスク高 × 理解度低」から優先的にMVP/実験で検証

**既に使っている例**: プロジェクトの確度マップ（A/B/C/D）は実質的にAssumption Mapping

---

### 4. Last Responsible Moment（LRM / 最終責任時点）

**出典**: Poppendieck夫妻, *Lean Software Development* (2003)

**いつ使うか**: 変更コストが高い判断だが、十分な情報がない時

**やること**:
- 各設計判断の「最終期限」を明示する
- 期限までは**オプションを閉じない設計**にする（抽象化、インターフェース分離）
- 先延ばし（procrastination）との違い: LRMは**情報収集を伴う**

**判断基準**: 「その決定を下さないことのコスト」が「下すことのコスト」を上回る瞬間に決める

---

### 5. Hypothesis-Driven Development（仮説駆動開発）

**出典**: ThoughtWorks, Lean Startup (Eric Ries)の影響

**いつ使うか**: ユーザーが本当に求めるものが不明な時

**やること**:
1. 仮説を定義: 「Xを実装すれば、Yが起こるはず」
2. 検証基準を設定
3. 最小限の実験（MVP）を実施
4. 結果に基づいてロールアウトまたはロールバック

---

### 6. Spike（スパイク）

**出典**: XP (Kent Beck)

**いつ使うか**: 見積もりできないほど不確実性が高い時

**やること**:
- 1つの明確な問い（質問）を定義する
- タイムボックスを設定（通常1-2日）
- 成果は「知識」であり「コード」ではない（コードは捨ててよい）
- 結果を元に設計判断を行う

---

### 7. Cynefin Framework（クネビンフレームワーク）

**出典**: Dave Snowden, HBR (2007)

**いつ使うか**: 問題のアプローチ自体を判断する時（メタフレームワーク）

| ドメイン | 特徴 | 対処法 |
|---------|------|--------|
| Clear | 因果関係が明白 | ベストプラクティス適用 |
| Complicated | 分析すれば分かる | 専門家が分析 |
| **Complex** | やってみないと分からない | **Probe → Sense → Respond** |
| Chaotic | 因果関係なし | まず行動して安定化 |

**ソフトウェア新規開発の多くはComplex領域** → 「正しい計画を立てる」より「安全に失敗できる実験」を設計する

---

### 8. Emergent Design（創発的設計）

**出典**: XP/TDDコミュニティ (Kent Beck, Martin Fowler)

**いつ使うか**: 要件が段階的にしか分からない時

**やること**:
- TDD（Red-Green-Refactor）で1歩ずつ進む
- YAGNI: 今必要でない機能・抽象化は作らない
- 継続的リファクタリングで設計を後から改善

**前提条件**: テスト + リファクタリングスキルがないと成立しない（Fowler "Is Design Dead?" 2000）

---

### 9. Set-Based Concurrent Engineering（SBCE）

**出典**: Allen Ward, トヨタ生産方式の研究 (1990年代)

**いつ使うか**: 技術選定で複数の選択肢があり、情報不足で絞れない時

**やること**:
- 複数の設計案を並行して探索（Spike等で）
- 劣っていると証明されたものだけを段階的に排除
- 最終的に1案に収束

---

### 10. Speculate-Collaborate-Learn（推測-協働-学習）

**出典**: Jim Highsmith, *Adaptive Software Development* (2000)

**考え方**:
- 「計画」を「推測」と呼ぶことで、間違いを前提とする心構えを作る
- 推測が外れた時に素早く学習・修正できるサイクルを組み込む

---

## 使い分けガイド

### 状況別の推奨アプローチ

| 状況 | 推奨 | 理由 |
|------|------|------|
| 出力は分かるが入力が曖昧 | Tracer Bullet + LRM | 出力から逆算して薄く通す。入力の詳細は後で |
| 何を作るべきか自体が不明 | Assumption Mapping + Spike | 前提を洗い出し、最もリスクが高いものから検証 |
| 技術選定で迷っている | Spike + SBCE | タイムボックス付きで複数案を探索 |
| ステークホルダーの承認が必要 | HDD + プロト先行 | 「動くもの」で見せて判断を仰ぐ |
| 長期運用のシステム | Evolutionary Architecture | Fitness Functionでアーキテクチャ品質を維持 |

### 組み合わせパターン: 「出力確定・入力曖昧」型

```
1. Assumption Mapping — 何が分かっていて何が曖昧かを可視化（確度A/B/C/D）
2. LRM — 曖昧な部分の判断期限を明示。プロト後に決めていい判断は遅延
3. Tracer Bullet — 確度Aの部分だけで全レイヤーを薄く貫通
4. HDD — プロトを見せてフィードバック。仮説を検証
5. Emergent Design — フィードバックを受けてリファクタリングで進化
```

---

## Ward Cunninghamの「技術的負債」の正しい理解

**よくある誤解**: 技術的負債 = 汚いコード、手抜き
**本来の意味**: **ドメインに対する理解が不完全なまま書いたコードと、後に得た深い理解とのギャップ**

> "... you would rush software out the door and then learn what you really should have done,
> and then go back and do it." — Ward Cunningham, 2009

- **意図的な負債**: 今の理解で最善のコードを書き、理解が深まったら書き直す → OK
- **無自覚な負債**: 汚いコードを「とりあえず」で放置する → NG

---

*作成: Session 332 (2026-03-30)*
*出典: Web調査（14方法論 + 10著名人の知見を統合）*
