---
name: marp-slides
description: "Marpスライド作成ガイド。プレゼンテーション、技術資料、クイックガイドのスライド作成時に使用。Use when creating slides, presentations, or visual documentation with Marp markdown."
user-invocable: true
argument-hint: [topic or content]
---

# Marpスライド作成ガイド

Marpマークダウン形式でスライドを作成するための実用的手法。

---

## スライド設計原則（MUST）

**IMPORTANT**: スライド作成時は以下の原則を必ず守ること。

### 1. 1スライド1メッセージ

- 1枚のスライドで伝えることは**1つだけ**
- 「このスライドで何を伝えたいか」をワンセンテンスで言えない → 分割する
- 情報量が多い場合は迷わず2-3枚に分ける

**理由**: 複数メッセージを1枚に詰めると、聞き手は情報を消化できなくなる。脳が処理できる要素数は6個まで（それ以上は認知負荷が500%増加）。

### 2. タイトルでメッセージを伝える

- スライドタイトル = そのスライドの結論・主張
- **悪い例**: 「現状分析」「改善案」（何の話か不明）
- **良い例**: 「梱包変更作業が最大の隠れコスト」「員数確認は対象品目を絞る」

### 3. 主語を明確にする

- 各スライドで**誰が・何が**の話かを明示する
- 「改善する」→ 誰が？ 「問題がある」→ 何の？
- タイトルか冒頭で主語を示す

### 4. 図は1つの主張に1つ

- 1枚の図に複数の概念を詰め込まない
- 全体フロー → プロセス詳細 → 問題箇所、のように段階的に見せる
- drawio等の図が複雑になったら分解する

### 5. 補足と本筋を分離する

- 本筋: スライド本文（聞きながら見る）
- 補足: Appendixに回す or 口頭で伝える
- 「パッと見て瞬時に理解できる」が基準

### 6. 読ませない、見せる

- スライドは「聞きながら補足的に見る」もの
- テキストと口頭説明は同じ認知チャネルを使う → 両方同時は認知過負荷
- 図・表・キーワードで「見せる」、詳細は口頭で「話す」

---

## 必須ヘッダー設定

```yaml
---
marp: true
theme: default
size: 16:9
paginate: true
style: |
  section {
    font-size: 18px;
    line-height: 1.4;
    padding: 40px;
    font-family: 'Yu Gothic', 'Hiragino Sans', 'Meiryo', sans-serif;
  }
  h1 {
    font-size: 28px;
    color: #2563eb;
    margin-bottom: 30px;
    text-align: center;
    border-bottom: 3px solid #2563eb;
    padding-bottom: 15px;
  }
  h2 {
    font-size: 22px;
    color: #1e40af;
    margin-bottom: 20px;
  }
---
```

**重要設定**:
- `marp: true` - Marp有効化（必須）
- `size: 16:9` - 横長スライド（推奨）
- `paginate: true` - ページ番号表示

---

## 画像埋め込み

### 成功パターン：HTMLタグ使用

```html
<img src="./images/filename.jpg" width="450" alt="説明"/>
```

### 失敗パターン：Markdown記法

```markdown
![画像](./images/filename.jpg)  <!-- サイズ調整不可 -->
```

### 推奨サイズ

| 画像タイプ | width |
|-----------|-------|
| 横長画像 | 600-800 |
| 縦長画像 | 300-450 |
| アイコン | 50-100 |
| 図表 | 700-900 |

---

## レイアウトテクニック

### 2カラムレイアウト（CSS Grid推奨）

**注意**: Marpではflexboxが機能しない場合がある。CSS Gridを使うのが確実。

**CSS定義（styleセクションに追加）**:
```css
.columns {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 40px;
  align-items: start;  /* 上揃え */
}
```

**使用例**:
```html
<div class="columns">
<div>

| 左側テーブル |
|-------------|
| 内容1 |
| 内容2 |

</div>
<div>

**右側コンテンツ**

- 項目1
- 項目2

</div>
</div>
```

### 2カラムレイアウト（flexbox版）

```html
<div class="two-column">
<div class="content-box">

### **左側コンテンツ**
内容

</div>
<div class="content-box">

### **右側コンテンツ**
内容

</div>
</div>
```

### ステータスグリッド

```html
<div class="status-grid">
<div class="status-box">
内容
</div>
<div class="status-box">
内容
</div>
</div>
```

### 強調ボックス

```html
<div class="highlight">
**重要なポイント**
詳細説明
</div>

<div class="decision-box">
**決定事項**
内容
</div>
```

---

## CSSスタイルクラス

スライドヘッダーのstyleセクションに追加:

```css
/* カラークラス */
.success { color: #10b981; font-weight: bold; }
.warning { color: #f59e0b; font-weight: bold; }
.question { color: #ef4444; font-weight: bold; }

/* レイアウト */
.two-column { display: flex; gap: 20px; }
.content-box { flex: 1; background: #f8fafc; padding: 15px; border-radius: 8px; }
.status-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
.status-box { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }

/* 強調ボックス */
.highlight { background: #fef3c7; padding: 15px; border-radius: 8px; border-left: 4px solid #f59e0b; }
.decision-box { background: #dbeafe; padding: 20px; border-radius: 8px; border-left: 5px solid #2563eb; }
.good { background: #ecfdf5; padding: 15px; border-radius: 8px; border-left: 4px solid #10b981; }
.concern { background: #fef2f2; padding: 15px; border-radius: 8px; border-left: 4px solid #ef4444; }

/* タイムライン */
.timeline { display: flex; justify-content: space-around; background: white; padding: 20px; border-radius: 8px; }
.timeline-item { text-align: center; flex: 1; }
.timeline-date { font-weight: bold; color: #2563eb; }
```

詳細: [references/css-styles.md](references/css-styles.md)

---

## Mermaid横並びレイアウト

**重要ルール**:
1. `flowchart TD` を使用
2. subgraph間の矢印は削除
3. **逆順で記述**（右端→左端の順）

```mermaid
flowchart TD
    subgraph "右端処理"
        C[処理C]
        D[出力]
        C --> D
    end

    subgraph "左端処理"
        A[入力]
        B[処理B]
        A --> B
    end
```

詳細: [references/mermaid-layout.md](references/mermaid-layout.md)

---

## スライド構成パターン

### タイトルスライド

```markdown
# プロジェクト名

## サブタイトル

**目的**: 具体的な目的
**対象**: 対象システム

**発表者**: 名前
**更新日**: 2025年8月20日
```

### 比較スライド

```html
<div class="status-grid">
<div class="good">

**良い点**
- ポイント1
- ポイント2

</div>
<div class="concern">

**懸念点**
- ポイント1
- ポイント2

</div>
</div>
```

---

## PDF出力

```bash
# 基本PDF出力
marp --pdf filename.md

# ローカル画像を含む場合
marp --pdf --allow-local-files filename.md
```

---

## 作成フロー

1. **構成設計**: スライド枚数・画像準備
2. **骨格作成**: ヘッダー設定・章立て
3. **内容作成**: テキスト・画像・レイアウト
4. **品質確認**: プレビュー・PDF出力テスト

---

## チェックリスト

- [ ] `marp: true` ヘッダー設定済み
- [ ] 画像はHTMLタグでサイズ指定
- [ ] CSSスタイルクラスを定義
- [ ] Mermaid図は逆順記述
- [ ] PDF出力で確認

---

## 追加リソース

- CSSスタイル詳細: [references/css-styles.md](references/css-styles.md)
- Mermaid横並び詳細: [references/mermaid-layout.md](references/mermaid-layout.md)
- スライドテンプレート: [assets/slide-template.md](assets/slide-template.md)
