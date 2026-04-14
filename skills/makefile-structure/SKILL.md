# Makefile構成スキル

Makefile作成・編集時に参照するスキル。

---

## 基本構成

```
project/
├── Makefile              # ルートMakefile（インクルード + ヘルプ）
└── makefiles/            # 用途別の.mkファイル
    ├── backend.mk
    ├── frontend.mk
    ├── dev.mk
    ├── api.mk
    └── docker.mk
```

---

## ルートMakefile

```makefile
include makefiles/*.mk

.PHONY: help
help:
	@echo "========================================"
	@echo "  プロジェクト名"
	@echo "========================================"
	@echo ""
	@echo "【カテゴリ】"
	@echo "  make target    説明"
```

---

## ファイル分割の基準

| ファイル | 内容 |
|----------|------|
| `backend.mk` | バックエンド起動、テスト、ビルド |
| `frontend.mk` | フロントエンド起動、ビルド |
| `dev.mk` | 全体起動/停止、クリーン |
| `api.mk` | curl等でのAPI呼び出し（デバッグ用） |
| `docker.mk` | Docker/docker-compose操作 |

---

## 命名規則

ターゲット名: `{カテゴリ}-{操作}`
- `backend-up`, `backend-down`, `backend-logs`
- `frontend-dev`, `frontend-build`

短縮ターゲット（dev.mkで定義）: `dev`, `test`, `build`, `clean`

---

## 必須要素

1. **.PHONY宣言**: 各.mkファイルの先頭で宣言
2. **ヘルプ表示**: ルートMakefileの`help`ターゲット
3. **変数定義**: 共通値は変数化

---

## 参考実装

- プロジェクトルートの Makefile を参照

---

## 禁止

- 1つの巨大なMakefileに全てを書くこと
- 用途の異なるターゲットを同じ.mkファイルに混在させること
- .PHONYを省略すること
