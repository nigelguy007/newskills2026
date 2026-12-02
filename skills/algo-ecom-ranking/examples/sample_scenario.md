# Example: Rebuilding Search Ranking for a Taiwanese Outdoor Gear Platform

## Scenario

**Company:** OutdoorHub TW (a mid-sized Taiwanese outdoor sports e-commerce site, about 1.8 million searches per month)
**Timeframe:** Q1 2026

Engineer Jenny comes to you:

> "Our search currently runs on BM25 only. When someone searches '登山背包 40L' (40L hiking backpack), the top result is an old product with 2 units left in stock, only 12 reviews, and no updates in three years. Meanwhile several newer products have a higher CTR and add-to-cart rate, but they're stuck on pages 8 and 9. The boss says we need to do learning-to-rank this season, but I'm not sure where to start. All I have is 90 days of click and purchase logs."

Available data:
- Click log: 90 days, about 2.2M impression records
- Conversion log: same period, about 68K orders
- Total products: about 42,000 SKUs
- Existing fields: BM25 score, brand, category, price, rating, review count, stock status, listing date

---

## Analysis

### Phase 1: Input Validation — Confirm the Prerequisites

**30-day minimum threshold check:**

| Metric | Threshold | Current | Pass? |
|--------|-----------|---------|-------|
| Days of click log | ≥ 30 days | 90 days | ✅ |
| Impression records | ≥ 100K | 2.2M | ✅ |
| Conversion records | ≥ 5K | 68K | ✅ |
| Feature coverage | ≥ 80% of SKUs have complete features | 22% of review counts missing | ⚠️ Needs imputation |

**Handling missing review counts:** Fill missing values with the median of the same category (hiking backpacks = 34 reviews), and add a boolean feature `has_reviews` so the model can learn the effect of missingness on its own.

**Gate passed:** There is enough data to enter the LTR pipeline.

---

### Phase 2: Core Algorithm

#### Step 1 — Rule-Based Baseline (ship first, to serve as the A/B control group)

Hand-tune weights to quickly replace pure BM25:

```
score_baseline = 0.40 × bm25_norm
              + 0.25 × ctr_30d_norm
              + 0.20 × rating_norm
              + 0.10 × review_count_norm
              + 0.05 × recency_norm
```

- `bm25_norm`: BM25 score min-max normalized to [0, 1]
- `ctr_30d_norm`: Click-through rate for that query over the past 30 days, smoothed (Bayesian average, prior = category mean)
- `recency_norm`: Listed < 90 days scores 1.0, > 365 days scores 0.2, linearly interpolated in between

**Inventory rules (hard filter, not part of the score):**
- Stock = 0: remove outright
- Stock ≤ 3: demote by 3 positions

---

#### Step 2 — Building LTR Training Data

Build (query, product, label) triples from the 90-day impression/click logs:

| Event type | Label value | Notes |
|------------|-------------|-------|
| Purchase | 3 | Strongest positive signal |
| Add to cart | 2 | Moderate positive signal |
| Click | 1 | Weak positive signal |
| Impression without click | 0 | Negative signal |

**Position Debiasing (this is the critical step that is most often skipped):**

Under the old BM25 ranking, the product at position 1 naturally gets more clicks, regardless of product quality. If you don't correct for this, the model will simply learn that "whatever the old model ranked first should keep ranking first" — which is exactly the root cause of the problem Jenny described.

```python
# Inverse Propensity Weighting
# propensity[k] = estimated probability of being clicked at position k (independent of content)
# Estimated from pair-wise AB experiments or result randomization
sample_weight = 1.0 / propensity[position]
```

OutdoorHub has no historical data from randomization experiments. The workaround: use an **examination propensity model** (assuming propensity ∝ 1/log(1+position)) as an approximate estimate, and next quarter run a result-randomization experiment on 10% of traffic to obtain the real estimates.

---

#### Step 3 — Feature Engineering (for each query-product pair)

```
Text matching:
  - bm25_score (raw BM25 score)
  - title_exact_match (whether the query terms appear in full in the title)
  - brand_match (whether the query mentions the brand name)

Behavioral signals:
  - ctr_7d, ctr_30d, ctr_90d (three time windows)
  - add_to_cart_rate_30d
  - conversion_rate_30d (with Bayesian smoothing)

Product quality:
  - avg_rating
  - review_count (log-transformed)
  - has_reviews

Commercial signals:
  - price_rank_in_category (price percentile within the category)
  - inventory_level (binned: 0/1-5/6-20/20+)
  - days_since_listed (new-product boost)
```

---

#### Step 4 — LambdaMART Training

```python
import lightgbm as lgb

params = {
    "objective": "lambdarank",
    "metric": "ndcg",
    "ndcg_eval_at": [5, 10],
    "num_leaves": 63,
    "learning_rate": 0.05,
    "n_estimators": 500,
    "min_child_samples": 20,   # prevent overfitting on low-impression queries
}

model = lgb.LGBMRanker(**params)
model.fit(
    X_train, y_train,
    group=train_query_sizes,
    sample_weight=ipw_weights,   # position debiasing
    eval_set=[(X_val, y_val)],
    eval_group=[val_query_sizes],
)
```

Training set: first 75 days; validation set: last 15 days (split by time to avoid data leakage)

---

#### Step 5 — Blending in Business Boosts

```
final_score = 0.85 × ltr_score_norm + 0.15 × business_boost
```

`business_boost` components:
- Gross margin > 35%: +0.05
- Brand advertising contract (sponsored): +0.10, and labeled "Sponsored" on the results page
- Current-season new arrivals (< 30 days): +0.03

> **Note:** Sponsored results must be clearly separated from and labeled apart from organic results, to avoid eroding user trust.

---

### Phase 3: Verification

**Offline evaluation (15-day validation set):**

| Metric | BM25 Baseline | Rule-Based | LambdaMART |
|--------|---------------|------------|------------|
| NDCG@5 | 0.51 | 0.61 | 0.71 |
| NDCG@10 | 0.48 | 0.58 | 0.68 |
| MRR | 0.44 | 0.55 | 0.64 |

LambdaMART improves NDCG@10 over BM25 by +41.7%, passing the gate.

**Planned A/B test (2 weeks after launch):**
- Control: BM25 (30% of traffic)
- Treatment A: Rule-Based (30% of traffic)
- Treatment B: LambdaMART (40% of traffic)
- Primary metric: GMV per search (revenue per search)
- Secondary metrics: CTR@5, conversion rate, post-search bounce rate

---

## Result

### Example Ranking Output

Query: `"登山背包 40L"`

```json
{
  "results": [
    {
      "product_id": "P00841",
      "rank": 1,
      "final_score": 0.89,
      "components": {
        "relevance": 0.82,
        "popularity": 0.91,
        "quality": 0.88
      }
    },
    {
      "product_id": "P02203",
      "rank": 2,
      "final_score": 0.84,
      "components": {
        "relevance": 0.90,
        "popularity": 0.74,
        "quality": 0.85
      }
    },
    {
      "product_id": "P00117",
      "rank": 3,
      "final_score": 0.79,
      "components": {
        "relevance": 0.78,
        "popularity": 0.80,
        "quality": 0.81
      }
    }
  ],
  "metadata": {
    "query": "登山背包 40L",
    "model": "lambdamart",
    "ndcg_at_10": 0.68,
    "total_candidates": 312,
    "out_of_stock_removed": 18
  }
}
```

The old BM25 top result (P00553, 2 units in stock, 12 reviews) has dropped to rank 19; P00841 (CTR 0.14, add-to-cart rate 0.08), previously buried on page 8, has risen to rank 1.

### Action List for Jenny

1. **Immediately:** Deploy the Rule-Based ranker to replace pure BM25; expected to go live in 1 day
2. **Within 2 weeks:** Finish LambdaMART training and start the A/B test
3. **Next quarter:** Run a result-randomization experiment on 10% of traffic to get real propensity estimates and improve debiasing
4. **Long term:** Consider splitting models by category (ranking logic differs significantly between hiking gear, apparel, and camp cooking equipment)
