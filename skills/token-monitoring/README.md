# token-monitoring Skill

**作成日**: 2026-01-14  
**目的**: トークン使用量の経過観察を定量的に記録するSkill

---

## 📁 構成

```
token-monitoring/
├── SKILL.md（150行）- メインスキル
└── references/
    ├── baseline-commands.md - 測定コマンド詳細
    └── report-template.md - レポートフォーマット・判定基準
```

**合計**: 約700行

---

## 🎯 主な機能

### 1. 作業セッションの記録

- 作業開始時のベースライン測定
- 作業終了時の再測定
- 差分計算・レポート生成

### 2. 定量的テスト手法

- Skills効果測定の正しい方法
- バージョン比較テスト手順
- 同じ作業内容での比較方法

### 3. 判定基準

- Skills効果の判定（トークン差分）
- トークン消費ペースの判定
- Cache Create増加の判定

---

## 📥 インストール方法

### 方法1: 手動配置

```bash
# ダウンロードしたファイルを配置
cp -r token-monitoring ~/.claude/skills/

# 確認
ls -la ~/.claude/skills/token-monitoring/
```

### 方法2: Git管理（推奨）

```bash
# dotfilesリポジトリに追加
cd ~/.claude
git add skills/token-monitoring/
git commit -m "Add token-monitoring skill"
git push
```

---

## 🚀 使い方

### 作業開始時（5分）

```bash
# 1. タイムスタンプ記録
date "+%Y-%m-%d %H:%M:%S" > /tmp/session_start.txt
echo "Thread: [Thread番号]" >> /tmp/session_start.txt
echo "作業内容: [具体的な作業内容]" >> /tmp/session_start.txt

# 2. 環境情報収集
code --list-extensions --show-versions | grep claude >> /tmp/session_start.txt
ls -la ~/.claude/skills/ >> /tmp/session_start.txt
wc -l ~/.claude/skills/*/SKILL.md >> /tmp/session_start.txt
cat ~/.claude/settings.json >> /tmp/session_start.txt

# 3. トークンベースライン測定
npx ccusage@latest blocks --live > /tmp/session_baseline_blocks.txt
npx ccusage@latest daily --breakdown > /tmp/session_baseline_daily.txt

# 4. 結果確認
cat /tmp/session_start.txt
cat /tmp/session_baseline_blocks.txt
cat /tmp/session_baseline_daily.txt
```

**記録すべき値**:
- Cache Create: _____ トークン
- Cache Read: _____ トークン
- Total: _____ トークン
- 5時間ブロック残り時間: _____ 時間 _____ 分

### 作業終了時（10分）

```bash
# 1. 終了時刻記録
date "+%Y-%m-%d %H:%M:%S" > /tmp/session_end.txt

# 2. トークン再測定
npx ccusage@latest blocks --live > /tmp/session_end_blocks.txt
npx ccusage@latest daily --breakdown > /tmp/session_end_daily.txt

# 3. 結果確認
cat /tmp/session_end.txt
cat /tmp/session_end_blocks.txt
cat /tmp/session_end_daily.txt
```

**差分計算**: 開始時の値と終了時の値を比較

### レポート作成

`references/report-template.md` のフォーマットを使用してレポート作成

---

## 📊 定量的テストの例

### Skills効果測定

**重要**: 作業内容を統一する

```bash
# 標準作業を定義
TEST_TASK="README.mdの最初の3行を読んで、プロジェクト名を教えてください"

# Skills無効でテスト
# 1. 新しい会話を開始
# 2. 標準作業を実行
# 3. ccusageで測定

# Skills有効でテスト
# 1. VSCode再起動
# 2. 新しい会話を開始
# 3. 全く同じ作業を実行
# 4. ccusageで測定

# 差分比較
```

詳細は `SKILL.md` の「定量的テストの方法」セクション参照

---

## ⚠️ 注意事項

### 必ず守るべきこと

- ✅ 新しい会話を開始（キャッシュリセット）
- ✅ 同じ作業内容で比較
- ✅ モデルを確認
- ✅ 測定前後を記録

### 避けるべきこと

- ❌ 作業内容が違う状態での比較
- ❌ キャッシュがリセットされていない状態でのテスト
- ❌ 推測で結論を出す

---

## 📚 参考資料

### Thread 4の教訓

- 作業内容が違うと比較不可
- キャッシュリセットが必要
- 推測せず事実のみ記録

### 関連ファイル

- `/mnt/user-data/uploads/thread04_handoff.md`
- `/mnt/user-data/uploads/thread04_investigation_results.md`
- `/mnt/user-data/uploads/thread04_test_plan.md`

---

## 🔄 更新履歴

### v1.0.0（2026-01-14）

- 初版作成
- 基本的な測定手順
- レポートフォーマット
- 判定基準

---

## 📝 ライセンス

このSkillはプロジェクト内で自由に使用・改変可能