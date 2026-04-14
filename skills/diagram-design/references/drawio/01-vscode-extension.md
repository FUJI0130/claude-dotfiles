# Draw.io VS Code拡張機能

**読了時間**: 8-10分  
**用途**: VS Code統合の詳細と活用方法

**出典**:
- VS Code拡張機能GitHub: https://github.com/hediet/vscode-drawio
- VS Code Marketplace: https://marketplace.visualstudio.com/items?itemName=hediet.vscode-drawio

---

## 概要

**拡張機能名**: Draw.io Integration  
**作者**: Henning Dieterichs (hediet)  
**公式GitHub**: https://github.com/hediet/vscode-drawio  
**VS Code Marketplace**: https://marketplace.visualstudio.com/items?itemName=hediet.vscode-drawio

**主な特徴**:
- Draw.ioをVS Codeに完全統合
- オフライン動作（バンドルされたdraw.io）
- 複数のファイル形式に対応
- XMLとして直接編集も可能
- Git統合で差分管理が容易

---

## インストール方法

### 手順

1. VS Codeを開く
2. 拡張機能パネルを開く（`Ctrl+Shift+X` / `Cmd+Shift+X`）
3. 検索ボックスに「draw.io」と入力
4. 「Draw.io Integration」を選択
5. 「Install」ボタンをクリック

**または**:

コマンドパレット（`Ctrl+Shift+P` / `Cmd+Shift+P`）で：
```
ext install hediet.vscode-drawio
```

---

## 対応ファイル形式

### 標準形式

**`.drawio`**:
- 標準のXML形式
- draw.ioの完全な情報を保存
- 推奨形式

**`.dio`**:
- レガシー形式
- `.drawio`と互換性あり
- 新規作成では`.drawio`を推奨

### ハイブリッド形式

**`.drawio.svg`** ⭐推奨:
- SVG画像 + draw.ioメタデータを埋め込み
- **GitHubのREADMEで画像として表示される**
- VS Codeで編集可能
- **Git差分管理に最適**

**特徴**:
```
通常のSVG画像として機能
    ↓
GitHubで画像表示
    ↓
VS Codeで開くと編集可能
```

**`.drawio.png`**:
- PNG画像 + draw.ioメタデータ
- 画像として使用可能
- VS Codeで編集可能
- 画像サイズが大きくなるため差分管理に不向き

**注意**:
> `.drawio.svg`はGit差分管理に推奨  
> `.drawio.png`は画像サイズが大きくなるため差分管理に不向き

**出典**: https://github.com/hediet/vscode-drawio#features

---

## 使い方

### 基本操作

**新規ファイル作成**:
1. VS Codeで新規ファイルを作成
2. ファイル名を`diagram.drawio`として保存
3. 自動的にdraw.ioエディタが開く

**既存ファイルを開く**:
- `.drawio`、`.dio`、`.drawio.svg`、`.drawio.png`をクリック
- 自動的にdraw.ioエディタで開く

### オフライン動作

**特徴**:
- インターネット接続不要
- draw.ioがバンドルされている
- プライバシー保護（外部サーバーに送信されない）

---

## XMLとビジュアルの同時編集

### 概要

同じ`.drawio`ファイルをDraw.ioエディタとXMLテキストで同時に開いて編集できる。

### 用途

**一括テキスト変更**:
- VS Codeの検索・置換機能を使用
- 複数のラベルを一度に変更
- XMLを直接編集してから視覚的に確認

**例**:
```
「データベース」→「DB」に一括置換
→ 全ノードのラベルが一度に変更
```

### 方法

1. `.drawio`ファイルをdraw.ioエディタで開く
2. コマンドパレット（`Ctrl+Shift+P` / `Cmd+Shift+P`）
3. `View: Reopen Editor With...`を実行
4. `Text Editor`を選択
5. XMLとビジュアルを切り替えながら編集

**同期**:
- XMLを編集 → 保存 → ビジュアルに反映
- ビジュアルを編集 → 保存 → XMLに反映

**出典**: https://github.com/hediet/vscode-drawio#editing-the-diagram-and-its-xml-side-by-side

---

## Code Link機能

### 概要

> ノード名を`#クラス名`にするとコードにジャンプできる

**目的**:
- 図とコードを連携
- ドキュメントとしての図の価値を向上
- アーキテクチャ図からコードに直接アクセス

### 使い方

**手順**:
1. ステータスバーで「Code Link」を有効化
2. ノードのラベルを`#MyClass`のように設定
   - `#`で始まる
   - クラス名、関数名、変数名などのシンボル
3. ダブルクリックで定義にジャンプ

**応用**:

```
#MyClass          → MyClassの定義にジャンプ
#MyClass.myMethod → myMethodの定義にジャンプ
#utils/helper     → ファイルパスにも対応
```

### 対応ファイル形式

- `.drawio` ✅
- `.drawio.svg` ✅
- `.drawio.png` ✅

**注意**:
- GitHubでは動作しない（VS Code専用機能）
- ワークスペース全体のシンボル検索に対応

### 実例

**アーキテクチャ図**:
```
┌─────────────┐
│ #UserService │  ← ダブルクリック
└─────────────┘
    ↓
UserService.tsの定義にジャンプ
```

**出典**: https://github.com/hediet/vscode-drawio/blob/main/docs/code-link.md

---

## Live Share対応

### 概要

VS Code Live Shareでリアルタイム共同編集が可能。

### 機能

**リアルタイム共同編集**:
- 複数人が同時に編集
- 参加者のカーソルと選択範囲が表示される
- 変更が即座に同期

**用途**:
- リモートコードインタビュー
- 図のレビュー
- チームでのダイアグラム作成
- ブレインストーミングセッション
- ペアプログラミング中の設計

### 使い方

1. VS Code Live Share拡張機能をインストール
2. Live Shareセッションを開始
3. `.drawio`ファイルを開く
4. 参加者と同時編集

**出典**: https://github.com/hediet/vscode-drawio#liveshare

---

## テーマ対応

### 利用可能なテーマ

- **atlas** - デフォルトテーマ
- **Kennedy** - モダンな外観
- **min** - ミニマルデザイン
- **dark** - ダークモード

### 設定方法

**VS Codeの設定で指定**:

1. 設定を開く（`Ctrl+,` / `Cmd+,`）
2. 「drawio」で検索
3. 「Hediet > Vscode-drawio: Theme」を選択
4. 好みのテーマを選択

**または** `settings.json`に追加:
```json
{
  "hediet.vscode-drawio.theme": "dark"
}
```

**出典**: https://github.com/hediet/vscode-drawio#themes

---

## Git統合

### 差分管理

**`.drawio.svg`の利点**:
- SVGはテキストベース
- Gitの差分が見やすい
- マージコンフリクトの解決が容易

**例**:
```diff
- <text x="10" y="20">Old Label</text>
+ <text x="10" y="20">New Label</text>
```

### バージョン管理のベストプラクティス

1. **`.drawio.svg`を使用**
   - GitHub READMEで表示される
   - Git差分が見やすい

2. **コミットメッセージに変更内容を記載**
   ```
   Update architecture diagram
   - Add UserService component
   - Connect to Database
   ```

3. **大きな変更は別コミット**
   - 図の構造変更
   - ラベルの修正
   - 色の変更

---

## トラブルシューティング

### エディタが開かない

**原因**: 拡張機能が有効化されていない

**対処**:
1. 拡張機能パネルで「Draw.io Integration」を確認
2. 「有効」になっているか確認
3. VS Codeを再起動

### XMLが見えない

**対処**:
1. コマンドパレット（`Ctrl+Shift+P`）
2. `View: Reopen Editor With...`
3. `Text Editor`を選択

### Code Linkが動作しない

**確認事項**:
- ステータスバーで「Code Link」が有効か
- ラベルが`#`で始まっているか
- シンボルが存在するか（F12で確認）

---

## まとめ

### VS Code統合の利点

1. **オフライン動作**
   - インターネット不要
   - プライバシー保護

2. **Git統合**
   - `.drawio.svg`で差分管理
   - バージョン履歴が明確

3. **コードとの連携**
   - Code Link機能
   - 図とコードの往復が容易

4. **チーム開発**
   - Live Share対応
   - リアルタイム共同編集

5. **柔軟な編集**
   - ビジュアル編集
   - XML直接編集
   - 検索・置換で一括変更

### 推奨ワークフロー

```
1. Claude AIで初期図を生成（.drawio.svg形式）
    ↓
2. VS Codeで微調整
    ↓
3. GitHubにコミット（README表示）
    ↓
4. チームでLive Shareレビュー
    ↓
5. Code Linkでコードと連携
```

---

**出典**:
- VS Code拡張機能: https://github.com/hediet/vscode-drawio
- Marketplace: https://marketplace.visualstudio.com/items?itemName=hediet.vscode-drawio
- Code Link: https://github.com/hediet/vscode-drawio/blob/main/docs/code-link.md

**作成日**: 2026-01-14  
**関連**: ../../SKILL.md, 02-shortcuts.md, 03-layout-tools.md