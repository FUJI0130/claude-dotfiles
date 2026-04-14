# Baseline Commands Reference

**目的**: トークン使用量測定コマンドの詳細リファレンス

---

## ccusageコマンド

### 基本コマンド

```bash
# ブロック単位の詳細（5時間ブロック表示）
npx ccusage@latest blocks --live

# 日次サマリー（モデル別内訳）
npx ccusage@latest daily --breakdown

# JSON出力（詳細分析用）
npx ccusage@latest blocks --json > result.json
npx ccusage@latest daily --json > result.json
```

### 出力フォーマット

#### blocks --live

表示内容:
- Block Start: ブロック開始時刻
- Duration: 経過時間 / 残り時間
- Models: 使用モデル
- Tokens: 使用トークン数
- %: 制限に対する割合
- Cost: コスト

重要な情報:
- **ACTIVE**: 現在のブロック
- **REMAINING**: 残りトークン
- **PROJECTED**: 現在のペースでの推定使用量

#### daily --breakdown

表示内容:
- Date: 日付
- Models: 使用モデル（モデル別内訳あり）
- Input: 入力トークン
- Output: 出力トークン
- Cache Create: キャッシュ作成トークン
- Cache Read: キャッシュ読み取りトークン
- Total Tokens: 合計トークン
- Cost (USD): コスト

---

## 環境情報収集コマンド

### VSCode Claude Codeバージョン

```bash
code --list-extensions --show-versions | grep claude
```

出力例:
```
anthropic.claude-code@2.0.61
```

### Skills状態確認

```bash
# Skillsディレクトリ一覧
ls -la ~/.claude/skills/

# Skills行数集計
wc -l ~/.claude/skills/*/SKILL.md
```

出力例:
```
  547 /home/fujita/.claude/skills/adr-management/SKILL.md
   41 /home/fujita/.claude/skills/claude-code-reference/SKILL.md
 1884 total
```

### モデル設定確認

```bash
cat ~/.claude/settings.json
```

出力例:
```json
{
  "model": "claude-sonnet-4-5-20250929"
}
```

---

## 差分計算方法

### 手動計算

**開始時の値**（例）:
```
Cache Create: 193,272
Cache Read: 316,079
Total: 509,502
```

**終了時の値**（例）:
```
Cache Create: 275,165
Cache Read: 685,415
Total: 970,557
```

**差分**:
```
Cache Create: 275,165 - 193,272 = 81,893
Cache Read: 685,415 - 316,079 = 369,336
Total: 970,557 - 509,502 = 461,055
```

### jqを使った自動計算（JSON出力の場合）

```bash
# 開始時
npx ccusage@latest daily --json | jq '.days[] | select(.date == "2026-01-14") | {cache_create: .cacheCreationInputTokens, cache_read: .cacheReadInputTokens, total: .totalTokens}' > start.json

# 終了時
npx ccusage@latest daily --json | jq '.days[] | select(.date == "2026-01-14") | {cache_create: .cacheCreationInputTokens, cache_read: .cacheReadInputTokens, total: .totalTokens}' > end.json

# 差分計算（要スクリプト）
```

---

## Warmupバグ確認コマンド

### ログ検索

```bash
# Warmupログ検索
grep -i "warmup" ~/.claude/projects/-home-fujita-workspace-uav-dev-env/*.jsonl > /tmp/warmup_check.txt

# 結果表示
cat /tmp/warmup_check.txt
wc -l /tmp/warmup_check.txt
```

### 詳細分析（Warmupバグありの場合）

```bash
# agentIdを確認
grep -oP '"agentId":"[^"]*"' /tmp/warmup_check.txt | sort | uniq -c

# cache_creation_input_tokensを確認
grep -oP '"cache_creation_input_tokens":[0-9]+' /tmp/warmup_check.txt
```

---

## プロジェクトサイズ確認コマンド

### ファイル行数集計

```bash
# Pythonファイル
find ~/workspace/uav-dev-env/uav-sim-ws -name "*.py" | xargs wc -l | tail -1

# Markdownファイル
find ~/workspace/uav-dev-env/uav-sim-ws -name "*.md" | xargs wc -l | tail -1

# 全ファイル
find ~/workspace/uav-dev-env/uav-sim-ws -type f | xargs wc -l | tail -1
```

### ファイル数集計

```bash
# Pythonファイル数
find ~/workspace/uav-dev-env/uav-sim-ws -name "*.py" | wc -l

# 全ファイル数
find ~/workspace/uav-dev-env/uav-sim-ws -type f | wc -l
```

---

## jsonlファイル分析コマンド

### 最新ファイル確認

```bash
# 最新のjsonlファイルを確認
ls -lt ~/.claude/projects/-home-fujita-workspace-uav-dev-env/*.jsonl | head -1

# 最初のcache_creationを抽出
head -500 ~/.claude/projects/-home-fujita-workspace-uav-dev-env/<最新のjsonlファイル> | grep -oP '"cache_creation_input_tokens":[0-9]+' | head -10
```

---

## 一括実行スクリプト例

### 作業開始時

```bash
#!/bin/bash
# session_start.sh

# タイムスタンプ
date "+%Y-%m-%d %H:%M:%S" > /tmp/session_start.txt
echo "Thread: [Thread番号]" >> /tmp/session_start.txt
echo "作業内容: [具体的な作業内容]" >> /tmp/session_start.txt

# 環境情報
code --list-extensions --show-versions | grep claude >> /tmp/session_start.txt
ls -la ~/.claude/skills/ >> /tmp/session_start.txt
wc -l ~/.claude/skills/*/SKILL.md >> /tmp/session_start.txt
cat ~/.claude/settings.json >> /tmp/session_start.txt

# トークン測定
npx ccusage@latest blocks --live > /tmp/session_baseline_blocks.txt
npx ccusage@latest daily --breakdown > /tmp/session_baseline_daily.txt

# 結果表示
cat /tmp/session_start.txt
cat /tmp/session_baseline_blocks.txt
cat /tmp/session_baseline_daily.txt
```

### 作業終了時

```bash
#!/bin/bash
# session_end.sh

# タイムスタンプ
date "+%Y-%m-%d %H:%M:%S" > /tmp/session_end.txt

# トークン測定
npx ccusage@latest blocks --live > /tmp/session_end_blocks.txt
npx ccusage@latest daily --breakdown > /tmp/session_end_daily.txt

# 結果表示
cat /tmp/session_end.txt
cat /tmp/session_end_blocks.txt
cat /tmp/session_end_daily.txt
```

---

## 注意事項

### ccusageのキャッシュ

- ccusageは結果をキャッシュする場合がある
- 最新の値を取得するには `--live` オプションを使用
- または `rm -rf ~/.cache/ccusage` でキャッシュクリア

### jsonlファイルの場所

プロジェクトごとに異なる:
```bash
~/.claude/projects/-home-fujita-workspace-uav-dev-env/*.jsonl
```

プロジェクトパスに応じて調整が必要

### 5時間ブロックの起点

- 最初のメッセージ送信時刻が起点
- ccusageの「Block Start」で確認可能
- 例: `2026-01-14, 12:00:00 p.m.` → 17:00にリセット