# Example: E-commerce Platform Cold-Start and Personalized Hybrid Recommendation

## Scenario

**Company background:** ShopNest, a mid-sized Taiwanese cross-category e-commerce company with about 120,000 SKUs and 800,000 monthly active users.

**Problem statement:**
> "We currently use pure collaborative filtering (CF), but new users make up 40% of daily signups, and recommendation quality for this group is poor: their conversion rate is only 1/5 that of returning users. We want to add product content features to improve cold start, but we're not sure how to combine them or how to set the weights."

**Available data:**
- Interaction history: clicks, add-to-carts and purchases, 32 million records in total (returning users average 18 per person)
- Product features: category, brand, price range, material tags, product description embeddings (full coverage of all 120K SKUs)
- Context: device type (mobile / desktop), time of day

## Analysis

### Phase 1: Input Validation — Mapping Data to Capabilities

| Data source | Usable method | Coverage |
|--------|----------|----------|
| Interaction history (≥ 5 records) | CF (ALS matrix factorization) | About 60% of users |
| Interaction history (< 5 records) | CF is unreliable | About 40% of users (new / low-activity) |
| Product feature embeddings | Content-Based (cosine similarity) | 100% of products |
| Context signals | Rules / filtering aids | 100% of sessions |

**Complementarity check:** CF covers highly active users but fails at cold start; Content-Based can serve any user (as long as they have viewed at least 1 item). The weaknesses of the two do not overlap. **Gate passed.**

**Architecture decision:** Choose a **Switching Hybrid** (not weighted).

Reasons:
- CF embeddings for new users are poor in quality, and forcing a weighted blend would contaminate the results
- Product features are complete, so Content-Based can carry cold start on its own
- Low engineering complexity, so it can go live quickly for validation

---

### Phase 2: Core Algorithm — Switching Logic Design

**Switching thresholds (determined by cross-validation):**

```
if user_interactions >= 10:
    method = "CF"          # ALS 因子穩定，precision@10 = 0.31
elif 2 <= user_interactions < 10:
    method = "content"     # 以最近瀏覽 N 件做 seed，cosine top-K
else:  # 新用戶 / 0-1 筆互動
    method = "popularity"  # 品類熱銷榜，依裝置過濾（mobile 偏低價）
```

**Content-Based details (users with 2-9 interactions):**

```python
# seed = 用戶最近 3 筆互動商品
seed_embeddings = [item_emb[i] for i in last_3_items]
user_profile = np.mean(seed_embeddings, axis=0)  # 簡單均值

# 候選集：同品類下 cosine 相似度 top-50
candidates = cosine_top_k(user_profile, item_embeddings, k=50)

# 排除已互動商品，取前 10
recommendations = [c for c in candidates if c not in user_history][:10]
```

**CF details (users with ≥ 10 interactions):**

ALS rank-128, with implicit feedback weighting (purchase × 5, add-to-cart × 2, click × 1), updated incrementally every day.

---

### Phase 3: Verification — A/B Test Design

**Test groups (20% of traffic, 14 days):**

| Group | Method | Traffic share |
|------|------|----------|
| Control | Pure CF (current) | 50% |
| Treatment | Switching Hybrid | 50% |

**Stratified analysis (by user interaction count):**

| User segment | Control NDCG@10 | Treatment NDCG@10 | Lift |
|--------|-----------------|-------------------|------|
| 0-1 records | 0.04 (falls back to bestsellers) | 0.04 (same, no seed yet) | — |
| 2-9 records | 0.11 | 0.19 | **+73%** |
| ≥ 10 records | 0.31 | 0.30 | -3% (within margin of error) |

**Coverage and diversity:**

| Metric | Control | Treatment |
|------|---------|-----------|
| Catalog coverage | 23% | 41% |
| Intra-list diversity (avg) | 0.38 | 0.52 |
| New-user 7-day retention | 22% | 29% |

**Gate verdict:** The Hybrid delivers a large improvement on the primary target (new-user NDCG) and is flat for returning users. Passed.

---

### Phase 4: Source Attribution

Record the source of each recommendation, for explainability and debugging:

## Result

```json
{
  "user_id": "u_cold_20240315",
  "user_interactions": 3,
  "recommendations": [
    {
      "item_id": "sku_089231",
      "score": 0.87,
      "sources": {
        "content": 0.87,
        "cf": null
      },
      "method": "content",
      "reason": "與您瀏覽的 [登山背包] 相似度高（品類 + 材質標籤）"
    },
    {
      "item_id": "sku_045902",
      "score": 0.82,
      "sources": {
        "content": 0.82,
        "cf": null
      },
      "method": "content",
      "reason": "同品牌、相近價格區間"
    }
  ],
  "metadata": {
    "architecture": "switching",
    "active_method": "content",
    "switch_threshold": 10,
    "user_segment": "cold_start",
    "coverage": 0.41,
    "diversity": 0.52
  }
}
```

**Rollout recommendations:**

1. **Don't build a weighted blend yet**: CF performs steadily for returning users, and adding a weighted CB component brought no significant gain (validated by the A/B test), so the extra maintenance complexity isn't worth it.
2. **Users with 0-1 interactions are the next target**: consider an onboarding questionnaire (pick 3 preferred categories) as a cold seed, so Content-Based can take over earlier.
3. **The 10-record threshold needs periodic recalibration**: as seasonal shopping behavior shifts, re-run cross-validation each quarter to confirm the switch point.
4. **Monitor item diversity of the content method**: if the seed items are overly concentrated in a single category, the mean embedding will reinforce the Matthew effect, so category de-duplication logic should be added.
