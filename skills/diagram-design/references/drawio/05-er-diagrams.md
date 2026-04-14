# Draw.io ER図ベストプラクティス

**出典**:
- https://www.drawio.com/blog/entity-relationship-tables
- https://www.drawio.com/blog/crows-foot-notation
- https://www.red-gate.com/blog/vertabelo-tips-good-er-diagram-layout/
- https://github.com/OpenAEC-Foundation/Draw.io-Claude-Skill-Package (ER diagrams)
- https://medium.com/@nini.nandini/comparison-of-erd-notations-crows-foot-vs-chen-vs-uml-d0a6e5a7b480

---

## 1. 表記法の選択

| 表記法 | エンティティ | リレーション | 推奨用途 |
|--------|------------|------------|---------|
| **Crow's Foot（IE）** | テーブル型矩形 | 視覚的シンボル（足・縦線・丸） | **実務・DB設計（最も広く使用）** |
| Chen | 矩形 | ひし形（ダイアモンド） | 概念設計・教育 |
| UML | 3区画クラス矩形 | 数値範囲（0..1, 1..*） | ソフトウェア設計 |

**推奨**: 実務には**Crow's Foot記法**。Draw.ioが標準サポート。

---

## 2. シェイプライブラリの有効化

`More Shapes` > `Software` > `Entity Relation` を有効化 > `Apply`

これでテーブル型シェイプとCrow's Footコネクタが使用可能になる。

---

## 3. テーブル（エンティティ）のスタイル

### コンテナスタイル

```
shape=table;startSize=30;container=1;collapsible=1;childLayout=tableLayout;fixedRows=1;rowLines=0;fontStyle=1;align=center;resizeLast=1;
```

### 属性行スタイル

```
text;strokeColor=none;fillColor=none;align=left;verticalAlign=middle;spacingLeft=4;spacingRight=4;overflow=hidden;rotatable=0;whiteSpace=wrap;html=1;
```

### PK/FKのフォントスタイル

| 種別 | fontStyle値 | 見た目 |
|------|-----------|--------|
| Primary Key | `fontStyle=4;` | 下線 |
| Foreign Key | `fontStyle=2;` | 斜体 |
| PK + FK | `fontStyle=6;` | 下線 + 斜体 |

### テーブルサイズの目安

| 項目 | 推奨値 |
|------|--------|
| 幅 | 200px以上 |
| ヘッダー高さ（startSize） | 30px |
| 各行の高さ | 30px |
| 総高さ | 30 + (属性数 × 30) px |

---

## 4. カラースキーム

### エンティティ種別ごとの推奨色

| エンティティ種別 | fillColor | strokeColor | 用途 |
|---------------|-----------|-------------|------|
| 主要テーブル | `#dae8fc` | `#6c8ebf` | 中心的なエンティティ |
| 副テーブル | `#d5e8d4` | `#82b366` | 補助的なエンティティ |
| 中間テーブル | `#fff2cc` | `#d6b656` | 多対多の連関エンティティ |
| マスタ/ルックアップ | `#e1d5e7` | `#9673a6` | 参照テーブル |
| 外部/未確認 | `#f5f5f5` | `#666666` | 外部システム、未確認 |

### テキスト色

- ヘッダー: `#222222`（真っ黒#000000は避ける）
- 属性: `#333333`

---

## 5. リレーション線（Crow's Foot）

### シンボルの意味

| シンボル | 意味 |
|---------|------|
| 縦線（\|） | 1（one） |
| 丸（○） | 0（zero） |
| 三又（crow's foot） | 多（many） |

### 組み合わせパターン

| 組み合わせ | 意味 | 例 |
|-----------|------|-----|
| \| + \| | 必須1（one and only one） | 社員→部署 |
| ○ + \| | 0または1（zero or one） | 社員→配偶者 |
| ○ + 三又 | 0以上（zero to many） | 顧客→注文 |
| \| + 三又 | 1以上（one to many） | 注文→明細 |

### Draw.ioスタイル設定

| リレーション | startArrow | endArrow |
|-------------|-----------|----------|
| 1対1（必須） | `ERone` | `ERone` |
| 1対多 | `ERone` | `ERmany` |
| 0..1対0..* | `ERzeroToOne` | `ERzeroToMany` |
| 1対多（必須） | `ERmandOne` | `ERoneToMany` |

### コネクタの標準スタイル

```
edgeStyle=entityRelationEdgeStyle;html=1;startFill=0;endFill=0;strokeColor=#666666;
```

**必須ルール**:
- `startFill=0;endFill=0;` を必ず設定（Fill=1だと不正表示）
- `entityRelationEdgeStyle` を使用（`orthogonalEdgeStyle`ではなく）
- ER専用マーカー（`ERone`, `ERmany`等）を使用（`classic`等の汎用矢印は不可）

---

## 6. レイアウトのベストプラクティス

### 7つのガイドライン（Red Gate / Vertabelo）

1. **命名規則の統一**: テーブル名は単数形/複数形を統一。カラム名もパターン統一
2. **線の交差を避ける**: 参照が多いテーブルを中心に配置
3. **色分けの活用**: エンティティ種別をカラーで区別
4. **ショートカットテーブル**: 多く参照されるテーブルのエイリアスを活用
5. **サブジェクトエリア**: 関連エンティティをドメインごとにグループ化
6. **整列機能の活用**: グリッド状に配置、左揃え・上揃えを一貫適用
7. **注釈の追加**: 設計判断の理由をメモとして記載

### 配置の原則

- **視線の流れ**: 左上→右下。主要エンティティを左上に配置
- **多く参照されるテーブルを中心に**: FK参照が集中するテーブルは図の中央付近に
- **グループ化**: 関連テーブルは近くに配置（近接の原則）
- **間隔**: テーブル間は最低50px、グループ間は100px以上

### 避けるべきこと

- リレーション線に矢頭（arrow head）を使わない（双方向の関係を示すため）
- 多対多リレーションをそのまま描かない（中間テーブルで分解）
- 1つの図に15テーブル以上入れない（複数ページに分割）

---

## 7. Draw.io固有の機能

| 機能 | 詳細 |
|------|------|
| SQLインポート | `Arrange` > `Insert` > `From SQL`（MySQL/SQL Server対応、Web版のみ） |
| テンプレート | `Basic`/`Software`カテゴリにER図テンプレートあり |
| 行追加 | Arrangeタブ「Insert Row After/Above」、Ctrl+Enter、Ctrl+D |
| 連関エンティティ | `associativeEntity`シェイプ（多対多の中間テーブル表現） |
| edgeStyle | `entityRelationEdgeStyle`（ER図専用ルーティング） |
| スタイル編集 | シェイプ選択 > Edit > Edit Style で直接編集 |

---

## チェックリスト

### ER図固有
- [ ] Crow's Foot記法を使用している
- [ ] PK=下線、FK=斜体で表現している
- [ ] カーディナリティ（1:N等）が明示されている
- [ ] 多対多は中間テーブルで分解している
- [ ] `entityRelationEdgeStyle`を使用している
- [ ] `startFill=0;endFill=0;`を設定している

### レイアウト
- [ ] 主要エンティティが中央または左上にある
- [ ] 関連テーブルがグループ化されている
- [ ] 線の交差が最小限
- [ ] テーブル間の間隔が均一
- [ ] 1ページ15テーブル以下

### デザイン4原則との統合
- [ ] 近接: 関連テーブルが近くに配置
- [ ] 整列: グリッドで統一的に整列
- [ ] 反復: 同種テーブルが同じスタイル
- [ ] 対比: 主要テーブルが強調されている

---

## 8. 作例（プロジェクト実績ベース）

以下はM3受入検査DBのER図（`docs/missions/m3-incoming-inspection-db/to-be/er-diagram.drawio`）で使用し、VS Code Draw.io拡張で正常表示を確認済みのスタイル。

### グループ背景

関連エンティティをグループ化する背景矩形。

```xml
<mxCell id="master-bg" value="マスタデータ"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#e1d5e7;strokeColor=#9673a6;fontSize=14;fontStyle=1;verticalAlign=top;spacingTop=10;arcSize=4;"
  vertex="1" parent="1">
  <mxGeometry x="40" y="180" width="360" height="420" as="geometry"/>
</mxCell>
```

| グループ種別 | fillColor | strokeColor |
|-------------|-----------|-------------|
| マスタデータ | `#e1d5e7` | `#9673a6` |
| トランザクションデータ | `#dae8fc` | `#6c8ebf` |

### エンティティ（テーブル枠）

角丸ボックス。ヘッダーテキストは `<b>` タグで太字。

```xml
<mxCell id="entity-supplier" value="&lt;b&gt;サプライヤ&lt;/b&gt;"
  style="rounded=1;whiteSpace=wrap;html=1;fillColor=#FFFFFF;strokeColor=#9673a6;fontSize=12;fontStyle=1;verticalAlign=top;spacingTop=6;strokeWidth=2;"
  vertex="1" parent="1">
  <mxGeometry x="60" y="220" width="150" height="130" as="geometry"/>
</mxCell>
```

**サイズ計算**: 高さ = ヘッダー30px + (カラム数 × 22px) + 余白10px

### カラム行（属性）

各カラムは個別の矩形 `mxCell`。高さ22px固定。x座標はエンティティの左端+10px、幅はエンティティ幅-20px。

**PK行**（背景グレー）:
```xml
<mxCell id="attr-supplier-id" value="supplier_id (PK)"
  style="rounded=0;whiteSpace=wrap;html=1;fillColor=#f5f5f5;strokeColor=#9673a6;fontSize=10;align=left;spacingLeft=6;"
  vertex="1" parent="1">
  <mxGeometry x="70" y="250" width="130" height="22" as="geometry"/>
</mxCell>
```

**FK行**（背景青）:
```xml
<mxCell id="attr-part-supplier" value="supplier_id (FK)"
  style="rounded=0;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;fontSize=10;align=left;spacingLeft=6;"
  vertex="1" parent="1">
  <mxGeometry x="240" y="316" width="130" height="22" as="geometry"/>
</mxCell>
```

**通常カラム**（背景白）:
```xml
<mxCell id="attr-supplier-name" value="name（会社名）"
  style="rounded=0;whiteSpace=wrap;html=1;fillColor=#FFFFFF;strokeColor=#9673a6;fontSize=10;align=left;spacingLeft=6;"
  vertex="1" parent="1">
  <mxGeometry x="70" y="272" width="130" height="22" as="geometry"/>
</mxCell>
```

**特殊カラム**（将来拡張=緑、判定結果=黄）:
```xml
<!-- 将来拡張 -->
fillColor=#d5e8d4;strokeColor=#82b366;
<!-- 判定結果 -->
fillColor=#fff2cc;strokeColor=#d6b656;
```

### カラム種別の色分けまとめ

| 種別 | fillColor | strokeColor | 用途 |
|------|-----------|-------------|------|
| PK | `#f5f5f5` | エンティティと同色 | 主キー |
| FK | `#dae8fc` | `#6c8ebf` | 外部キー |
| 通常 | `#FFFFFF` | エンティティと同色 | 通常属性 |
| 将来拡張 | `#d5e8d4` | `#82b366` | 今後追加予定の属性 |
| 判定・結果 | `#fff2cc` | `#d6b656` | 重要な業務判定値 |

### リレーション線

```xml
<mxCell id="rel-supplier-part" value="1:N"
  style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;html=1;endArrow=classic;endFill=1;strokeWidth=2;strokeColor=#6c8ebf;"
  edge="1" parent="1" source="entity-supplier" target="entity-part">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### 座標設計のルール

| 項目 | 値 |
|------|-----|
| エンティティ幅 | 150〜200px |
| カラム行の高さ | 22px |
| カラム行の左マージン | エンティティx + 10px |
| カラム行の幅 | エンティティ幅 - 20px |
| エンティティ間の水平間隔 | 20〜40px（グループ内）|
| グループ間の間隔 | 40〜80px |
| グループ背景の余白 | 上20px（ラベル用）、左右下20px |

### 禁止パターン

| パターン | 問題 |
|---------|------|
| `shape=table;container=0;` に `&#xa;` で改行テキスト詰め込み | テーブルとして機能しない。テキストがはみ出す・重なる |
| `entityRelationEdgeStyle` | VS Code拡張での動作未検証。`orthogonalEdgeStyle` を使う |
| 1つの `mxCell` にカラム全部をテキストで書く | 編集不可、レイアウト崩壊 |

---

*作成: Session 321 (2026-03-27)*
*出典: drawio.com公式、Red Gate、GitHub Draw.io-Claude-Skill-Package*
*作例出典: docs/missions/m3-incoming-inspection-db/to-be/er-diagram.drawio（VS Code動作確認済み）*
