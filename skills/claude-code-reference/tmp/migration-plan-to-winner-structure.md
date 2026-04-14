# 優勝者構成への移行計画

**作成日**: 2026-01-23
**ステータス**: 保留（方針決定済み、実施は後日）

---

## 結論

**現在の skills/ 一極集中から、優勝者の分散構成へ移行する**

理由:
- 役割が明確になる（常時適用 vs 必要時参照）
- dev-workflow を「常に適用したい」という要望を実現できる
- 公式ベストプラクティスに近づく

---

## 優勝者の構成（目標）

```
~/.claude/
├── rules/           # 常時適用ルール
├── agents/          # 専門エージェント
├── commands/        # スラッシュコマンド
├── skills/          # 参考資料
├── contexts/        # 作業モード
└── hooks/           # 自動処理
```

### 各ディレクトリの役割

| ディレクトリ | 役割 | 適用タイミング |
|-------------|------|---------------|
| **rules/** | 常に守るべきルール | **常時適用** |
| **agents/** | 専門家エージェント | 呼び出された時 |
| **commands/** | `/xxx` ショートカット | 明示的に呼び出し |
| **skills/** | 参考資料・ベストプラクティス | 必要時に参照 |
| **contexts/** | 作業モード切替 | モード切替時 |
| **hooks/** | ツール実行時の自動処理 | 自動トリガー |

---

## 現在のスキルの移行先

| 現在のスキル | 移行先 | 備考 |
|-------------|--------|------|
| dev-workflow | **rules/** + **skills/** | 基本ルールは rules/、詳細は skills/ |
| tdd-practice | **commands/** + **agents/** + **rules/** + **skills/** | 分割が必要 |
| design-review | **agents/** | architect エージェント化 |
| session-management | **rules/** | 常時適用（毎セッション確認） |
| requirements-definition | **skills/** | 参考資料として維持 |
| kougo-response | **contexts/** or 削除検討 | 作業モードとして |
| その他 | 個別検討 | |

---

## 懸念点・検討事項

### 1. エージェントのサイズ問題

- 350行ルールがあるが、エージェント定義は収まるか？
- 必要に応じてエージェント内にサブディレクトリ（references/）を作る
- 例: `agents/architect/` の中に `AGENT.md` + `references/`

### 2. session-management の扱い

- 毎セッション確認したい → **rules/** が適切
- ただし現状はスキルとして呼び出し → 移行時に検討

### 3. contexts/ の必要性

- 現状の作業スタイル: 常に開発モード
- dev.md / research.md の切り替えは必要か？ → 後で検討

### 4. コンテキスト量の管理

- エージェントを増やすとコンテキスト消費が増える
- 優勝者は「20-30個設定、10個以下を有効化」を推奨

---

## 移行の優先順位（案）

### Phase 1: 最小限の構造作成
1. `rules/` ディレクトリ作成
2. dev-workflow の「作業サイクル」部分を rules/ に移動
3. session-management を rules/ に移動

### Phase 2: コマンド整備
1. `commands/` ディレクトリ作成
2. `/tdd`, `/plan` などのコマンド作成
3. 動作確認

### Phase 3: エージェント分離
1. `agents/` ディレクトリ作成
2. design-review → architect エージェント化
3. tdd-practice → tdd-guide エージェント化

### Phase 4: 整理
1. skills/ の整理（参考資料のみに）
2. contexts/ の検討
3. hooks/ の検討

---

## 次のアクション

**このファイルは保留**

理由: 他にやることがあるため、すぐには実施しない

実施時は:
1. このファイルを読む
2. Phase 1 から順に実施
3. 各フェーズで動作確認

---

## 参照

- [reports/2026-01-23-hackathon-winner-bestpractices.md](../reports/2026-01-23-hackathon-winner-bestpractices.md)
- [reports/2026-01-23-comparison-analysis.md](../reports/2026-01-23-comparison-analysis.md)
- https://github.com/affaan-m/everything-claude-code
