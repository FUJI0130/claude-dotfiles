---
name: panda3d-source-verification
description: "Panda3D source code verification to prevent speculation. Use when investigating Panda3D internals like CollisionTraverser, ShowBase, or other classes. Panda3D内部実装の調査で推測を防ぐ検証スキル。CollisionTraverser, ShowBase等の内部動作を調査する時に使用。"
---

# Panda3D Source Verification Skill

**Version**: 1.1
**作成日**: 2026-01-14
**更新日**: 2026-01-15
**目的**: Panda3D内部実装の調査で推測を防ぎ、実際のソースコードに基づく分析を強制する

---

## トリガー条件

以下の場合にこのスキルを適用:

1. **Panda3D の内部実装**を調査する必要がある時
2. **CollisionTraverser, ShowBase, その他Panda3Dのクラス**の動作を説明する時
3. **「どう動いているか」**を分析する必要がある時
4. ドキュメントだけでは不十分で、**実装の詳細**が必要な時

---

## 必須ルール

### ❌ 絶対に禁止

1. **「実装推定」を書くこと**
   - 例: "実装推定 (C++ソースコードに基づく)"
   - これは推測と事実の境界を曖昧にする

2. **web_search だけで実装を説明すること**
   - 公式ドキュメントは「何をするか」は書いてある
   - 「どう実装されているか」は書いていない

3. **「たぶん〜」「おそらく〜」で実装を説明すること**

---

### ✅ 必須行動

#### Step 1: web_search で確認

```
1. 公式ドキュメントで基本動作を確認
2. GitHub で該当ファイルの存在を確認
3. コード断片（プレビュー）で概要を把握
```

**ここまでで分かること**:
- クラスの目的
- メソッドの名前
- 基本的な使い方

**分からないこと**:
- 実際の処理フロー
- ループ構造
- 内部の最適化

---

#### Step 2: ソースコードが必要か判断

**以下の場合、ソースコードが必要**:
- [ ] 処理の順序を説明する必要がある
- [ ] ループや再帰の実装を知る必要がある
- [ ] パフォーマンスのボトルネックを特定する必要がある
- [ ] 「なぜ遅いのか」を説明する必要がある

**ソースコード不要**:
- [ ] 使い方だけ説明すればいい
- [ ] 公式ドキュメントで十分
- [ ] 概念的な説明でOK

---

#### Step 3: ユーザーにソースコード提供を依頼

**依頼テンプレート**:

```
申し訳ございません。正確な分析のため、実際のソースコードが必要です。

以下のファイルを提供いただけますか？

# 方法1: wget (推奨)
wget https://raw.githubusercontent.com/panda3d/panda3d/master/panda/src/collide/collisionTraverser.cxx

# 方法2: SimPC/DD-0004 で確認
# Panda3D がインストールされている場合、以下で確認できる可能性があります
find /usr -name "collisionTraverser.cxx" 2>/dev/null

提供いただいたソースコードに基づいて、正確な分析を行います。
```

---

#### Step 4: ソースコード入手後の分析

**実際のコードを引用して説明**:

```markdown
## traverse() の実際の実装

**ソースコード** (collisionTraverser.cxx 256-270行):
```cpp
void CollisionTraverser::traverse(const NodePath &root) {
  // 実際のコード
}
```

**説明**: このコードから分かること...
```

**重要**:
- 行番号を明記
- 実際のコードを引用
- 「推定」「たぶん」を使わない

---

## 今回の失敗例（Thread 84）

### ❌ やってしまったこと

```markdown
## 実装推定 (C++ソースコードに基づく)

void CollisionTraverser::traverse(const NodePath &root) {
  // 各 collider について
  for (auto &collider : _ordered_colliders) {
    traverse_recursive(root, collider);
  }
}
```

**問題点**:
1. 「実装推定」という言葉で曖昧にした
2. 実際のコードを見ていないのに書いた
3. ユーザーが「これは推測か事実か」分からなくなった

---

### ✅ 正しい対応

```markdown
## traverse() の動作について

**公式ドキュメントから分かること**:
- ルートから開始してシーングラフを走査
- 全colliderを処理
- CollisionHandlerにコールバック

**分からないこと**:
- 実際の処理順序
- 内部のループ構造
- 最適化の有無

**次のアクション**:
実際のソースコードを確認する必要があります。
以下のファイルを提供いただけますか？
```

---

## チェックリスト

Panda3D の実装を説明する前に:

- [ ] 公式ドキュメントで基本動作を確認した
- [ ] web_search で GitHub を確認した
- [ ] 実際のソースコードを入手した（または入手を依頼した）
- [ ] 「実装推定」「たぶん」「おそらく」を使っていない
- [ ] 実際のコードを引用している（行番号付き）

---

## 例外

以下の場合は、このスキルは不要:

1. **使い方の説明のみ**
   - 例: "CollisionTraverser の使い方"
   - 公式ドキュメントで十分

2. **概念的な説明**
   - 例: "衝突判定の仕組み"
   - 一般論でOK

3. **Panda3D 以外のライブラリ**
   - このスキルは Panda3D 専用

---

## 関連リファレンス

### CollisionTraverser の詳細調査結果（Thread 84-85）

以下のファイルに正確な実装分析が記載されています:

#### 1. collision-traverser-overview.md
- **内容**: CollisionTraverserの技術概要
- **含まれる情報**:
  - 実際のソースコード（行番号付き）
  - traverse()の処理フロー
  - prepare_colliders_*()の実装
  - r_traverse_*()の再帰的走査
  - compare_collider_to_*()の衝突判定
  - 時間計算量分析
  - BVH（バウンディングボリューム階層）の動作
  - lidar_core.pyのボトルネック分析
  - 最適化案（バッチtraverse、地形簡略化、Bullet Physics移行）

**使い方**:
- CollisionTraverserの内部動作を説明する時に参照
- パフォーマンス問題を議論する時に参照
- 「推測」ではなく「ソースコードに基づく事実」を示す

#### 2. collision-traverser-class-diagram.drawio
- **内容**: クラス図（Draw.io形式）
- **含まれる情報**:
  - CollisionTraverser中心のクラス関係
  - CollisionLevelStateSingle/Double/Quad
  - CollisionNode, CollisionHandler, CollisionEntry
  - CollisionSolid, CollisionRay
  - GeomNode, PandaNode
  - 各クラスの主要メソッド

**使い方**:
- クラス設計を説明する時に参照
- 新しいコードを書く時の設計参考
- ADR作成時の構造理解

#### 3. collision-traverser-sequence-diagram.drawio
- **内容**: シーケンス図（Draw.io形式）
- **含まれる情報**:
  - traverse()の呼び出しフロー
  - prepare_colliders_single() → r_traverse_single()の流れ
  - apply_transform()によるBVHカリング
  - contains()によるバウンディングボリュームテスト
  - test_intersection()による詳細衝突判定
  - 再帰的な子ノード処理

**使い方**:
- メソッド呼び出しの順序を説明する時に参照
- デバッグ時の処理フロー確認
- パフォーマンス問題の原因特定

---

### リファレンスの活用方法

**CollisionTraverserについて質問された時**:

1. **基本的な使い方** → 公式ドキュメント（web_search）
2. **内部動作の詳細** → collision-traverser-overview.md
3. **クラス構造** → collision-traverser-class-diagram.drawio
4. **処理フロー** → collision-traverser-sequence-diagram.drawio

**例**:
```
User: "CollisionTraverserってどう動いてるの？"

Claude: "collision-traverser-overview.mdに詳細な分析があります。
要点をまとめると:
1. traverse()で全colliderをバッチ処理（ソースコード256-331行）
2. prepare_colliders_single()で最大32個のcolliderを登録（490-565行）
3. r_traverse_single()でシーングラフを1回だけDFS走査（643-704行）

詳しい処理フローはcollision-traverser-sequence-diagram.drawioを参照してください。"
```

---

## まとめ

**原則**: 
- 分からないことは「分からない」と言う
- 推測で書かない
- 実際のコードに基づいて分析
- **既に調査済みの場合は、リファレンスを参照**

**Thread 84-85 の教訓**:
- 「実装推定」は絶対に書かない
- ユーザーに正直に依頼する
- 推測と事実を混ぜない
- **一度調査したら、次回は文書を参照**

**新しいルール（v1.1）**:
- CollisionTraverserについては、まず関連リファレンスを確認
- 新しいクラスの調査時も、同様のプロセスを踏む
- 調査結果は必ず文書化して次回に活用

---

**作成日**: 2026-01-14  
**更新日**: 2026-01-15 (v1.1: CollisionTraverserリファレンス追加)  
**適用開始**: Thread 85以降  
**関連**: workplace_prompt_v2.1 Rule 1（推測の禁止）