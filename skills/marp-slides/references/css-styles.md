# Marp CSSスタイル詳細リファレンス

## 完全なスタイル定義

以下をMarpヘッダーの`style:`セクションに追加:

```css
section {
  font-size: 18px;
  line-height: 1.4;
  padding: 40px;
  font-family: 'Yu Gothic', 'Hiragino Sans', 'Meiryo', sans-serif;
}

/* 見出し */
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

h3 {
  font-size: 20px;
  color: #1e40af;
  margin-bottom: 15px;
}

/* リスト */
ul, ol {
  font-size: 16px;
  line-height: 1.5;
}

/* テーブル */
table {
  font-size: 14px;
  width: 100%;
  margin: 20px 0;
  border-collapse: collapse;
}

th, td {
  padding: 12px 8px;
  text-align: left;
  border: 1px solid #e2e8f0;
  vertical-align: top;
}

th {
  background-color: #f8fafc;
  font-weight: bold;
  color: #2563eb;
}

/* カラークラス */
.success { color: #10b981; font-weight: bold; }
.warning { color: #f59e0b; font-weight: bold; }
.question { color: #ef4444; font-weight: bold; }
.error { color: #ef4444; font-weight: bold; }

/* 2カラムレイアウト */
.two-column {
  display: flex;
  gap: 20px;
}

.content-box {
  flex: 1;
  background: #f8fafc;
  padding: 15px;
  border-radius: 8px;
  border: 1px solid #e2e8f0;
}

/* ステータスグリッド */
.status-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
  margin: 20px 0;
}

.status-box {
  background: white;
  padding: 20px;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

/* 強調ボックス */
.highlight {
  background-color: #fef3c7;
  padding: 15px;
  border-radius: 8px;
  margin: 15px 0;
  border-left: 4px solid #f59e0b;
}

.decision-box {
  background-color: #dbeafe;
  padding: 20px;
  border-radius: 8px;
  margin: 15px 0;
  border-left: 5px solid #2563eb;
}

.critical {
  background-color: #fef2f2;
  padding: 15px;
  border-radius: 8px;
  margin: 15px 0;
  border-left: 4px solid #ef4444;
}

/* 良い点・懸念点 */
.good {
  background: #ecfdf5;
  padding: 15px;
  border-radius: 8px;
  border-left: 4px solid #10b981;
}

.concern {
  background: #fef2f2;
  padding: 15px;
  border-radius: 8px;
  border-left: 4px solid #ef4444;
}

/* 比較レイアウト */
.consequences {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
  margin: 20px 0;
}

/* タイムライン */
.timeline {
  display: flex;
  justify-content: space-around;
  background: white;
  padding: 20px;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
  margin: 20px 0;
}

.timeline-item {
  text-align: center;
  flex: 1;
}

.timeline-date {
  font-weight: bold;
  color: #2563eb;
  font-size: 16px;
  margin-bottom: 5px;
}

.timeline-content {
  color: #64748b;
  font-size: 14px;
}

/* スケジュールテーブル */
.schedule-table {
  background: #f8fafc;
  padding: 15px;
  border-radius: 8px;
  margin: 15px 0;
}

/* 手順ボックス */
.step-box {
  background: #e0f2fe;
  padding: 15px;
  border-radius: 8px;
  margin: 15px 0;
  border-left: 4px solid #0284c7;
}

/* 画像コンテナ */
.image-container {
  text-align: center;
  margin: 20px 0;
}
```

---

## 使用例

### カラークラス

```html
<span class="success">✅ 成功例</span>
<span class="warning">⚠️ 警告</span>
<span class="question">❓ 疑問点</span>
```

### 比較レイアウト

```html
<div class="consequences">
<div class="good">

**良い点:**
- ポイント1
- ポイント2

</div>
<div class="concern">

**懸念点:**
- ポイント1
- ポイント2

</div>
</div>
```

### タイムライン

```html
<div class="timeline">
<div class="timeline-item">
<div class="timeline-date">6月16日</div>
<div class="timeline-content">開始</div>
</div>
<div class="timeline-item">
<div class="timeline-date">7月22日</div>
<div class="timeline-content">中間</div>
</div>
<div class="timeline-item">
<div class="timeline-date">8月6日</div>
<div class="timeline-content">完了</div>
</div>
</div>
```
