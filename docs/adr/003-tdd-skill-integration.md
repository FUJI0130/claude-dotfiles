# ADR-003: TDDスキルへの知識統合

**日付**: 2026-02-04
**状態**: 実装済み
**決定者**: fujita
**関連Session**: Session 01-06

## 背景

Vladimir Khorikov著『Unit Testing: Principles, Practices, and Patterns』から有用な知見を抽出し、既存のTDDスキル・エージェントに統合する必要があった。

**目的**:
- 書籍からの知識（特に第4章・第5章・第11章）を活用可能にする
- 和田卓人氏の知見と統合し、一貫したTDD方針を提供する
- エージェントテンプレート構造を正しく理解し、適切な場所に知見を配置する

## 検討案

### 案A: 既存スキル・エージェントに直接統合（採用）

知見をスキル（`tdd-practice`）とエージェント（`tdd-guide`）に直接追加。

- **メリット**:
  - 既存の運用フローを変更しない
  - スキル参照で知見にアクセス可能
  - エージェントテンプレート構造（base + mode addon）を活用
- **デメリット**:
  - 複数ファイルを更新する必要がある
  - base と agents の同期が必要
- **実装コスト**: 低

### 案B: 独立した知識ベースとして管理（却下）

書籍からの知見を `knowledge/` ディレクトリに独立管理。

- **メリット**:
  - 書籍ごとの知見が整理される
  - スキル・エージェントから参照可能
- **デメリット**:
  - 参照パスが増え複雑化
  - 重複した情報管理が発生
  - TDD文脈で使う際に追加の参照が必要
- **実装コスト**: 中

## 決定

**選択**: 案A（既存スキル・エージェントに直接統合）

**理由**:
- TDDスキル・エージェントは既に和田卓人氏の知見を含んでおり、Khorikov本の知見も同じ文脈で使用される
- エージェントテンプレート構造（`agent-templates/base/` → `agents/`）を正しく活用することで保守性を維持
- 新たなディレクトリ構造を追加するより、既存構造の拡張が適切

**リスクと緩和策**:
- リスク: base と agents の同期漏れ
- 緩和策: agents/ は base + mode addon の結合として生成する運用を徹底

## 結果

**実装日**: 2026-02-04（Session 01-06）

**更新ファイル**:

| ファイル | 更新内容 |
|----------|----------|
| `skills/tdd-practice/SKILL.md` | アンチパターンセクション追加 |
| `skills/tdd-practice/references/wada-takuto.md` | Khorikov対応、エビデンス追加 |
| `skills/tdd-practice/references/khorikov-anti-patterns.md` | 新規作成（第11章） |
| `agent-templates/base/tdd-guide.md` | アンチパターンセクション追加 |
| `agents/tdd-guide.md` | base + addon で再結合 |

**抽出した知見**:
- 第4章: 良い単体テストを構成する4本の柱
- 第5章: モックの利用とテストの壊れやすさ
- 第11章: 単体テストの6つのアンチパターン

**和田卓人氏との対応**:
- 「プライベートメソッドをテストしたい = クラス分割のサイン」がKhorikov本の「抽象化の欠落」と一致
- 両者の知見が補完し合う形で統合完了

## 参考資料

- [tmp/sessions/results/INDEX.md](../../tmp/sessions/results/INDEX.md) - 抽出結果の索引
- [tmp/sessions/results/ch04-four-pillars.md](../../tmp/sessions/results/ch04-four-pillars.md) - 第4章抽出
- [tmp/sessions/results/ch05-mocks-fragility.md](../../tmp/sessions/results/ch05-mocks-fragility.md) - 第5章抽出
- [tmp/sessions/results/ch11-anti-patterns.md](../../tmp/sessions/results/ch11-anti-patterns.md) - 第11章抽出
- [skills/tdd-practice/SKILL.md](../../skills/tdd-practice/SKILL.md) - TDDスキル
