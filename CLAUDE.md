---
author: fujita
last_updated: 2026-03-23
version: 3.0
---

# 個人グローバル設定

## ルール適用

以下のルールが全セッションで自動適用される（詳細は `~/.claude/rules/*.md` 参照）:

| ルール | 概要 |
|--------|------|
| 01-core-principles | 推測禁止、段階的検証、禁止ワード |
| 02-coding-style | コーディングスタイル（日本語コメント、350行以下） |
| 03-work-cycle | 作業サイクル（探索→計画→成果物→コミット） |
| 04-session-start | セッション開始時の必須処理 |
| 05-requirement-first | 要求理解の優先（What vs How） |
| 06-test-style | テストスタイル（テーブルテスト形式） |
| 07-information-routing | 情報配置ルール |
| 08-memory-management | MEMORY.md運用ルール |
| 09-tdd-skill-reference | TDD作業時のスキル参照 |
| 10-adr-enforcement | ADR強制ルール |
| 11-hooks-review | Hooks振り返り |
| 12-makefile-structure | Makefile構成ルール |
| 13-spec-first-implementation | 仕様書参照ルール |
| 14-document-management | ドキュメント管理ルール |
| 15-pdf-handling | PDF取り扱いルール |
| 16-command-reference | コマンドリファレンス参照ルール |
| 17-fact-vs-hypothesis | 推測と事実の分離 |
| 19-secret-management | シークレット管理（APIキー配置・漏洩防止） |

---

## スキル一覧

### 開発ワークフロー

| スキル | 用途 |
|--------|------|
| dev-workflow | 4フェーズ開発（要件→設計→実装） |
| implementation-gate | 実装着手前の準備完了ゲート（新規プロト・大規模機能時） |
| tdd-practice | テスト駆動開発 |
| requirements-definition | MECE・ロジックツリー要件定義 |
| domain-modeling | ドメインモデリング（概念整理、DB設計前） |

### 設計・レビュー

| スキル | 用途 |
|--------|------|
| design-review | 設計レビュー |
| adr-management | ADR作成・管理 |
| qa-strategy | QA投資配分とスコープ判断 |
| inventory-lot-design | 在庫・ロット管理システム設計 |
| leadtime-business-impact | リードタイム短縮の経営効果評価 |

### セッション管理

| スキル | 用途 |
|--------|------|
| session-management | セッション引き継ぎ |
| energy-management | 体調・ペース管理（ADHD向け） |

### コミュニケーション

| スキル | 用途 |
|--------|------|
| team-communication | チームコミュニケーション |
| kougo-response | 口語応答 |

### ツール・リファレンス

| スキル | 用途 |
|--------|------|
| diagram-design | Draw.io図解設計 |
| claude-code-reference | Claude Code参照情報 |
| claude-code-setup | Claude Code設定 |
| skill-authoring-guide | スキル作成ガイド |

### プロジェクト固有

| スキル | 用途 |
|--------|------|
| panda3d-source-verification | Panda3Dソース検証 |
| ametori | Ametori（PX4/ROS2）開発 |

---

## エージェント一覧

| エージェント | 用途 | 使用タイミング |
|-------------|------|---------------|
| architect | システム設計・技術選定 | 新機能設計、リファクタリング計画時 |
| code-reviewer | コード品質・セキュリティ審査 | 実装後、PR作成前 |
| tdd-guide | TDDサイクルのガイド | テスト駆動開発時 |
| planner | 実装計画の策定 | 複雑なタスク分解時 |
| safety-reviewer | UAV安全性レビュー | 飛行制御コード変更時 |

---

## コマンド一覧

| コマンド | 用途 |
|---------|------|
| /plan | 実装計画の作成 |
| /tdd | TDDで実装開始 |
| /onboarding | 新メンバー向けプロジェクト説明 |
| /ticket | Linearチケットを読み込んで実装 |
