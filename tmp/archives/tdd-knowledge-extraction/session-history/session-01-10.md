# セッション履歴: Session 01-10

**プロジェクト**: 単体テスト本 知識抽出
**目的**: PDFから重要部分を抽出してTDDスキルを強化する
**書籍**: Unit Testing: Principles, Practices, and Patterns (Vladimir Khorikov)

---

## Session 01: 2026-02-04

**概要**: 書籍構成の整理とインデックス作成

**作成ファイル**:
| ファイル | 内容 |
|----------|------|
| [session-01/INDEX.md](../session-01/INDEX.md) | 書籍全体の構成とインデックス |

**結論**: 優先抽出対象は第4章、第5章、第11章（★★★）

---

## Session 02: 2026-02-04 15:00〜

**概要**: 第4章「良い単体テストを構成する4本の柱」を抽出

**作成ファイル**:
| ファイル | 内容 |
|----------|------|
| [session-02/ch04-four-pillars.md](../session-02/ch04-four-pillars.md) | 第4章抽出（4本の柱、偽陽性/偽陰性、観察可能な振る舞い vs 実装の詳細） |

**重要な発見**:
- 4本の柱: 退行に対する保護、リファクタリングへの耐性、迅速なフィードバック、保守のしやすさ
- 偽陽性 = リファクタリングへの耐性に関係
- 偽陰性 = 退行に対する保護に関係

---

## Session 03: 2026-02-04

**概要**: 第5章「モックの利用とテストの壊れやすさ」を抽出 + 和田卓人さんの知見整理

**作成ファイル**:
| ファイル | 内容 |
|----------|------|
| [results/ch05-mocks-fragility.md](../results/ch05-mocks-fragility.md) | 第5章抽出（モックとスタブ、CQS、システム間/システム内コミュニケーション） |
| [results/wada-takuto-tdd-insights.md](../results/wada-takuto-tdd-insights.md) | 和田卓人さんのTDD知見サマリー |

**重要な発見**:
- モックは「外部に向かうコミュニケーション」を模倣・検証、スタブは「内部に向かう」を模倣のみ
- **スタブとのコミュニケーションを検証してはならない**（アンチパターン）
- システム間コミュニケーション = 観察可能な振る舞い（モック検証OK）
- システム内コミュニケーション = 実装の詳細（モック検証NG）
- 和田さんの知見: テストの目的は「自信を増やすこと」、振る舞いをテストし実装詳細は検証しない

**成果物の集約**:
- `results/` ディレクトリに全成果物を集約
  - INDEX.md, ch04-four-pillars.md, ch05-mocks-fragility.md, wada-takuto-tdd-insights.md

---

## Session 04: 2026-02-04

**概要**: 和田卓人さんのTDD知見をWeb調査で裏付け、エビデンスを追記

**作成ファイル**:
| ファイル | 内容 |
|----------|------|
| [session-04/session-summary.md](../session-04/session-summary.md) | セッションサマリー |
| [results/wada-takuto-tdd-insights.md](../results/wada-takuto-tdd-insights.md) | エビデンス付きで大幅更新 |

**重要な発見**:
- 5件の出典からエビデンスを収集（Agile Journey、レバテックラボ、SmartHR Tech Blog、クラスメソッド）
- 「適切なテストコードとは、自信が増えるテスト」（和田さん）
- Testing vs Checking の区別：TDDのテストは「確認行為」
- 2025年以降、TDDはAIエージェントの暴走を防ぐガードレールとして再評価

---

## Session 05: 2026-02-04

**概要**: 第11章「単体テストのアンチパターン」を抽出 + TDDスキルへの統合

**作成ファイル**:
| ファイル | 内容 |
|----------|------|
| [results/ch11-anti-patterns.md](../results/ch11-anti-patterns.md) | 第11章抽出（6つのアンチパターン詳細） |
| [skills/tdd-practice/references/khorikov-anti-patterns.md](../../../skills/tdd-practice/references/khorikov-anti-patterns.md) | 新規作成（Khorikov本のアンチパターン） |
| [session-05/session-summary.md](../session-05/session-summary.md) | セッションサマリー |

**更新ファイル**:
| ファイル | 更新内容 |
|----------|----------|
| `skills/tdd-practice/SKILL.md` | アンチパターンセクション追加 |
| `skills/tdd-practice/references/wada-takuto.md` | エビデンス・Khorikov対応追加 |
| `agents/tdd-guide.md` | アンチパターンセクション追加 |
| `results/INDEX.md` | 統合状況を追記 |

**重要な発見（6つのアンチパターン）**:
1. プライベートメソッドを直接テスト → 観察可能な振る舞いとして間接検証
2. プライベートな状態の公開 → 本番と同じ方法でテスト
3. テストへのドメイン知識の漏洩 → 期待値をハードコード
4. プロダクションコードへの汚染 → インターフェイスで分離
5. 具象クラスへのテスト・ダブル → 責務を分割（SRP違反のサイン）
6. 環境コンテキストとしての現在日時 → 値として注入

**和田さんの知見との対応**:
- 「プライベートメソッドをテストしたい = クラス分割のサイン」が第11章の「抽象化の欠落」と一致

**残課題（次セッションへ）**:
- `agent-templates/` と `agents/` の関係を考慮できていなかった
- モードチェンジ構成（base + modes）の理解が不足
- ADRとして統合作業を記録する必要あり

---

## Session 06: 2026-02-04

**概要**: エージェントテンプレート構造の整理 + ADR作成

**作成ファイル**:
| ファイル | 内容 |
|----------|------|
| [session-06/session-summary.md](../session-06/session-summary.md) | セッションサマリー |
| [docs/adr/003-tdd-skill-integration.md](../../../docs/adr/003-tdd-skill-integration.md) | TDDスキル統合のADR |

**更新ファイル**:
| ファイル | 更新内容 |
|----------|----------|
| `agent-templates/base/tdd-guide.md` | アンチパターンセクション追加 |
| `agents/tdd-guide.md` | base + addon で再結合 |
| `docs/adr/README.md` | ADR一覧更新 |
| `skills/tdd-practice/references/khorikov-four-pillars.md` | 第4章をreferencesに統合（新規） |
| `skills/tdd-practice/references/khorikov-mocks-fragility.md` | 第5章をreferencesに統合（新規） |

**重要な発見**:
- エージェントテンプレート構造: `agent-templates/base/` → `agents/`（mode addon と結合）
- base を更新したら agents/ も再結合が必要
- tmp/results/ は調査履歴として残す（削除しない）

---

## Session 07: 2026-02-06

**概要**: 第3部「統合テスト」の知識抽出 - 第8章「なぜ統合テストを行うのか？」

**作成ファイル**:
| ファイル | 内容 |
|----------|------|
| [results/ch08-why-integration-testing.md](../results/ch08-why-integration-testing.md) | 第8章抽出（統合テスト定義、プロセス外依存分類、ベスト・プラクティス、ログ） |
| [skills/tdd-practice/references/khorikov-integration-testing.md](../../../skills/tdd-practice/references/khorikov-integration-testing.md) | TDDスキル用に集約した統合テスト知見 |
| [session-07/session-summary.md](../session-07/session-summary.md) | セッションサマリー |

**更新ファイル**:
| ファイル | 更新内容 |
|----------|----------|
| `results/INDEX.md` | 第8章の抽出ファイルとサマリーを追記 |

**重要な発見**:
- 2種類のプロセス外依存: 管理下にある依存（実インスタンス）vs 管理下にない依存（モック）
- インターフェイスは管理下にない依存に対してのみ（YAGNI原則）
- ログの2分類: サポート・ログ（テスト対象）vs 診断ログ（テストしない）
- 早期失敗（Fail Fast）は統合テストの代わりとして使える

**残課題（次セッションへ）**:
- 第9章「モックのベスト・プラクティス」の抽出（p.320まで読み込み済み）
- 第10章「データベースに対するテスト」の抽出

---

## Session 08: 2026-02-06

**概要**: 第9章「モックのベスト・プラクティス」の知識抽出（最初から通しで読み直し）

**作成ファイル**:
| ファイル | 内容 |
|----------|------|
| [results/ch09-mock-best-practices.md](../results/ch09-mock-best-practices.md) | 第9章抽出（モックの価値を最大限に引き出す方法、モックのベスト・プラクティス、26KB詳細） |
| [session-08/session-summary.md](../session-08/session-summary.md) | セッションサマリー |
| [session-09/session-plan.md](../session-09/session-plan.md) | 次セッション計画 |

**更新ファイル**:
| ファイル | 更新内容 |
|----------|----------|
| `results/INDEX.md` | 第9章のサマリーを追記 |

**重要な発見**:
- **モック対象はアプリケーション境界に位置するコンポーネント**に限定（IMessageBusではなくIBusをモック）
- スパイ（手書きのモック）は境界のコンポーネントに対してモックよりも優れている（コード再利用、Fluent Interface）
- **テストで確認する際はプロダクション・コードを信頼すべきではない**（同義語反復を避ける）
- ログ出力の検証は境界まで遡る必要はない（メッセージ・バスとは後方互換の程度が異なる）
- モックは統合テストに限定（単体テストでは使わない）
- 1単位の振る舞いを検証することとモックの数とのあいだには何も関係がない
- モックの呼び出し回数を常に確認する（Times.Once + VerifyNoOtherCalls()）
- モックの対象は自身のプロジェクトが所有する型のみ（サード・パーティ製にはアダプタを挟む）

**方針決定**:
- 第10章「データベースに対するテスト」はスキップ（組み込みアプリケーションではデータベースをあまり使わないため）

**残課題（次セッションへ）**:
- 第8章と第9章の抽出内容を `skills/tdd-practice/references/` に統合
- TDDスキルに統合テスト・モックのベスト・プラクティスを反映

---

---

## Session 09: 2026-02-06

**概要**: 第8章・第9章の統合テスト知見をTDDスキルに統合

**作成ファイル**:
| ファイル | 内容 |
|----------|------|
| [session-09/session-summary.md](../session-09/session-summary.md) | セッションサマリー |

**更新ファイル**:
| ファイル | 更新内容 |
|----------|----------|
| `skills/tdd-practice/references/khorikov-integration-testing.md` | 第9章の内容を追加統合、タイトル変更 |
| `skills/tdd-practice/SKILL.md` | 詳細資料セクションに統合テストリファレンス追加 |
| `results/INDEX.md` | 統合状況を更新 |

**重要な判断**:
- 第8章と第9章を1ファイル（`khorikov-integration-testing.md`）に統合
- ファイル名は変更せず、内容を「統合テストとモックのベスト・プラクティス」として再構成
- 理由: 第8章と第9章は密接に関連しており、一体で理解すべき内容

**プロジェクト完了**: ✅
- 第2部・第4部の知識抽出: 完了（Session 01-06）
- 第3部（統合テスト）の知識抽出: 完了（Session 07-08）
- TDDスキルへの統合: 完了（Session 05-06, 09）

---

## プロジェクト進行状況

**第2部・第4部の知識抽出**: ✅ 完了（Session 01-06）
**第3部（統合テスト）の知識抽出**: ✅ 完了（Session 07-08）※第10章はスキップ
**TDDスキルへの統合**: ✅ 完了（Session 05-06, 09）

**🎉 プロジェクト完了**: 単体テスト本の知識抽出とTDDスキルへの統合が完了しました

---

## 残作業

- [x] Session 03: 第5章「モックの利用とテストの壊れやすさ」
- [x] Session 04: 和田さんの知見のエビデンス調査
- [x] Session 05: 第11章「単体テストのアンチ・パターン」
- [x] TDDスキルへの統合（Session 05-06）
- [x] Session 06: エージェントテンプレート構造の整理
- [x] Session 06: ADRとして統合作業を記録
- [x] Session 07: 第8章「なぜ統合テストを行うのか？」
- [x] Session 08: 第9章「モックのベスト・プラクティス」
- [x] Session 09: 第8章・第9章の統合テスト知見をTDDスキルに統合
- [ ] 和田さんの知見をEARSフレームワークで精査（任意）
- [ ] 調査結果のアーカイブ（tmp → 永続的な場所へ）（任意）
