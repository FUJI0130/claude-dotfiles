---
name: claude-code-setup
description: "Claude Code設定階層、CLAUDE.md配置、Skills構造の理解。設定ファイルの優先度、プロジェクト vs 個人設定の使い分け、Nested CLAUDE.mdの挙動を知りたいとき使用。"
---

# Claude Code 設定ガイド

## 設定階層
- settings.json: Project shared > User settings
- CLAUDE.md: 全て読み込まれる（階層で追加）
- Skills: 同名は上位優先、異名は共存

詳細は references/ 参照。