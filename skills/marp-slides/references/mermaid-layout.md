# Mermaid横並びレイアウト詳細ガイド

## 課題

- Mermaidのsubgraphが縦長になってしまう
- スライドに適した横長レイアウトにしたい

## 解決策

**`flowchart TD`** + **subgraph間矢印削除** + **逆順記述** = **横並び配置実現**

---

## 重要ルール

1. **`flowchart TD`を使用** - LRではない
2. **subgraph間の矢印は削除** - 縦配置の原因になる
3. **subgraph内の矢印は維持** - 処理順序表現
4. **逆順で記述** - 右端→左端の順

---

## 成功パターン

### 2つのsubgraph横並び

```mermaid
flowchart TD
    subgraph "右側処理"
        C[処理結果]
        D[出力データ]
        C --> D
    end

    subgraph "左側処理"
        A[入力データ]
        B[変換処理]
        A --> B
    end
```

### 3つのsubgraph横並び

```mermaid
flowchart TD
    subgraph "処理3（右端）"
        G[最終処理]
        H[出力]
        G --> H
    end

    subgraph "処理2（中央）"
        D[中間処理]
        E[変換]
        F[検証]
        D --> E --> F
    end

    subgraph "処理1（左端）"
        A[入力]
        B[前処理]
        C[準備]
        A --> B --> C
    end
```

### 4つのsubgraph横並び

```mermaid
flowchart TD
    subgraph "PX4統合・制御"
        H[uXRCE-DDS Client]
        I[MAVLink変換]
        J[EKF2統合]
        H --> I --> J
    end

    subgraph "Bridge変換処理"
        F[メッセージ変換]
        G[DDS Publisher]
        F --> G
    end

    subgraph "ROS1メッセージ処理"
        D[PoseStamped]
        E[Subscriber Node]
        D --> E
    end

    subgraph "入力・SLAM処理"
        A[カメラ入力]
        B[SLAM処理]
        C[統合処理]
        A --> B --> C
    end

    style A fill:#E8F5E8,color:#000000
    style C fill:#FFE4B5,color:#000000
    style J fill:#E0E0E0,color:#000000
```

---

## 失敗パターン

### NG: flowchart LR使用

```mermaid
flowchart LR  // ← 縦並びになってしまう
```

### NG: subgraph間矢印あり

```mermaid
flowchart TD
    subgraph "処理1"
        A --> B
    end
    subgraph "処理2"
        C --> D
    end
    B --> C  // ← この矢印で縦配置になる
```

### NG: 順番通り記述

```mermaid
flowchart TD
    subgraph "処理1（左端にしたい）"  // ← 最初に書くと右端になる
        A --> B
    end
    subgraph "処理3（右端にしたい）"  // ← 最後に書くと左端になる
        E --> F
    end
```

---

## 技術仕様

- `flowchart TD`: subgraphが横並び（left-to-right）配置
- `flowchart LR`: subgraphが縦並び（top-to-bottom）配置
- 親の方向と**直交**して配置される仕様
- **最後に記述したsubgraphが左端**に配置

---

## 記述手順

1. **配置計画**: 最終的な横並び順序を決める（左→右）
2. **逆順で記述**: 右端から左端の順でsubgraphを記述
3. **矢印設定**: subgraph内は自由、subgraph間は削除
4. **スタイル設定**: 色分けで役割を明確化
