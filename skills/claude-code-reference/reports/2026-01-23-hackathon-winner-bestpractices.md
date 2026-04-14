# Claude Code ハッカソン優勝者設定 & 公式ベストプラクティス 詳細レポート

**調査日**: 2026年1月23日
**対象**:
1. [Everything Claude Code](https://github.com/affaan-m/everything-claude-code) - Anthropicハッカソン優勝作品
2. [Claude Code Best Practices](https://www.anthropic.com/engineering/claude-code-best-practices) - Anthropic公式
3. [Zenn解説記事](https://zenn.dev/shintaroamaike/articles/6397da70f4a445) - 日本語解説

---

## Part 1: ハッカソン優勝者の設定（Everything Claude Code）

### 概要

Affaan Mustafaが作成した、10ヶ月以上の実運用に基づくClaude Code設定集。
「新入社員に業務マニュアルを渡す感覚」でAIに指示を与えられる設計。

### ディレクトリ構成

```
~/.claude/
├── CLAUDE.md              # ユーザーグローバル設定
├── settings.json
├── agents/                # 専門エージェント
│   ├── planner.md
│   ├── architect.md
│   ├── tdd-guide.md
│   ├── code-reviewer.md
│   └── security-reviewer.md
├── commands/              # スラッシュコマンド
│   ├── tdd.md
│   ├── plan.md
│   ├── code-review.md
│   └── build-fix.md
├── contexts/              # 作業モード切替
│   ├── dev.md
│   ├── research.md
│   └── review.md
├── rules/                 # 常時適用ルール
├── skills/                # ワークフロー定義
└── plugins/               # 拡張機能

your-project/
├── CLAUDE.md              # プロジェクト固有設定
└── .claude/
    └── settings.json
```

### 9つの主要コンポーネント

#### 1. エージェント（Agents）

タスク専門の「専門家」。限定スコープで委譲タスクを処理。

| エージェント | 役割 |
|-------------|------|
| planner.md | 要件分析→ステップ分解 |
| architect.md | システム設計決定 |
| tdd-guide.md | テスト駆動開発ガイダンス |
| code-reviewer.md | 品質・セキュリティ審査 |
| security-reviewer.md | 脆弱性分析 |

**フロントマター構成**:
```yaml
---
name: code-reviewer
description: コード品質・セキュリティを審査
tools: Read, Grep, Glob  # ツール制限
model: opus              # モデル選択
---
```

#### 2. コマンド（Commands）

スラッシュコマンドで呼び出すワークフロー。

| コマンド | 用途 |
|---------|------|
| `/tdd` | RED→GREEN→REFACTORサイクル |
| `/plan` | 実装計画作成 |
| `/code-review` | コード品質審査 |
| `/build-fix` | ビルドエラー修正 |
| `/e2e` | E2Eテスト実行 |

#### 3. コンテキスト（Contexts）

作業モードの切り替え設定。

| コンテキスト | 特徴 |
|-------------|------|
| dev.md | コード優先、迅速実装 |
| research.md | 理解優先、調査重視 |
| review.md | 品質チェック中心 |

#### 4. ルール（Rules）

**常時適用される強制ガイドライン**（モジュール化可能）:

- セキュリティチェック
- シークレット管理（ハードコード禁止）
- イミュータビリティ
- TDDワークフロー
- **80%カバレッジ要件**
- コミットフォーマット

#### 5. スキル（Skills）

ワークフロー定義とドメイン知識の格納。

- backend-patterns.md
- frontend-patterns.md
- coding-standards.md
- tdd-workflow/SKILL.md
- continuous-learning機能

#### 6. フック（Hooks）

**ツール実行時のイベント自動化**。

| フック例 | 動作 |
|---------|------|
| Dev Serverブロック | `npm run dev` をtmux外で実行禁止 |
| console.log警告 | TS/TSXファイル編集時に検出 |
| 自動フォーマット | Prettier自動実行 |
| TypeScriptチェック | 編集後のtsc実行 |

**イベント種類**:
- PreToolUse
- PostToolUse
- PreCompact
- SessionStart
- Stop

#### 7. MCPサーバー設定

外部サービス連携。

**対応サービス**: github, firecrawl, supabase, memory, sequential-thinking, vercel, clickhouse等

**⚠️ 重要な警告**:
> 「200kトークンが70kまで縮小する可能性」
>
> **20-30個設定、10個以下を有効化**が推奨

#### 8. 設定例

**CLAUDE.md（プロジェクトレベル）**:
- プロジェクトルートに配置
- 技術スタック・ルール・構成を定義

**user-CLAUDE.md（ユーザーレベル）**:
- `~/.claude/CLAUDE.md` に配置
- グローバル設定・エージェント一覧

**statusline.json**:
```
affoon:~/projects/myapp main* ctx:73% sonnet-4.5 14:30 todos:3
```

#### 9. プラグイン（Plugins）

| カテゴリ | プラグイン |
|---------|-----------|
| 開発系 | typescript-lsp, pyright-lsp, hookify |
| 品質系 | code-review, pr-review-toolkit, security-guidance |
| 検索系 | mgrep, context7 |

### ベストプラクティス（優勝者推奨）

1. **コンテキスト管理**
   - MCPサーバー最小限化
   - エージェントツール制限
   - ツール総数80以下

2. **モジュール化**
   - ルール分割
   - 再利用可能スキル作成

3. **段階的導入**
   - 基本ルール → エージェント → フック順で実装

4. **セキュリティ**
   - 環境変数でAPIキー管理
   - `YOUR_*_HERE` プレースホルダ置換

---

## Part 2: Anthropic公式ベストプラクティス

### 1. セットアップのカスタマイズ

#### CLAUDE.mdファイルの作成

**記載すべき内容**:
- Common bash commands
- コアファイルとユーティリティ関数
- コードスタイルガイドライン
- テスト手順
- リポジトリルール（ブランチ命名、マージ戦略）
- 開発環境セットアップ
- プロジェクト固有の予期しない動作・警告

**配置場所**:
| 場所 | 用途 |
|------|------|
| リポジトリルート `CLAUDE.md` | チーム共有 |
| `CLAUDE.local.md`（.gitignore） | 個人設定 |
| 親ディレクトリ | モノレポ対応 |
| `~/.claude/CLAUDE.md` | 全セッション適用 |

**設定例**:
```markdown
# Bash commands
- npm run build: Build the project
- npm run typecheck: Run the typechecker

# Code style
- Use ES modules (import/export) syntax
- Destructure imports when possible
```

#### CLAUDE.mdの最適化

> 「Anthropicでは『prompt improver』でファイルを処理し、"IMPORTANT"や"YOU MUST"など強調表現を追加」

- `#` キーで指示を自動録画
- 頻繁に反復改善

#### 許可ツールリストの管理

4つの設定方法:
1. セッション中「Always allow」選択
2. `/permissions` コマンドでツール追加
3. `.claude/settings.json` 手動編集
4. `--allowedTools` CLIフラグ

### 2. 追加ツールの提供

#### Bashツール活用

1. ツール名と使用例を説明
2. `--help` の実行を促す
3. よく使うツールを `CLAUDE.md` に記載

#### MCP統合

**3つの設定箇所**:
- プロジェクト設定（そのディレクトリのみ）
- グローバル設定（全プロジェクト）
- チェックイン済み `.mcp.json`（チーム全体共有）

**デバッグ**: `--mcp-debug` フラグ

#### カスタムスラッシュコマンド

`.claude/commands/` フォルダ内のMarkdownファイルで定義。

**例**（GitHub issue修正）:
```markdown
Please analyze and fix GitHub issue: $ARGUMENTS.

Follow these steps:
1. Use `gh issue view` to get details
2. Understand the problem
3. Search codebase for relevant files
4. Implement necessary changes
5. Write and run tests
```

### 3. 推奨ワークフロー

#### a. 探索 → 計画 → コード → コミット

**最重要ワークフロー**:

1. **ファイル・画像・URLを読ませる**
   - 「コードはまだ書かない」と明確に指示
   - 複雑な問題ではsubagentを活用してコンテキスト効率化

2. **計画を策定させる**
   - 思考予算: `think` < `think hard` < `think harder` < `ultrathink`
   - GitHub issueにドキュメント化して実装失敗時の復帰ポイント保全

3. **実装**
   - ソリューションの妥当性を検証しながら段階的に実装

4. **コミット・PR作成**
   - README・changelogも更新

> **重要**: ステップ1-2を省略するとコード直結になりやすく、性能低下

#### b. テスト駆動開発（TDD）ワークフロー

1. 入出力ペアに基づいてテスト作成（**モック実装を避ける**）
2. テスト失敗確認（実装コードなし）
3. テストをコミット
4. テスト通過まで反復コード実装
   - subagentに過度な最適化がないか検証
5. コードをコミット

> **利点**: Claudeは明確なターゲット（テスト結果）に対して反復改善が効果的

#### c. コード → スクリーンショット → 反復（UI開発）

1. ブラウザスクリーンショット機能付与（Puppeteer MCP, iOS Simulator MCP）
2. デザインモックをコピペまたはドラッグ&ドロップ
3. 実装 → スクリーンショット取得 → モックと比較 → 2-3反復で最適化
4. コミット

#### d. Safe YOLO Mode

```bash
claude --dangerously-skip-permissions
```

**リスク**: データ損失・システム破壊・プロンプトインジェクション
**対策**: インターネット未接続コンテナ内で実行

#### e. コードベースQ&A

新規onboarding時に質問ベースで学習:
- "How does logging work?"
- "How do I make a new API endpoint?"
- "What edge cases does CustomerOnboardingFlowImpl handle?"

> Anthropicでは「significantly improving ramp-up time」

#### f. Git操作

90%以上のgit操作をClaudeで実行可能:
- git履歴検索
- コミットメッセージ作成
- 複雑なgit操作（ファイル復元、rebaseコンフリクト解決、パッチ適用）

#### g. GitHub操作

- "pr"の短縮形でPR作成
- コードレビューコメント対応の一括実行
- ビルド失敗・linter警告修正
- issue自動分類・トリアージ

### 4. ワークフロー最適化テクニック

#### 具体的な指示

| 不十分 | 改善版 |
|--------|--------|
| "add tests for foo.py" | "write a new test case for foo.py, covering the edge case where the user is logged out. avoid mocks" |

> **効果**: "first attempt success rate significantly improves"

#### 画像活用

- macOS: `cmd+ctrl+shift+4` → `ctrl+v`
- ドラッグ&ドロップ
- ファイルパスで参照

#### 早期の軌道修正

| 操作 | 効果 |
|------|------|
| 計画段階で確認 | コード前に承認 |
| Escape | 思考/ツール呼び出し/ファイル編集を中断、コンテキスト保全 |
| Double Escape | 履歴を遡ってプロンプト編集、別ルート探索 |
| 変更取り消し要求 | 別アプローチ試行 |

#### `/clear` コマンド

長時間セッション中、無関連な会話・ファイル内容で性能低下時に使用。

#### チェックリストと作業用スクラッチパッド

大規模タスク向け:
1. lint エラーをMarkdownチェックリストに出力
2. 各issue順に修正・検証
3. 完了チェック

### 5. ヘッドレスモード（自動化）

```bash
claude -p "プロンプト" --output-format stream-json
```

**活用例**:
- Issue トリアージ自動化
- Linter as Claude（主観的コードレビュー）
- Fanning Out パターン（大規模移行）
- Pipelining パターン（パイプライン統合）

### 6. マルチ Claude ワークフロー

#### 分割検証

1. Claude A でコード作成
2. Claude B で検証・テスト
3. Claude C で両者の出力から修正

#### Git Worktrees

```bash
git worktree add ../project-feature-a feature-a
cd ../project-feature-a && claude
```

独立タスク並列処理でmerge conflict回避。

---

## Part 3: 両者の比較・共通点

### 共通する重要ポイント

| カテゴリ | 共通認識 |
|---------|----------|
| **コンテキスト管理** | 最重要リソース。MCPの過剰有効化を避ける |
| **ワークフロー** | 探索→計画→実装→コミットの順序 |
| **TDD** | テストファースト、モック回避 |
| **CLAUDE.md** | 反復改善、強調表現の活用 |
| **モジュール化** | エージェント・スキル・ルールの分離 |

### 優勝者設定の独自要素

1. **より具体的なエージェント定義**
   - 専門分野別（planner, architect, security-reviewer）
   - ツール制限付き

2. **フック活用の具体例**
   - console.log警告
   - 自動フォーマット
   - tmux外実行禁止

3. **statusline カスタマイズ**
   - コンテキスト使用率表示
   - todo数表示

4. **80%カバレッジ要件**
   - ルールとして強制

### 公式の独自要素

1. **思考予算の段階**
   - think < think hard < think harder < ultrathink

2. **Safe YOLO Mode**
   - `--dangerously-skip-permissions`
   - コンテナ内実行推奨

3. **Fanning Out / Pipelining パターン**
   - 大規模移行・自動化向け

---

## 運用への推奨事項

### 即座に取り入れるべき項目

1. **コンテキスト管理の意識**
   - `/clear` の積極活用
   - MCPサーバー数の制限（10個以下）

2. **ワークフローの遵守**
   - 探索→計画→実装→コミット
   - 「コードはまだ書かない」の明示

3. **TDDワークフロー**
   - モック回避
   - テストファースト

### 検討すべき項目

1. **エージェントの細分化**
   - planner, architect, code-reviewer等

2. **フックの導入**
   - console.log警告
   - 自動フォーマット

3. **ルールのモジュール化**
   - セキュリティ、コーディングスタイル、テストを分離

### 既存スキルへの反映

| スキル | 追加すべき内容 |
|--------|---------------|
| skill-authoring-guide | エージェント定義、フック設定 |
| claude-code-reference | 思考予算、ワークフロー |
| dev-workflow | 探索→計画→実装→コミット |
| tdd-practice | モック回避、カバレッジ要件 |

---

## 参照元

- [Everything Claude Code](https://github.com/affaan-m/everything-claude-code)
- [Claude Code Best Practices](https://www.anthropic.com/engineering/claude-code-best-practices)
- [Zenn解説記事](https://zenn.dev/shintaroamaike/articles/6397da70f4a445)
- 執筆: Boris Cherny (Head of Claude Code)
