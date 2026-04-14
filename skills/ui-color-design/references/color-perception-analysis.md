# スペクトラム比較チャートにおける色知覚の問題分析

## 概要

Next.jsで開発中のスペクトラム比較ツールにおいて、赤色の破線がオレンジ色に見える現象について、視覚科学・色彩工学の観点からエビデンスに基づく分析を行い、対処方法を提示する。

**結論：これは正常色覚者でも起こりうる既知の知覚現象であり、色覚異常（色盲）を示すものではない。**

---

## 1. 色の同化効果（Von Bezold Spreading Effect）

### 現象の説明

破線は白背景と色セグメントが交互に並ぶため、白と赤が空間的に混合されて知覚される。これにより赤の彩度が下がり、明るく（＝オレンジ寄りに）見える。実線のオレンジは面積が大きいのでそのまま知覚される一方、破線の赤は「薄まって」オレンジに近づく。

### エビデンス

- **Von Bezold (1874)** が最初に体系的に記述。ラグのデザインにおいて1色を変えるだけで全体の色の見え方が変わることを発見した。
  - 原著: *Die Farbenlehre im Hinblick auf Kunst und Kunstgewerbe* (1874)
  - 参照: https://en.wikipedia.org/wiki/Bezold_effect

- **Oxford Academic - The Oxford Compendium of Visual Illusions (2017)** において、色の同化効果は「ある領域の知覚色がその隣接領域の色に向かってシフトする現象」と定義されている。White's Effect、Monnier-Shevellのリングパターン、ネオンカラースプレッディングなどの特殊ケースも含めて議論されている。
  - 参照: https://academic.oup.com/book/27344/chapter/197068405

- **CVRL (Color & Vision Research Laboratory)** のデモでは、微小なチェッカーボードパターンにおいて、同一の色度座標を持つ色が隣接色の影響で異なって見えることが示されている。
  - 参照: http://www.cvrl.org/gallery/Color-contrast-assimilation.htm

### 今回のチャートとの関連

破線（dash）は白背景と赤セグメントの高空間周波数パターンを構成しており、Von Bezold同化効果の典型的な条件に該当する。赤が白と空間的に平均化され、明度が上昇＋彩度が低下し、オレンジ方向への知覚シフトが起こる。

---

## 2. 空間周波数と同化 vs 対比の切り替え

### 現象の説明

色の文脈効果には同化（assimilation）と対比（contrast）の2種類がある。細い線や高空間周波数パターンでは同化が優勢になり、太い領域や低空間周波数では対比が優勢になる。チャートの破線は高空間周波数に相当するため、赤がオレンジ（隣接色）に同化する方向で知覚がシフトする。

### エビデンス

- **Smith, Jin & Pokorny (2001)** "The role of spatial frequency in color induction." *Vision Research*, 41, 1007-1021 において、等輝度ストライプの幅を変えることで同化から対比への遷移が観察された。約9 cycles/°の細いストライプでは同化、0.7 cycles/°の太いストライプでは対比が生じ、遷移点は約4 cycles/°付近であった。
  - 参照（引用元）: https://jov.arvojournals.org/article.aspx?articleid=2707505

- **Takemura & Kuriki (2020)** "Large enhancement of simultaneous color contrast by white flanking contours." *Scientific Reports*, 10, 18849 では、非常に細い灰色の線がシアン背景上で白い輪郭に挟まれると赤みを帯びて見えるという錯視が報告されており、色のシフトが定量的に測定されている。同化と対比が空間的に同時に作用し、相乗効果を生むことが示された。
  - 参照: https://www.nature.com/articles/s41598-020-77241-5

- **Music et al. (2019)** "A neural field model for color perception unifying assimilation and contrast." *PLOS Computational Biology* では、V1野のニューラルフィールドモデルにより、色空間と物理空間における引力（同化）と斥力（対比）のバランスとして両効果を統一的に説明するモデルが提案されている。
  - 参照: https://pmc.ncbi.nlm.nih.gov/articles/PMC6583951/

- **Soranzo et al. (2020)** の研究では、細い線と細い間隔は同化を引き起こすのに最適であり、太い線と大きな間隔は対比を引き起こすことが示されている。
  - 参照: https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7490546/

### 今回のチャートとの関連

チャートの破線は「細い色セグメント＋白い間隔」の高空間周波数パターンであり、同化が優勢になる条件を完全に満たしている。特にL2グラフでは緑（基準）と赤（比較）の破線が近接しており、赤→緑方向の同化（結果としてオレンジ方向へのシフト）と、緑→赤方向の同化が同時に起こりうる。

---

## 3. 小面積における色弁別能力の低下（Small-Field Tritanopia）

### 現象の説明

視覚刺激が十分に小さくなると、正常色覚者でも色知覚能力が低下する。これは中心窩におけるS錐体（青錐体）の密度が低いことに起因し、特に青-黄軸での弁別が影響を受けるが、全般的な色弁別精度も低下する。

### エビデンス

- **Williams, MacLeod & Hayhoe (1981)** "Foveal tritanopia." *Vision Research*, 21(9), 1341-1356 では、中心窩の約25分角の領域にはS錐体が機能していないことが示唆されている。
  - 参照: https://www.sciencedirect.com/science/article/abs/pii/0042698981902418

- **Hartridge (1945) / Lakowski (1990)** の研究では、色覚検査において刺激の視角が小さくなるとトリタン方向のエラーが増加することが示されている。この現象は「small-field tritanopia」と呼ばれ、正常色覚者に普遍的に見られる。
  - PubMed参照: https://pubmed.ncbi.nlm.nih.gov/2371065/

- **NCBI Bookshelf - Procedures for Testing Color Vision** では、色弁別能力は若年成人の20代前半がピークであり、25歳以降は徐々に低下すること、特に青-黄軸の弁別が赤-緑軸より影響を受けやすいことが記述されている。
  - 参照: https://www.ncbi.nlm.nih.gov/books/NBK217820/

### 今回のチャートとの関連

チャートの線幅は1-2px程度と推定され、通常の視距離では非常に小さい視角に相当する。この条件では色弁別精度が低下し、赤とオレンジの差異が知覚しにくくなる。

---

## 4. ディスプレイのサブピクセルレンダリングの影響

### 現象の説明

LCD/OLEDディスプレイでは各ピクセルがR・G・Bのサブピクセルで構成される。1-2px幅の細い線では、アンチエイリアシングやサブピクセル配置の影響で、意図した色と実際の物理的表示色にずれが生じることがある。

### エビデンス

- **Wikipedia - Subpixel rendering** では、サブピクセルレンダリングにおいて「フィルタリングなしでサブピクセルカバレッジを使用すると、特に細い要素をレンダリングする際に深刻なカラーフリンジが発生しうる」と記述されている（FreeType実装の文脈）。
  - 参照: https://en.wikipedia.org/wiki/Subpixel_rendering

- **FreeType API Reference - Subpixel Rendering** では、ClearType方式のLCDレンダリングがストライプの解像度を3倍にする際、フィルタリングされていないサブピクセルカバレッジは深刻な色のにじみを生じさせることが技術的に説明されている。
  - 参照: http://freetype.org/freetype2/docs/reference/ft2-lcd_rendering.html

### 今回のチャートとの関連

チャートライブラリ（Rechartsなど）がSVGまたはCanvasで描画する線は、ブラウザのアンチエイリアシング処理を受ける。1px幅の赤い破線では、サブピクセルレベルでの色表現が不完全になり、特にオレンジ系の実線と隣接する場合に色の区別がさらに困難になりうる。

---

## 5. 色覚異常の可能性について

### 評価

赤とオレンジの混同は1型色覚（protanopia/protanomaly）や2型色覚（deuteranopia/deuteranomaly）でも起こりうるが、今回の状況は以下の条件がすべて重なっている：

- 破線による高空間周波数パターン（同化効果の最適条件）
- 細い線幅（小面積での色弁別低下）
- 赤とオレンジの隣接（色相環で近い色同士）
- 白背景との交互配置（明度方向の同化）

これらは正常色覚者でも十分に赤→オレンジの知覚シフトを引き起こす条件である。

### 確認方法（任意）

気になる場合は以下のテストで色覚をセルフチェックできる：

- **Colorlite Online Color Blind Test**: https://www.colorlitelens.com/color-blindness-test.html
- **Farnsworth-Munsell 100 Hue Test（オンライン版）**: 上記サイト内にも含まれる
- **石原式色覚検査**: 眼科で受検可能

### エビデンス

- **Colour Blind Awareness** によれば、1型色覚では黒と暗赤色、暗褐色と暗緑色・暗橙色の混同が起こりやすく、2型色覚では中間の赤と中間の緑・茶色、明るい緑と黄色の混同が起こりやすい。
  - 参照: https://www.colourblindawareness.org/colour-blindness/types-of-colour-blindness/

---

## 6. 対処方法（Next.js実装面）

以下はWCAG 2.1ガイドラインおよびデータビジュアライゼーションのアクセシビリティベストプラクティスに基づく改善策である。

### 6.1 色の選択を変える

赤（`#FF0000`系）とオレンジ（`#FF8C00`系）は色相環で近接しており、特に細い線では混同しやすい。

**推奨案:**
- L2比較線を **マゼンタ寄りの赤**（例: `#C2185B`, `#D32F2F`）に変更
- またはオレンジ側を **黄色寄り**（例: `#F57F17`）にして色相差を拡大

### 6.2 色以外のエンコーディングを追加する

WCAG 2.1 Success Criterion 1.4.1「色の使用」では、色だけを情報伝達の唯一の視覚的手段として使用してはならないと規定されている。

**推奨案:**
- 線種を明確に差別化（実線、破線、点線、一点鎖線）
- データポイントにマーカー形状を追加（丸、四角、三角、菱形）
- 可能であれば直接ラベリング（凡例に加え、線の端にラベルを配置）

**エビデンス:**
- WCAG 2.1 SC 1.4.1: https://wcag.dock.codes/documentation/wcag141/
- Penn State Accessibility: "Supplement color-coding of charts with texture, differences in line style, text in graphs or different shades of color to improve accessibility for colorblind users."
  - 参照: https://accessibility.psu.edu/images/charts/
- Smashing Magazine (2024): グラフ要素は隣接要素に対して最低3:1のコントラスト比が必要であり、色以外のエンコーディング（二重符号化）が推奨される。
  - 参照: https://www.smashingmagazine.com/2024/02/accessibility-standards-empower-better-chart-visual-design/

### 6.3 線を太くする

線幅を2-3px以上にすることで、色の面積が増加し知覚精度が向上する。

**エビデンス:**
- W3C Low Vision Accessibility Task Force: 3 CSS px以上の線幅では3:1のコントラスト比で十分だが、2px以下の線は4.5:1以上のコントラスト比が必要とされる。
  - 参照: https://www.w3.org/WAI/GL/low-vision-a11y-tf/wiki/Informational_Graphic_Contrast_(Minimum)

### 6.4 背景色の調整

純白背景だと同化効果（Von Bezold effect）が強く出る。ごく薄いグレー（例: `#F5F5F5`, `#FAFAFA`）にすると白との同化が緩和される。

### 6.5 コントラスト比の確認

各線色と背景色のコントラスト比をWCAG 2.1基準で確認する：
- グラフ要素: 背景に対して **3:1以上**（WCAG SC 1.4.11 Non-text Contrast）
- 隣接する線同士: 互いに十分な色差を確保

**ツール:**
- WebAIM Contrast Checker: https://webaim.org/resources/contrastchecker/
- Adobe Color（色覚シミュレーション付き）: https://color.adobe.com/
- Coolors Color Blindness Simulator: https://coolors.co/

---

## 参考文献一覧

| # | 著者/出典 | タイトル | URL |
|---|----------|---------|-----|
| 1 | Wikipedia | Bezold effect | https://en.wikipedia.org/wiki/Bezold_effect |
| 2 | Oxford Academic (2017) | Color Assimilation - The Oxford Compendium of Visual Illusions | https://academic.oup.com/book/27344/chapter/197068405 |
| 3 | CVRL | Colour contrast and assimilation | http://www.cvrl.org/gallery/Color-contrast-assimilation.htm |
| 4 | Nature Scientific Reports (2020) | Large enhancement of simultaneous color contrast by white flanking contours | https://www.nature.com/articles/s41598-020-77241-5 |
| 5 | PLOS Computational Biology (2019) | A neural field model for color perception unifying assimilation and contrast | https://pmc.ncbi.nlm.nih.gov/articles/PMC6583951/ |
| 6 | PMC (2020) | Depth Plane Separation Affects Both Lightness Contrast and Assimilation | https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7490546/ |
| 7 | ARVO Journals (2018) | The effect of luminance differences on color assimilation | https://jov.arvojournals.org/article.aspx?articleid=2707505 |
| 8 | ScienceDirect (1981) | Foveal tritanopia | https://www.sciencedirect.com/science/article/abs/pii/0042698981902418 |
| 9 | PubMed (1990) | The role of small-field tritanopia in two measures of colour vision | https://pubmed.ncbi.nlm.nih.gov/2371065/ |
| 10 | NCBI Bookshelf | Classification of Color Vision Defects | https://www.ncbi.nlm.nih.gov/books/NBK217820/ |
| 11 | Wikipedia | Subpixel rendering | https://en.wikipedia.org/wiki/Subpixel_rendering |
| 12 | FreeType | Subpixel Rendering API Reference | http://freetype.org/freetype2/docs/reference/ft2-lcd_rendering.html |
| 13 | Colour Blind Awareness | Types of Colour Blindness | https://www.colourblindawareness.org/colour-blindness/types-of-colour-blindness/ |
| 14 | Smashing Magazine (2024) | How Accessibility Standards Can Empower Better Chart Visual Design | https://www.smashingmagazine.com/2024/02/accessibility-standards-empower-better-chart-visual-design/ |
| 15 | Penn State | Charts & Accessibility | https://accessibility.psu.edu/images/charts/ |
| 16 | WCAG | SC 1.4.1 Use of Color | https://wcag.dock.codes/documentation/wcag141/ |
| 17 | W3C | Informational Graphic Contrast (Minimum) | https://www.w3.org/WAI/GL/low-vision-a11y-tf/wiki/Informational_Graphic_Contrast_(Minimum) |

---

*作成日: 2026-03-16*
