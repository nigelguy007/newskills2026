# Example: Taiwanese Skincare Brand Enters Amazon Japan

## Scenario

**Company**: 森珀自然 (Semper Natural), a niche Taiwanese skincare brand  
**Product**: Centella Repair Serum, 30ml, suggested retail price NT$980  
**Current situation**: Already selling steadily on Shopee Taiwan (蝦皮), and wants to break into Amazon.co.jp in Japan  
**Problem**: The team ran the Taiwan product page through Google Translate and listed it in Japanese as-is. Two months later the conversion rate is 0.8%, far below the 3-4% of comparable products.

The user's question:
> "Our Centella serum is listed on Amazon Japan, but the Japanese is machine-translated and it's selling terribly. Is there any way to optimize it?"

---

## Analysis

### Phase 1: Keyword Research (Japanese Market)

**Original Taiwan-site title** (machine-translation source):
> 積雪草修護精華液 高效保濕 敏感肌適用 30ml
> (Centella Repair Serum, High-Efficacy Moisturizing, Suitable for Sensitive Skin, 30ml)

**Machine-translated Japanese**:
> ツボクサ修復エッセンス 高効率保湿 敏感肌対応 30ml

Problem: "ツボクサ" is a literal rendering of the botanical name for centella (積雪草). Japanese consumers almost never search with this word.

**Local keyword research results** (Google Keyword Planner + Amazon.co.jp search suggest):

| Local keyword | Monthly search volume | Competition | Priority |
|-----------|---------|--------|--------|
| センテラ美容液 | 18,000 | M | 1 |
| ツボクサエキス セラム | 4,200 | L | 1 |
| 敏感肌 美容液 鎮静 | 22,000 | H | 2 |
| バリア修復 セラム | 9,800 | M | 1 |
| CICA 美容液 | 61,000 | H | 2 |

> **Key finding**: The Japanese market refers to the centella ingredient as "CICA" (popularized by the Cicaplast brand) or "センテラ". "CICA美容液" (CICA serum) gets as many as 61,000 searches a month. Competition is fierce, but you must have a presence there. "バリア修復" (barrier repair) is a high-conversion-intent term.

---

### Phase 2: Localizing the Layout and Structure

**Title rewrite logic**:
- The Amazon.co.jp title limit is 500 characters, but the first 80 characters matter most
- Japanese consumers scan in this order: brand name → main ingredient → product form → volume → skin type
- CICA must appear within the first 40 characters

**Optimized title**:
> 【CICA配合】Semper Natural センテラ バリア修復美容液 30ml | 敏感肌・乾燥肌 ツボクサエキス高濃度配合 鎮静 保湿

**Bullet Points rewrite** (Taiwan version vs. Japan version):

| Element | Taiwan-site appeal | Japan localized appeal | Reason for the change |
|------|-----------|--------------|---------|
| Main selling point | 「高效修護受損肌膚」 (efficiently repairs damaged skin) | 「肌バリアを整える処方」 (a formula that restores the skin barrier) | Japanese consumers trust explanations of the scientific mechanism more |
| Ingredient emphasis | 「積雪草萃取」 (centella extract) | 「センテラアジアティカエキス（ツボクサ）高濃度配合」 | Give the full INCI name; Japanese consumers value ingredient transparency |
| Suitable skin types | 「敏感肌適用」 (suitable for sensitive skin) | 「敏感肌・アトピー肌・乾燥による赤み肌に」 | Describing specific symptoms works better than a generic label |
| Trust appeal | 「台灣熱銷商品」 (a best seller in Taiwan) | 「無香料・無アルコール・パラベンフリー」 (fragrance-free, alcohol-free, paraben-free) | Japanese consumers base trust on ingredient safety claims and do not care that a product is "popular overseas" |
| Specification | 「30ml」 | 「30mL（約60日分）」 (about a 60-day supply) | Converting to days of use lowers the cost of the purchase decision |

**Description copy excerpt** (localization demo):

❌ Machine-translated version:
> 本製品は台湾で人気の積雪草エッセンスです。敏感な肌を修復し、保湿効果が高いです。

✅ Localized version:
> センテラアジアティカ（CICA）は、古くからアジアで用いられてきた植物由来成分。肌本来のバリア機能をサポートし、外部刺激による赤みや乾燥をやわらげます。パッチテスト済み・アレルギーテスト実施済み。敏感肌の方にも安心してお使いいただける低刺激処方です。

---

### Phase 3: Cultural Adaptation

| Element | Taiwan market approach | Japan market adjustment | Reason |
|------|------------|------------|------|
| Product images | Close-ups of Taiwanese models, brightly colored backgrounds | White-background main image + ingredient close-up + usage-step images | A white-background main image is best practice on Amazon Japan; Japanese consumers look at how-to-use images |
| Volume label | 30ml | 30mL (note the capitalization; the Japanese standard uses a capital L) | Convention under Japanese measurement law |
| Trust appeal | KOL unboxing recommendations | Dermatologist-supervised / ingredient certification / third-party testing | Japanese consumers trust medical endorsement and do not trust influencer endorsements |
| Packaging information | Traditional Chinese + English | Japanese labeling is mandatory (import regulation requirement) | Japan's Pharmaceuticals and Medical Devices Act (薬機法) requires cosmetics to carry a Japanese-language instruction sheet |
| Price display | NT$980 | ¥3,680 (tax included) | Tax-inclusive pricing is the Japanese e-commerce convention, and Japanese consumers have no intuition for converting from Taiwan dollars |

---

### Phase 4: Quality Assurance Checklist

- [ ] **Native-speaker review**: Have a local Japanese consumer (not an international student, not a Taiwanese living in Japan) review the overall tone and feel of the language
- [ ] **INCI ingredient check**: Confirm that the Japanese name of each ingredient meets JIS standards
- [ ] **Competitor scan**: Analyze the title structure and bullet writing of the top 10 CICA serums on Amazon.co.jp
- [ ] **Fill in backend keywords**: Enter synonyms such as 「シカ 美容液」「鎮静セラム」「赤み ケア 美容液」
- [ ] **Regulatory confirmation**: Confirm whether the cosmetics being imported into Japan have obtained the necessary filings under the Pharmaceuticals and Medical Devices Act (薬機法)
- [ ] **A/B test plan**: Title A (leading with CICA) vs. Title B (leading with バリア修復), run for 4 weeks and compare CTR

---

## Result

```markdown
# Listing Localization: 積雪草修護精華液 → 日本 Amazon

## Keyword Research
| 本地關鍵字 | 月搜尋量 | 競爭度 | 優先級 |
|-----------|---------|--------|--------|
| CICA 美容液 | 61,000 | H | 2（必布局） |
| センテラ美容液 | 18,000 | M | 1（主打） |
| バリア修復 セラム | 9,800 | M | 1（主打） |
| ツボクサエキス セラム | 4,200 | L | 1（長尾） |
| 敏感肌 美容液 鎮静 | 22,000 | H | 2 |

## Localized Listing
- **Title**: 【CICA配合】Semper Natural センテラ バリア修復美容液 30ml | 敏感肌・乾燥肌 ツボクサエキス高濃度配合 鎮静 保湿
- **Bullet Points**:
  - 肌バリアを整えるCICA（センテラアジアティカ）高濃度処方
  - 無香料・無アルコール・パラベンフリー　パッチテスト済み
  - 30mL（約60日分）コスパ重視の集中美容液
  - 皮膚科医監修処方　敏感肌・アトピー肌の赤み・乾燥をやわらげる
  - 全成分開示　INCI名表記あり
- **Description**: センテラアジアティカ由来の鎮静成分が肌バリアをサポート。低刺激処方で敏感肌の方にも。（母語者審稿後最終版）

## Cultural Adaptations
| 元素 | 台灣市場 | 日本市場 | 調整原因 |
|------|---------|---------|---------|
| 成分名稱 | 積雪草萃取 | センテラアジアティカエキス（CICA） | 日本市場通用名稱不同 |
| 信任訴求 | KOL 推薦 | 皮膚科醫師監修 + 成分認證 | 日本消費者信任醫療背書 |
| 容量標示 | 30ml | 30mL 約60日分 | 計量慣例 + 換算使用天數 |
| 圖片風格 | 彩色生活感 | 白底 + 成分特寫 + 使用步驟 | Amazon JP 最佳實踐 |

## QA Checklist
- [ ] 日本母語者（非留學生）審稿完成
- [ ] CICA / センテラ 關鍵字出現在標題前40字元
- [ ] 成分 INCI 名稱符合日本 JIS 標準
- [ ] Backend 關鍵字欄位已填：シカ美容液、鎮静セラム、赤みケア
- [ ] 日文說明書隨附（薬機法合規）
- [ ] 定價改為含稅顯示
- [ ] A/B 測試已排程（CICA主打 vs バリア修復主打）
```

**Expected improvement**: Conversion rate rises from 0.8% to 2.5-3.5% (the industry benchmark). The key driver is that the search-keyword hit rate shifts from 「ツボクサ」 (almost nobody searches for it) to 「CICA / センテラ」 (about 80,000 searches a month on average).
