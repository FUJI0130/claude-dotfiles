# Claude Code 公式情報調査レポート

**調査日**: 2026年1月23日
**調査者**: Claude
**対象**: Anthropic公式アナウンス、Claude Code v2.1.0+の新機能

---

## 調査目的

Anthropicから2026年1月に発表されたClaude Codeの公式アナウンス・ベストプラクティスを収集し、スキル運用への反映を検討する。

---

## 1. 最新リリース情報（v2.1.0〜v2.1.17）

### v2.1.0 主要アップデート（2026年1月7日）

1,096コミットを含む大規模リリース。

#### スキル関連の新機能
| 機能 | 説明 |
|------|------|
| **ホットリロード** | `~/.claude/skills/` や `.claude/skills/` のスキルが即座に反映（再起動不要） |
| **context: fork** | スキルをサブエージェントのコンテキストで実行可能 |
| **agentフィールド** | スキル実行時のエージェントタイプ指定（Explore, Plan等） |
| **フック対応** | スキルフロントマターでPreToolUse, PostToolUse, Stop定義可能 |

#### エージェント関連の新機能
| 機能 | 説明 |
|------|------|
| **ツール拒否時の継続** | ユーザーがツール使用を拒否してもエージェントが停止しなくなった |
| **フック対応** | エージェントフロントマターでライフサイクルフック定義可能 |
| **once: true** | 一度だけ実行するフック設定 |

#### その他重要な新機能
| 機能 | 説明 |
|------|------|
| **言語設定** | `language: "japanese"` で応答言語を日本語に設定可能 |
| **ワイルドカード権限** | `Bash(npm *)`, `Bash(git * main)` 等でコマンド群を一括許可 |
| **Shift+Enter** | ゼロ設定で改行入力（iTerm2, WezTerm, Ghostty, Kitty対応） |
| **/teleport** | セッションをclaude.ai/codeに転送可能 |

### v2.1.14〜v2.1.17 追加機能
| バージョン | 主な追加 |
|------------|----------|
| v2.1.14 | 履歴ベースの補完（`!` + Tab）、プラグインのGit SHA固定 |
| v2.1.15 | npm非推奨化（`claude install`推奨）、MCP改善 |
| v2.1.16 | タスク管理システム（依存関係追跡）、リモートセッション再開 |
| v2.1.17 | AVXなしプロセッサ対応 |

---

## 2. 公式ベストプラクティス

### 2.1 最重要：コンテキストウィンドウ管理

> **「コンテキストウィンドウは最も重要なリソース」**

- 満杯になるとパフォーマンス低下
- `/clear` でタスク間リセット
- `/compact <指示>` で圧縮
- 長時間セッションは自動要約される

### 2.2 推奨ワークフロー：Explore → Plan → Code → Commit

```
1. 探索（Plan Mode）: 関連ファイルを読む、コード記述禁止
2. 計画: 変更必要箇所の特定、計画作成
3. 実装（Normal Mode）: コーディング、テスト実行
4. コミット: コミット、PR作成
```

**拡張思考キーワード**: think < think hard < think harder < ultrathink

### 2.3 CLAUDE.mdのベストプラクティス

#### 含めるべき
- Claudeが推測できないBashコマンド
- デフォルトと異なるコードスタイル
- テスト実行手順
- リポジトリ慣例（ブランチ命名、PR規則）
- プロジェクト固有の落とし穴

#### 含めてはいけない
- 読めば分かる情報
- 標準言語規則
- 変更頻度の高い情報
- 自明な実践（「きれいなコードを書く」等）

> **「行ごとに『これを削除したらClaudeが間違える？』と自問。答えがnoなら削除」**

### 2.4 検証方法の提供（最高のレバレッジ）

| 改善前 | 改善後 |
|--------|--------|
| "メール検証関数を実装して" | "validateEmail関数を実装。test@example.comはtrue、invalidはfalse。実装後テスト実行" |
| "ダッシュボードを見栄え良く" | "[スクリーンショット]このデザインを実装。結果のスクリーンショットで比較" |

---

## 3. スキル設定の公式仕様

### 3.1 スキル保存場所と優先順位

| 場所 | パス | 適用範囲 |
|------|------|----------|
| 企業 | 管理設定による | 組織全体 |
| 個人 | `~/.claude/skills/<name>/SKILL.md` | 全プロジェクト |
| プロジェクト | `.claude/skills/<name>/SKILL.md` | 当該プロジェクト |
| プラグイン | `<plugin>/skills/<name>/SKILL.md` | プラグイン有効範囲 |

**優先順位**: 企業 > 個人 > プロジェクト

### 3.2 YAML Frontmatterリファレンス

```yaml
---
name: my-skill                      # スラッシュコマンド名（必須推奨）
description: 機能説明               # 使用タイミング判断に使用（必須推奨）
argument-hint: [issue-number]       # 自動補完ヒント
disable-model-invocation: true      # Claude自動呼び出し禁止
user-invocable: false               # /メニュー非表示
allowed-tools: Read, Grep, Glob     # 許可ツール制限
model: claude-sonnet-4              # 使用モデル
context: fork                       # サブエージェント実行
agent: Explore                      # エージェントタイプ
hooks:                              # ライフサイクルフック（v2.1.0+）
  PreToolUse: ...
  PostToolUse: ...
  Stop: ...
---
```

### 3.3 呼び出し制御パターン

| 設定 | ユーザー | Claude | 用途 |
|------|:--------:|:------:|------|
| デフォルト | ✅ | ✅ | 通常スキル |
| `disable-model-invocation: true` | ✅ | ❌ | deploy, commit等（副作用あり） |
| `user-invocable: false` | ❌ | ✅ | 背景知識、自動参照用 |

### 3.4 変数置換

| 変数 | 説明 |
|------|------|
| `$ARGUMENTS` | 呼び出し時の引数 |
| `${CLAUDE_SESSION_ID}` | 現在のセッションID |

### 3.5 動的コンテキスト注入

```markdown
## Context
- PR diff: !`gh pr diff`
- Changed files: !`gh pr diff --name-only`
```

`!`command`` は前処理として実行され、結果が埋め込まれる。

### 3.6 コンテキスト予算

- スキル説明のデフォルト上限: 15,000文字
- `/context` で除外スキルの警告確認可能
- 環境変数 `SLASH_COMMAND_TOOL_CHAR_BUDGET` で上限変更

---

## 4. 一般的な失敗パターン

| パターン | 症状 | 修正 |
|----------|------|------|
| キッチンシンクセッション | 複数タスクが混在 | `/clear`でリセット |
| 繰り返し修正 | 2回以上同じ修正 | `/clear`して新プロンプト |
| CLAUDE.mdオーバースペック | 重要ルール見落とし | 無慈悲にプルーン |
| 信頼・検証ギャップ | エッジケース未処理 | 検証方法を常に提供 |
| 無限探索 | 100ファイル読み込み | スコープ限定 or サブエージェント |

---

## 5. 運用への推奨事項

### 5.1 既存スキルへの反映

1. **skill-authoring-guide**: v2.1.0のフック対応、context: fork追加
2. **claude-code-reference**: 最新コマンド・設定追加

### 5.2 新規スキル作成候補

| スキル名 | 用途 |
|----------|------|
| context-management | コンテキスト管理戦略（/clear, /compact活用） |
| workflow-guide | Explore→Plan→Code→Commitワークフロー |

### 5.3 settings.json更新

```json
{
  "model": "sonnet",
  "language": "japanese"
}
```

---

## 参照元

### 公式ドキュメント
- [Claude Code Best Practices](https://www.anthropic.com/engineering/claude-code-best-practices)
- [Best Practices - Claude Code Docs](https://code.claude.com/docs/en/best-practices)
- [Skills - Claude Code Docs](https://code.claude.com/docs/en/skills)
- [CHANGELOG.md](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md)

### ニュース・記事
- [VentureBeat: Claude Code 2.1.0](https://venturebeat.com/orchestration/claude-code-2-1-0-arrives-with-smoother-workflows-and-smarter-agents)
- [Boris Cherny (Head of Claude Code) Threads](https://www.threads.com/@boris_cherny/post/DTOyRyBD018)
- [Claude Skills Guide - gend.co](https://www.gend.co/blog/claude-skills-claude-md-guide)

---

## 次のステップ

1. [ ] このレポートの内容をユーザーと確認
2. [ ] 既存スキルの更新（skill-authoring-guide, claude-code-reference）
3. [ ] 新規スキル作成の検討（context-management等）
4. [ ] settings.jsonへのlanguage設定追加
