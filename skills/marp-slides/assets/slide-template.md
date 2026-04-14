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
  h3 {
    font-size: 20px;
    color: #1e40af;
    margin-bottom: 15px;
  }
  ul, ol {
    font-size: 16px;
    line-height: 1.5;
  }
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
  .success { color: #10b981; font-weight: bold; }
  .warning { color: #f59e0b; font-weight: bold; }
  .question { color: #ef4444; font-weight: bold; }
  .two-column { display: flex; gap: 20px; }
  .content-box { flex: 1; background: #f8fafc; padding: 15px; border-radius: 8px; border: 1px solid #e2e8f0; }
  .status-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin: 20px 0; }
  .status-box { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
  .highlight { background-color: #fef3c7; padding: 15px; border-radius: 8px; margin: 15px 0; border-left: 4px solid #f59e0b; }
  .decision-box { background-color: #dbeafe; padding: 20px; border-radius: 8px; margin: 15px 0; border-left: 5px solid #2563eb; }
  .good { background: #ecfdf5; padding: 15px; border-radius: 8px; border-left: 4px solid #10b981; }
  .concern { background: #fef2f2; padding: 15px; border-radius: 8px; border-left: 4px solid #ef4444; }
  .consequences { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin: 20px 0; }
  .timeline { display: flex; justify-content: space-around; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); margin: 20px 0; }
  .timeline-item { text-align: center; flex: 1; }
  .timeline-date { font-weight: bold; color: #2563eb; font-size: 16px; margin-bottom: 5px; }
  .timeline-content { color: #64748b; font-size: 14px; }
  .step-box { background: #e0f2fe; padding: 15px; border-radius: 8px; margin: 15px 0; border-left: 4px solid #0284c7; }
  .image-container { text-align: center; margin: 20px 0; }
---

# プロジェクト名

## サブタイトル・概要

**目的**: 具体的な目的
**対象**: 対象システム・ユーザー

**発表者**: 名前
**更新日**: 2025年XX月XX日

---

# 背景・コンテキスト

## 現状の課題

<div class="highlight">

**重要**: 課題の要点を記載

</div>

- 課題1
- 課題2
- 課題3

---

# 提案・決定事項

<div class="decision-box">

## 決定内容

具体的な決定事項を記載

</div>

---

# メリット・デメリット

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

---

# アクションアイテム

| 担当者 | アクション | 期限 |
|--------|------------|------|
| XXX | タスク1 | MM/DD |
| YYY | タスク2 | MM/DD |

---

# まとめ

<div class="status-grid">

<div class="status-box">

## 成果

- <span class="success">✅ 達成項目1</span>
- <span class="success">✅ 達成項目2</span>

</div>

<div class="status-box">

## 次のステップ

- <span class="warning">⚠️ 継続項目1</span>
- <span class="warning">⚠️ 継続項目2</span>

</div>

</div>

---

*作成日: 2025-XX-XX*
*作成者: 名前*
