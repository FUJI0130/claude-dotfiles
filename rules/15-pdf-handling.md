# PDF取り扱いルール（常時適用）

## 必須ルール

**IMPORTANT - MUST**: PDFファイルを読む際は、以下を遵守すること。

### 1. PDFを直接Read toolで読まない

**禁止**: Read tool で .pdf ファイルを直接読む（セッションが止まる）

### 2. 抽出手順

```bash
# 1. サイズ確認
ls -lh ファイル.pdf

# 2. 目次抽出（p1-3程度）
python tools/pdf_page_extractor.py ファイル.pdf 1-3 --output 目次.md

# 3. ユーザーに確認後、必要ページのみ抽出
python tools/pdf_page_extractor.py ファイル.pdf 10-15 --output 抽出結果.md
```

### 3. 既存の抽出済みドキュメントを確認

作業前に `docs/missions/*/` や `sessions/*/` に関連ファイルがないか確認。

---

## 仕様抽出のライフサイクル

### 管理の仕組み

| 要素 | 役割 |
|------|------|
| **目次ファイル** | PDF全体のマップ |
| **抽出状態テーブル** | README.md の「PDF仕様抽出状態」セクション |
| **抽出ファイル** | docs/ に正式配置 |

### 抽出後の即時処理（必須）

1. docs/ に移動（番号付与）
2. README.md の抽出状態テーブルを ✅ 済 に更新
3. sessions/ から削除

**禁止**: 抽出だけして索引を更新しない、📝 session マークで放置（1セッション以上）

---

## 凡例

- ✅ 済: docs/に正式配置済み
- 📝 抽出済(session): sessions/に一時配置
- ❌ 未抽出: PDFから抽出していない

---

*作成: Session 156 (2026-03-13)*
*更新: Session 288 (2026-03-23) — 14-document-managementのセクション7を統合*
