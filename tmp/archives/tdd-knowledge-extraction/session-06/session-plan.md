# Session 06 計画

**前セッション**: Session 05
**プロジェクト**: 単体テスト本 知識抽出 → TDDスキル統合（続き）

---

## 目的

1. エージェントテンプレート構造の整理と正しい更新
2. ADRとして統合作業を記録

---

## なぜ必要か

Session 05で `agents/tdd-guide.md` を更新したが、以下の構造を考慮できていなかった：

```
agent-templates/
├── base/
│   └── tdd-guide.md        ← ベーステンプレート
└── modes/
    └── uav-dev/
        └── tdd-guide-addon.md  ← UAV開発モード用アドオン

agents/
└── tdd-guide.md            ← 最終的に使われるエージェント定義
```

**問題点**:
- `agents/tdd-guide.md` だけを更新した
- `agent-templates/base/tdd-guide.md` との関係が不明確
- モードチェンジの構成を理解していなかった

---

## やること

### 1. エージェントテンプレート構造の調査

- [ ] `agent-templates/base/tdd-guide.md` を読む
- [ ] `agent-templates/modes/uav-dev/tdd-guide-addon.md` を読む
- [ ] `agents/tdd-guide.md` との関係を理解
- [ ] 他のエージェントも同様の構造か確認

### 2. 正しい更新箇所の特定と修正

- [ ] base テンプレートにアンチパターンを追加すべきか判断
- [ ] agents/ と agent-templates/ の関係を整理
- [ ] 必要に応じて更新を修正

### 3. ADRの作成

- [ ] `.claude/docs/adr/` に統合作業のADRを作成
- [ ] 内容：
  - 何を統合したか
  - どのファイルを更新したか
  - エージェントテンプレート構造の説明

### 4. 調査結果のアーカイブ（任意）

- [ ] tmp/sessions の調査結果を永続的な場所へ移動するか検討

---

## 参照資料

- [Session 05 サマリー](../session-05/session-summary.md)
- [tdd-practice SKILL.md](../../../skills/tdd-practice/SKILL.md)
- [agents/tdd-guide.md](../../../agents/tdd-guide.md)
- [agent-templates/base/tdd-guide.md](../../../agent-templates/base/tdd-guide.md)

---

## 確認すべきファイル

```
~/.claude/
├── agents/
│   └── tdd-guide.md              ← Session 05で更新済み
├── agent-templates/
│   ├── base/
│   │   └── tdd-guide.md          ← 要確認
│   └── modes/
│       └── uav-dev/
│           └── tdd-guide-addon.md ← 要確認
└── docs/
    └── adr/                       ← ADR作成先
```
