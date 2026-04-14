---
name: diagram-design
description: "Design principles for Draw.io diagrams based on 4 design principles. Use when creating flowcharts, architecture diagrams, ER diagrams, or sequence diagrams. Draw.io図作成時のデザイン原則（近接・整列・反復・対比）。フローチャート、アーキテクチャ図、ER図、シーケンス図作成時に使用。"
---

# 図デザイン原則

## トリガー条件

以下のキーワードで自動的にこのスキルを参照：
- Draw.io XMLファイル作成依頼
- フローチャート、アーキテクチャ図、ER図、シーケンス図作成
- 「図を作って」「ダイアグラムを」「可視化して」

---

## いつ詳細ファイルを参照すべきか

### 基本的な図作成
→ **このSKILL.mdの情報だけで作成可能**（詳細ファイル不要）

### デザイン原則の詳細が必要な場合
- ユーザーが「近接/整列/反復/対比について詳しく教えて」と言った時
- デザインの具体例・失敗例が必要な時
- 適用方法で迷った時
→ 該当する `references/design-principles/0X-*.md` を参照

### Draw.io機能の詳細が必要な場合
- **VS Code拡張機能の設定・使い方**を聞かれた時
→ `references/drawio/01-vscode-extension.md`

- **ショートカット**を聞かれた時
→ `references/drawio/02-shortcuts.md`

- **整列・自動レイアウト**の使い方を聞かれた時
→ `references/drawio/03-layout-tools.md`

- **デザインの細かい設定**（角丸、矢印スタイルなど）を聞かれた時
→ `references/drawio/04-best-practices.md`

- **ER図**（テーブル表現、PK/FK、カーディナリティ、Crow's Foot記法）を作る時
→ `references/drawio/05-er-diagrams.md`

---

## なぜDraw.io XMLか

**SVGの問題**:
- Claudeが生成可能だが手動修正が困難
- 毎回Claudeに指示を出す必要がある

**Draw.io XMLの利点**:
- VS Codeで直接編集可能（Draw.io Integration拡張機能）
- ユーザーが自分で微調整できる
- `.drawio.svg`ならGitHubで画像として表示可能

→ **「最初はAIで生成、後は自分で直す」が実現できる**

---

## デザイン4原則（超概要）

### 1. 近接 (Proximity)
**原則**: 関連する要素は近く、関連しない要素は離す  
**実践**: グループ間の距離 > グループ内の距離  
**詳細**: `references/design-principles/02-proximity.md`

### 2. 整列 (Alignment)
**原則**: 見えない線で要素を揃える  
**実践**: グリッド機能を活用、整列メニューで一括整列  
**詳細**: `references/design-principles/03-alignment.md`

### 3. 反復 (Repetition)
**原則**: 同じ要素に同じスタイル  
**実践**: スタイルコピー機能（Ctrl+Shift+C/V）を活用  
**詳細**: `references/design-principles/04-repetition.md`

### 4. 対比 (Contrast)
**原則**: 重要な要素を強調（サイズ・色・太さ）  
**実践**: 1-2個だけ強調、差は1.5倍以上  
**詳細**: `references/design-principles/05-contrast.md`

---

## 認知負荷理論との統合

### コンポーネント数: 3-7個
- ワーキングメモリの限界（Miller's Law）
- 図のコンポーネントも3-7個に絞る

### 外的負荷の削減
- 色は3-4色まで
- 過度な装飾を避ける
- 明確な命名

---

## 図作成の基本フロー

1. **構成要素を3-7個に絞る**
2. **グループ化**（近接）- 関連要素を近づける
3. **整列**（見えない線）- グリッドを活用
4. **スタイル統一**（反復）- スタイルコピーで展開
5. **重要箇所を強調**（対比）- サイズ・色で差をつける
6. **色を3-4色に制限**

---

## 推奨配色パターン

### フローチャート
- **開始/終了**: `#d5e8d4` (stroke: `#82b366`)
- **処理**: `#dae8fc` (stroke: `#6c8ebf`)
- **判定**: `#fff2cc` (stroke: `#d6b656`)
- **エラー**: `#f8cecc` (stroke: `#b85450`)

### アーキテクチャ図
- **フロントエンド**: `#dae8fc`
- **バックエンド**: `#d5e8d4`
- **データベース**: `#e1d5e7`
- **外部サービス**: `#ffe6cc`

### 避けるべき
- ❌ 5色以上
- ❌ 真っ黒（#000000）のテキスト → `#222222`推奨
- ❌ 色だけで情報を伝える

**詳細**: `references/design-principles/06-color-theory.md`

---

## VS Code統合（基本）

### インストール
拡張機能: **Draw.io Integration** (作者: hediet)

### 対応ファイル形式
- `.drawio` - 標準
- `.drawio.svg` - **推奨**（GitHubで表示可能）

### ファイル形式に関する重要な注意

**`.drawio.svg`ファイルの正しい形式**:

```xml
<mxfile host="..." modified="..." agent="..." version="...">
  <diagram name="..." id="...">
    <mxGraphModel dx="..." dy="..." ...>
      <root>
        <mxCell id="0"/>
        <mxCell id="1" parent="0"/>
        <!-- 実際の図形要素（mxCell） -->
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>
```

**よくある間違い（絶対に避けること）**:

```xml
<!-- NG: SVGタグをルートにしてcontentにBase64やmxGraphModelを埋め込む -->
<svg xmlns="...">
  <defs>
    <style type="text/css">...</style>
  </defs>
  <!-- content属性に空のmxGraphModelを入れるなど -->
</svg>
```

**原因**: AIがDraw.ioファイルを「SVGとして」生成しようとしてしまう

**対策**:
1. 必ず`<mxfile>`をルート要素にする
2. `<mxCell>`で実際の図形を定義する
3. 既存の正しいDraw.ioファイルを参考にする（プロジェクト内の既存ファイルを読む）
4. 迷ったら既存の`.drawio.svg`ファイルの形式を確認してから作成する

### AIが`.drawio.svg`を直接生成できない理由（重要）

**技術的背景**:
Draw.ioで編集・保存された`.drawio.svg`ファイルは、以下の構造を持つ:

```xml
<svg xmlns="..." content="&lt;mxfile&gt;...Base64+GZIP圧縮されたXML...&lt;/mxfile&gt;">
  <!-- SVGとしての描画要素 -->
</svg>
```

`content`属性には、**GZIP圧縮 + Base64エンコード**されたmxfileデータが格納されている。
この圧縮・エンコード処理はDraw.ioアプリケーション内部で行われるため、AIが直接生成することは困難。

**エラー例**:
```
Failed to execute 'atob' on 'Window': The string to be decoded is not correctly encoded.
```
→ `content`属性のBase64データが正しくエンコードされていない場合に発生

**AIでの正しいアプローチ**:
1. **`.drawio`形式（純粋なXML）で作成する** ← 推奨
2. ユーザーがDraw.ioで開いて`.drawio.svg`としてエクスポート
3. または、VS Code拡張機能で開くと自動的に`.drawio.svg`に変換可能

**参考**:
- [draw.io desktop issue #1020](https://github.com/jgraph/drawio-desktop/issues/1020)
- [draw.io issue #2541](https://github.com/jgraph/drawio/issues/2541)

### 主要機能
- オフライン動作
- Code Link（`#クラス名`でコードにジャンプ）
- Live Share対応

**詳細**: `references/drawio/01-vscode-extension.md`

---

## Draw.io基本操作

### グリッド
- デフォルト: 10px
- Shift + ドラッグ: 直線維持
- Alt + ドラッグ: グリッド無視

### 整列
- `配置` → `整列` → 左/中央/右揃え
- `配置` → `分散` → 等間隔配置

### スタイルコピー
1. 元の要素を選択
2. Ctrl + Shift + C
3. 対象要素を選択
4. Ctrl + Shift + V

**詳細**: `references/drawio/02-shortcuts.md`, `references/drawio/03-layout-tools.md`

---

## チェックリスト

### デザイン4原則
- [ ] 関連要素がグループ化されている（近接）
- [ ] 全要素が整列している（整列）
- [ ] 同種要素のスタイルが統一されている（反復）
- [ ] 重要な要素が強調されている（対比）

### 認知負荷
- [ ] コンポーネント数が3-7個
- [ ] 色数が3-4色以内
- [ ] 過度な装飾がない

### 視線誘導
- [ ] 視線の流れが明確（左→右、上→下）
- [ ] 重要な情報が左上

**詳細**: `references/design-principles/07-visual-flow.md`

---

## よくある失敗と対処法

### 失敗1: 要素が散らばっている
**対処**: 関連要素を近づける、余白を整理

### 失敗2: 色が多すぎる
**対処**: 3-4色に絞る、同種要素は同じ色

### 失敗3: すべて同じサイズ
**対処**: 重要な要素を1.5-2倍に

### 失敗4: コンポーネントが多すぎる
**対処**: 3-7個に絞る、階層化を検討

---

## 参考資料

### デザイン原則
- `references/design-principles/01-overview.md` - 概要
- `references/design-principles/02-proximity.md` - 近接
- `references/design-principles/03-alignment.md` - 整列
- `references/design-principles/04-repetition.md` - 反復
- `references/design-principles/05-contrast.md` - 対比
- `references/design-principles/06-color-theory.md` - 色彩学
- `references/design-principles/07-visual-flow.md` - 視線誘導

### Draw.io関連
- `references/drawio/01-vscode-extension.md` - VS Code拡張
- `references/drawio/02-shortcuts.md` - ショートカット
- `references/drawio/03-layout-tools.md` - 整列・レイアウト
- `references/drawio/04-best-practices.md` - ベストプラクティス

---

**理論的根拠**: デザイン4原則、認知負荷理論  
**主要参考文献**: https://cyberships.co.jp/design-principle/