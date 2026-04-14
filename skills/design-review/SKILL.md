---
name: design-review
description: "Design review for new nodes, classes, and modules. Use when creating ShowBase, QApplication, DB connections, threads, processes, or resource initialization. 新規ノード、クラス、モジュール作成時の設計レビュー。ShowBase、QApplication、DB接続、スレッド、プロセス、リソース初期化時に使用。"
---

# 設計レビュー Skill

## トリガー条件

以下のキーワードで自動的にこのSkillを参照：
- `ShowBase()`、`QApplication()`、`PyQt`
- `pymongo.MongoClient()`、`psycopg2.connect()`、`sqlite3.connect()`
- `loader.loadModel()`、`threading.Thread()`、`multiprocessing.Process()`
- 新規ROS2ノード/クラス作成
- 10MB以上のファイルロード

## 設計提案前の必須チェック

□ 既存の類似実装を3つ以上確認したか?
□ リソース重複初期化がないか?
  • ShowBase/QApplication等のGUIフレームワーク
  • DB接続/ファイルハンドル/モデルロード
  • スレッド/プロセス/グローバル変数
□ 責任範囲が明確か?
□ 代替案を2つ以上検討したか?
□ トレードオフを把握しているか?

## 設計提案フォーマット

[設計提案]

**問題**: <何を解決するか>

**提案**: <どう実装するか>

**理由**: <なぜこの方法か>

**代替案1**: <方法1>
  • メリット: 
  • デメリット: 
  • 実装コスト: 

**代替案2**: <方法2>
  • メリット: 
  • デメリット: 
  • 実装コスト: 

**トレードオフ**: <採用案のメリット・デメリット>

**リスク**: <懸念事項>

**確認事項**: <ユーザーに確認すべきこと>

## ADR作成義務

設計提案が承認されたら、必ずADRを作成。

## 教訓: ShowBase二重初期化問題（Thread 66）

**発生**: viewer_core.pyとlidar_core.pyの両方でShowBase継承
**影響**: メモリ86MB（43MB × 2）、GPU負荷2倍
**原因**: 既存実装確認不足、設計レビュー不在
**再発防止**: このSkillの運用徹底
