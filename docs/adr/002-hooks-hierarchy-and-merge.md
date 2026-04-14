# ADR-002: Hooksの階層構造とマージ挙動

## ステータス

承認済み

## 日付

2026-01-28

## コンテキスト

Session 149-152でLiDAR開発の失敗を振り返り、「セッション開始時の自動実行」などを確実に行う仕組みが必要と判断した。

調査の結果、Claude CodeのHooksが最も確実な方法（99%+の発火率）であることが分かった。

しかし、以下の前提がある：
- プロジェクト（`uav-dev-env/.claude/`）は他の人が管理しており、触らない
- グローバル（`~/.claude/`）だけを使って要求を満たしたい
- プロジェクト側に既にHooksが定義されている場合、競合しないか？

## 決定

### 1. Hooksはグローバルとプロジェクトで共存可能

**公式ドキュメントの記載**:
> "Multiple hooks from different sources can respond to the same event"
> "All matching hooks run in parallel"

つまり：
- グローバル（`~/.claude/settings.json`）にHooksを定義
- プロジェクト（`.claude/settings.json`）にもHooksが定義されている
- **両方が並列で実行される**（配列としてマージ）

### 2. 設定の優先順位

```
Managed（組織ポリシー） > Local > Project > User（グローバル）
```

ただし、Hooksは「上書き」ではなく「マージ」されるため、優先順位は主にmatcher重複時の挙動に影響する。

### 3. グローバルHooksの配置

```
~/.claude/
├── settings.json          # Hooks定義
└── hooks/
    └── session-init.sh    # SessionStartフックのスクリプト
```

## 帰結

### メリット

1. **プロジェクト側に影響を与えずに、個人の自動化を追加できる**
2. **全プロジェクトで共通のHooksを適用できる**（セッション開始時の体調チェック等）
3. **確実な発火**（CLAUDE.mdの60-80%に対し、Hooksは99%+）

### デメリット・注意点

1. **並列実行**のため、グローバルとプロジェクトのフックが同時に走る
2. **exit codeの扱い**：いずれかがexit 2を返すとブロックされる
3. **デバッグが複雑**：どのフックが動いたか追跡しにくい

## 関連する知見

### CLAUDE.mdの発火確実性

| 方法 | 確実性 | 備考 |
|------|-------|------|
| **Hooks** | **99%+** | LLM判断に依存しない |
| `.claude/rules/`（pathsあり） | 85-95% | パス条件で自動適用 |
| CLAUDE.mdルール | 60-80% | 「MUST」書いても保証されない |
| スキル自動呼び出し | 50-70% | Claudeの関連性判断次第 |

### 公式ドキュメントの引用

> "Unlike CLAUDE.md instructions which are advisory, hooks are deterministic and guarantee the action happens."

## 参照

- [Claude Code Hooks Reference](https://code.claude.com/docs/en/hooks.md)
- [Claude Code Settings](https://code.claude.com/docs/en/settings.md)
- [Session 153 調査ログ](../../uav-sim-ws/docs/tmp/session-153/)
- [ADR-001: モード切り替え機能](001-agent-mode-switching.md)
