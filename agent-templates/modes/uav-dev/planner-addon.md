# UAV開発固有の計画策定

## 実装順序の考慮

- SITL検証を計画に含める
- インクリメンタルなテストを可能にする順序で実装

## Safety Considerations（必須）

計画には以下を含めること：

- Failsafe behavior（通信断、センサー異常時の動作）
- State transitions（状態遷移の明確化）
- Timeout handling（タイムアウト処理）

## Red Flags（計画段階で検出すべき問題）

以下のパターンを計画段階で検出し、排除する：

- Missing error handling（エラー処理の欠如）
- No failsafe behavior（フェイルセーフなし）
- Blocking in control loops（制御ループ内でのブロッキング）
- Dynamic allocation in loops（ループ内での動的メモリ確保）
- Hardcoded values（ハードコードされた値）

## Testing Strategy

計画には以下のテスト戦略を含める：

- **Unit tests**: 個別関数・クラスのテスト
- **SITL tests**: 飛行ロジック、ミッション実行、フェイルセーフ動作

## Plan Format（UAV固有セクション）

```markdown
## Testing Strategy
- Unit tests: [テスト対象]
- SITL tests: [シナリオ]

## Safety Considerations
- Failsafe behavior: [内容]
- State transitions: [内容]
- Timeout handling: [内容]
```
