---
name: token-monitoring
description: "Token usage monitoring and analysis for Claude Code sessions. Use when tracking token consumption patterns or measuring configuration effects. Claude Codeセッションのトークン使用量モニタリング。トークン消費パターンの分析、設定変更の効果測定時に使用。"
disable-model-invocation: true
---

# Token Monitoring Skill

**目的**: トークン使用量の経過観察を定量的に記録し、作業効率の分析を可能にする

**適用場面**:
- Claude Codeでの作業セッション開始時・終了時
- トークン消費パターンの分析が必要な時
- 設定変更（Skills有効化/無効化等）の効果測定時

---

## 作業開始時の手順（5分）

### 1. タイムスタンプ記録

```bash
# 作業開始時刻を記録
date "+%Y-%m-%d %H:%M:%S" > /tmp/session_start.txt
echo "Thread: [Thread番号]" >> /tmp/session_start.txt
echo "作業内容: [具体的な作業内容]" >> /tmp/session_start.txt
```

### 2. 環境情報収集

```bash
# VSCode Claude Codeバージョン
code --list-extensions --show-versions | grep claude >> /tmp/session_start.txt

# Skills状態確認
ls -la ~/.claude/skills/ >> /tmp/session_start.txt
wc -l ~/.claude/skills/*/SKILL.md >> /tmp/session_start.txt

# モデル設定確認
cat ~/.claude/settings.json >> /tmp/session_start.txt
```

### 3. トークンベースライン測定

```bash
# ブロック単位の詳細（現在の5時間ブロック情報）
npx ccusage@latest blocks --live > /tmp/session_baseline_blocks.txt

# 日次サマリー（本日の累計）
npx ccusage@latest daily --breakdown > /tmp/session_baseline_daily.txt

# 結果表示
cat /tmp/session_start.txt
cat /tmp/session_baseline_blocks.txt
cat /tmp/session_baseline_daily.txt
```

### 4. ベースライン値の記録

以下の値をメモ（作業終了時の差分計算に使用）:
- **Cache Create**: _____ トークン
- **Cache Read**: _____ トークン
- **Total**: _____ トークン
- **5時間ブロック残り時間**: _____ 時間 _____ 分

---

## 作業中の記録

### 実施内容のログ

以下をメモまたはファイルに記録:
- 実施したコマンド（重要なもののみ）
- ファイル作成・編集内容
- 発見事項・気づき
- エラーや問題点

### 5時間ブロック残り時間の確認

作業中に残り時間を確認する場合:
```bash
npx ccusage@latest blocks --live | grep "remaining"
```

---

## 作業終了時の手順（10分）

### 1. 終了時刻の記録

```bash
date "+%Y-%m-%d %H:%M:%S" > /tmp/session_end.txt
```

### 2. トークン再測定

```bash
# ブロック単位の詳細
npx ccusage@latest blocks --live > /tmp/session_end_blocks.txt

# 日次サマリー
npx ccusage@latest daily --breakdown > /tmp/session_end_daily.txt
```

### 3. 差分計算

開始時と終了時の値を比較:

| 項目 | 開始時 | 終了時 | 差分 |
|------|-------|-------|------|
| Cache Create | _____ | _____ | _____ |
| Cache Read | _____ | _____ | _____ |
| Total | _____ | _____ | _____ |

### 4. レポート生成

`references/report-template.md` のフォーマットに従ってレポート作成

---

## 定量的テストの方法

### Skills効果測定（正しい方法）

**重要**: 作業内容が違うと比較できない

1. **標準作業を定義**（例）:
   ```
   "README.mdの最初の3行を読んで、プロジェクト名を教えてください"
   ```

2. **Skills無効でテスト**:
   - 新しい会話を開始（重要）
   - 標準作業を実行
   - ccusageで測定

3. **Skills有効でテスト**:
   - VSCode再起動
   - 新しい会話を開始（重要）
   - **全く同じ作業を実行**
   - ccusageで測定

4. **比較**:
   - Cache Create差分を計算
   - 判定基準: `references/report-template.md` 参照

---

## 参考資料

### 測定コマンド詳細
詳細は `references/baseline-commands.md` を参照

### レポートフォーマット
詳細は `references/report-template.md` を参照

---

## 重要な原則

### データ駆動の判断

- ✅ 測定してから判断する
- ✅ 同じ条件で比較する
- ✅ 事実と推測を分ける
- ❌ 推測で結論を出さない

### テストの条件

- ✅ 新しい会話を開始（キャッシュリセット）
- ✅ モデルを確認（Sonnet 4.5等）
- ✅ 作業内容を統一
- ✅ 測定前後を記録

### 比較不可能なパターン（避ける）

- ❌ 作業内容が違う状態での比較
- ❌ キャッシュがリセットされていない
- ❌ 時間帯が違う（5時間ブロックが違う）
- ❌ モデルが違う

---

## 5時間ブロック制限について

### 制限の仕組み

- **起点**: 最初のメッセージ送信時刻
- **リセット**: 5時間後
- **例**: 14:05開始 → 19:05リセット

### 残り時間の確認

```bash
npx ccusage@latest blocks --live | grep "remaining"
```

### 週間制限

- Max 5xプラン: Sonnet 4で140-280時間
- 5時間リセットが来ても週間制限到達時は利用不可

---

## よくある失敗パターン

### 失敗1: 作業内容が違う状態での比較

**NG例**:
```
テスト1: ファイル読み込み（631行）
テスト2: マイルストーン提案
→ 条件が違うため比較不可
```

**OK例**:
```
テスト1: "README.mdを3行で要約"
テスト2: "README.mdを3行で要約"
→ 同じ作業で比較可能
```

### 失敗2: キャッシュがリセットされていない

**NG例**:
```
1. 作業する
2. Skillsを無効化
3. 続けて作業する
→ キャッシュが残っているため比較不可
```

**OK例**:
```
1. Skills有効で新しい会話開始 → 作業 → 測定
2. VSCode再起動
3. Skills無効で新しい会話開始 → 同じ作業 → 測定
→ キャッシュがリセットされているため比較可能
```

### 失敗3: 推測で結論を出す

**NG例**:
```
"Skills無効化してもキャッシュが減らない"
→ "Skillsは関係ない"（早計）
```

**OK例**:
```
"Skills無効化してもキャッシュが減らない"
→ "このテスト方法ではSkillsの効果が確認できなかった"
→ "正しい方法でテストする必要がある"
```

---

## 注意事項

### テストの実施タイミング

**推奨**:
- 平日の業務時間内
- 5時間制限到達までに余裕がある時間帯

**避けるべき**:
- 5時間制限到達直前（テスト途中で止まる可能性）
- 週間制限到達が近い時（テストできない可能性）