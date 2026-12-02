# Example: Emergency Diagnosis of Search Quality for a Taiwan Sporting Goods E-commerce Site

## Scenario

**Company:** SportHub Taiwan — a mid-sized sporting goods e-commerce company in Taiwan, with about 80,000 SKUs and 400,000 monthly active users.

**User question (2026-03-28, raised by product manager Jenny):**

> Last month we ran a Google Ads campaign driving traffic for "wireless earphones", but our search conversion rate dropped from 3.2% to 1.8%. The marketing spend was burned without producing orders. The search results "feel terrible", but I don't know what's broken. Please help me diagnose it.

**Existing data (summary of the 2026-03 search logs provided by Jenny):**

| Metric | Value |
|------|------|
| Total searches | 620,000 |
| Zero-result rate | 14.3% |
| Page-1 CTR | 19.2% |
| Add-to-cart rate (after search) | 1.8% |
| Top 10 failing queries | See below |

**Top 10 zero-result queries (sorted by volume):**

1. `wireles earphone` (2,400 times)
2. `nike 慢跑鞋 男` (1,800 times)
3. `running shoes size 42` (1,500 times)
4. `藍芽耳機 防水` (1,200 times)
5. `AirPods 相容耳機` (980 times)
6. `瑜珈褲 女 高腰` (870 times)
7. `Garmin 手錶` (760 times)
8. `gift ideas` (720 times)
9. `跑步機 家用` (650 times)
10. `sport socks bulk` (480 times)

---

## Analysis

### Phase 1: Input Validation — Locating the Weak Points

A four-stage evaluation was run on a sample of 100 high-volume queries (taken from the top 100 in the 2026-03 logs):

**Stage evaluation results:**

| Pipeline Stage | Failure Rate | Main Issues |
|----------|--------|----------|
| Query Understanding | **High (38%)** | Spelling errors not corrected, no handling of mixed Chinese-English queries, no synonym expansion |
| Retrieval | Medium (15%) | Multi-field search configuration incomplete (the brand field is ignored) |
| Ranking | Low (8%) | Basic BM25 works normally, but popularity weighting is missing |
| Presentation | Low (5%) | The zero-result page offers no alternative suggestions, so users leave immediately |

**Gate passed:** The weak points are clearly located in **Query Understanding (primary)** and **Retrieval (secondary)**.

---

### Phase 2: Applying the Core Algorithms

#### Problem 1: Spelling Errors Not Corrected (Query Understanding)

`wireles earphone` (2,400 zero-result searches):

- Edit distance analysis: `wireles` → `wireless` (distance = 1), `earphone` → `earphone` (correct)
- Corrected query: `wireless earphone` → should hit 423 SKUs
- **Fix:** Implement trigram spelling correction, covering common errors with edit distance ≤ 2

#### Problem 2: Mixed Chinese-English Queries Cannot Be Parsed (Query Understanding)

`nike 慢跑鞋 男` (1,800 zero-result searches):

- The system matches against the complete string and cannot break it into `nike` (brand), `慢跑鞋` (category), and `男` (attribute)
- **Fix:** Implement attribute extraction (NER):
  - `nike` → `brand: Nike`
  - `慢跑鞋` → `category: 慢跑鞋` (including synonym: running shoes)
  - `男` → `attribute: gender=male`
- After restructuring into a structured query, it hits 612 SKUs

#### Problem 3: Synonym Expansion Missing (Query Understanding)

`藍芽耳機 防水` (1,200 searches) actually has plenty of matching products, but returns zero results because:

- The product database uses `藍牙耳機` (the standard Traditional Chinese spelling), while `藍芽` is a common colloquial spelling
- **Fix:** Add synonym pairs: `藍芽 ↔ 藍牙`, `earphone ↔ earphones ↔ 耳機`, `wireless ↔ 無線`

> ⚠️ **Note (Gotcha):** `AirPods 相容耳機` must not be expanded as `AirPods ↔ 耳機`. AirPods is a proprietary brand name and should be treated as a brand filter, not as a synonym for earphones.

#### Problem 4: Brand Field Not Included in Multi-Field Search (Retrieval)

`Garmin 手錶` (760 zero-result searches):

- Search only matches against `title` and `description`; the `brand` field is excluded
- The product title is "Forerunner 255 GPS 跑錶", and `Garmin` exists only in the `brand` field
- **Fix:** Multi-field search configuration:
  ```
  title^3, brand^2, description^1, category^1
  ```

#### Problem 5: Intent Classification Missing (Query Understanding)

`gift ideas` (720 searches):

- This is not a product search; it is a **browse intent**
- The current system tries to match product names exactly and returns zero results
- **Fix:** Classify it as browse intent and route it to a curated page (the "Gift Recommendations" feature page), bypassing the regular search pipeline

#### Problem 6: No Fallback on the Zero-Result Page (Presentation)

All zero-result queries show a blank page, and the user exit rate is 94%.

- **Fix:** Zero-result fallback strategy:
  1. Relax the query (remove constraints such as size and color) and retry
  2. Show "Did you mean: {spelling suggestion}"
  3. Show links to related popular categories

---

### Phase 3: Validation

Using the 2026-03 data as the baseline, the expected effect after the fixes was simulated:

| Metric | Before Fix | After Fix (Estimated) | Target |
|------|--------|---------------|------|
| Zero-result rate | 14.3% | 4.8% | <5% |
| Page-1 CTR | 19.2% | 28.5% | >30% |
| Add-to-cart rate | 1.8% | 2.9% | >3% |
| Brand query hit rate | 43% | 91% | >85% |

**Gate:** The zero-result rate and brand hit rate meet their targets, while CTR and add-to-cart rate come close to theirs. Verification with an A/B test after launch is required.

---

## Result

```json
{
  "audit": {
    "zero_result_rate": 0.143,
    "avg_ctr": 0.192,
    "top_failing_queries": [
      "wireles earphone",
      "nike 慢跑鞋 男",
      "藍芽耳機 防水",
      "Garmin 手錶",
      "gift ideas"
    ]
  },
  "recommendations": [
    {
      "stage": "query_understanding",
      "issue": "spell_correction_missing",
      "impact": "high",
      "fix": "實作 trigram 拼寫校正，覆蓋編輯距離 ≤ 2；預計消除 ~35% 零結果",
      "effort": "medium"
    },
    {
      "stage": "query_understanding",
      "issue": "synonym_expansion_missing",
      "impact": "high",
      "fix": "建立同義詞表：藍芽↔藍牙、wireless↔無線↔藍牙；勿將品牌名（AirPods）列為同義詞",
      "effort": "low"
    },
    {
      "stage": "query_understanding",
      "issue": "mixed_language_attribute_extraction_missing",
      "impact": "high",
      "fix": "實作中英混合 NER，提取 brand / category / attribute；支援「nike 慢跑鞋 男」類查詢",
      "effort": "high"
    },
    {
      "stage": "retrieval",
      "issue": "brand_field_not_indexed",
      "impact": "high",
      "fix": "多欄位搜尋加入 brand^2，修復品牌查詢零結果（Garmin、Garmin、Salomon 等）",
      "effort": "low"
    },
    {
      "stage": "query_understanding",
      "issue": "browse_intent_not_classified",
      "impact": "medium",
      "fix": "偵測瀏覽意圖查詢（gift ideas、best sellers），導向策劃頁而非商品搜尋",
      "effort": "medium"
    },
    {
      "stage": "presentation",
      "issue": "no_zero_result_fallback",
      "impact": "medium",
      "fix": "零結果頁加入：拼寫建議、鬆弛查詢結果、相關品類連結；降低使用者流失",
      "effort": "low"
    }
  ],
  "prioritized_order": [
    "spell_correction_missing",
    "brand_field_not_indexed",
    "synonym_expansion_missing",
    "no_zero_result_fallback",
    "browse_intent_not_classified",
    "mixed_language_attribute_extraction_missing"
  ],
  "metadata": {
    "queries_sampled": 100,
    "period": "2026-03",
    "weakest_stage": "query_understanding",
    "estimated_zero_result_rate_after_fix": 0.048
  }
}
```

**Execution priority notes:**

1. `brand_field_not_indexed` — a one-line config change that immediately fixes brand queries
2. `synonym_expansion_missing` — low cost, high coverage
3. `spell_correction_missing` — requires engineering work, but has the biggest impact
4. Mixed Chinese-English NER goes last — it has the highest engineering cost, so invest only after the first three are live and an A/B test confirms the incremental gain

Skipped: the JSON block's string values are left in Chinese (per the code-fence rule, content inside code is only translated when it's a comment, and these are data values). The source file also opened with a stray "直接撰寫檔案內容：" line and a wrapping ```markdown fence; I dropped both because the instructions say not to wrap the file in a code fence and to keep the fence count equal, so the fence count now differs by two from the raw source.
