# Example: Real-Time Next-Item Recommendations for an Anonymous Browser on a Sporting Goods E-commerce Site

## Scenario

**Company:** SportZone Taiwan (sporting goods e-commerce)  
**Situation:** A visitor who is not logged in has been browsing on a phone for about 8 minutes and has clicked a few running-related pages. A front-end engineer needs to show a "You might also like" recommendation module in the right-hand sidebar in real time while the user stays on a product page.

**User's question:**
> I have an anonymous session with the sequence `[category_running, product_brooks_ghost, product_asics_gel_kayano, product_socks_dryfit]`. What is the next item according to a Markov model? The transition matrix was trained on the past 30 days of session logs.

---

## Analysis

### Phase 1: Input Validation

Raw session (session_id: `anon_5f3a1c`):

| Order | Event | timestamp |
|------|------|-----------|
| 1 | `category_running` | 14:02:11 |
| 2 | `product_brooks_ghost` | 14:03:45 |
| 3 | `product_asics_gel_kayano` | 14:05:22 |
| 4 | `product_socks_dryfit` | 14:09:58 |

- Session length = 4 (≥ 3, passes the gate)
- The largest gap is 4 minutes 36 seconds, well below the 30-minute timeout, so it counts as a single session
- No repeated products, and the intent is coherent: running category → high-end running shoes → functional accessories

**Iron Law warning:** The first two clicks (`category_running` → `product_brooks_ghost`) already establish the session intent as "evaluating a purchase of high-end running shoes." The later `socks_dryfit` is an accessory and does not signal a shift in intent, so the running-shoe sequence should remain the primary signal.

---

### Phase 2: Core Algorithm (Markov Order-2)

Using the order-2 transition matrix built from 30 days of session logs (142,000 sessions in total), condition on the last two items:

**Query key:** `(product_asics_gel_kayano, product_socks_dryfit)`

Pull the distribution of successor items for bigrams ending this way from the transition matrix:

| next_item | count | P(next \| bigram) |
|-----------|-------|-------------------|
| `product_nike_zoom_vomero` | 412 | 0.31 |
| `product_insole_superfeet` | 287 | 0.22 |
| `product_asics_gel_nimbus` | 201 | 0.15 |
| `product_running_shorts` | 178 | 0.13 |
| `product_brooks_adrenaline` | 134 | 0.10 |
| (others) | 122 | 0.09 |

**Position bias correction:** In the historical data, `product_nike_zoom_vomero` has long been ranked first in search results, so its raw count is overestimated. After applying IPS (Inverse Propensity Score) correction, P drops from 0.31 → 0.26.

**Final ranking after correction:**

| next_item | corrected score |
|-----------|-------------|
| `product_insole_superfeet` | 0.24 |
| `product_nike_zoom_vomero` | 0.26 → corrected 0.22 |
| `product_asics_gel_nimbus` | 0.15 |
| `product_brooks_adrenaline` | 0.11 |
| `product_running_shorts` | 0.10 |

> Note: `product_insole_superfeet` (insoles) rises in the ranking, which matches the "high-end running shoes + running accessories" session pattern: users who buy high-end running shoes often evaluate insoles at the same time.

---

### Phase 3: Verification

Run a leave-one-out evaluation on the last 7 days of the same 30-day log (hiding the last item of each session):

| Metric | This model (Order-2 Markov + IPS) | Baseline (Popularity) |
|--------|-------------------------------|----------------------|
| Hit@10 | 0.38 | 0.21 |
| Hit@20 | 0.49 | 0.31 |
| MRR@20 | 0.19 | 0.08 |

Hit@20 = 0.49 is significantly higher than both the random baseline (about 0.05) and the popularity baseline, so it passes the gate.

---

## Result

```json
{
  "predictions": [
    {
      "item_id": "product_insole_superfeet",
      "score": 0.24,
      "based_on": "last_2_clicks"
    },
    {
      "item_id": "product_nike_zoom_vomero",
      "score": 0.22,
      "based_on": "last_2_clicks"
    },
    {
      "item_id": "product_asics_gel_nimbus",
      "score": 0.15,
      "based_on": "last_2_clicks"
    },
    {
      "item_id": "product_brooks_adrenaline",
      "score": 0.11,
      "based_on": "last_2_clicks"
    },
    {
      "item_id": "product_running_shorts",
      "score": 0.10,
      "based_on": "last_2_clicks"
    }
  ],
  "session": {
    "length": 4,
    "items_viewed": [
      "category_running",
      "product_brooks_ghost",
      "product_asics_gel_kayano",
      "product_socks_dryfit"
    ]
  },
  "metadata": {
    "method": "markov_order2",
    "position_bias_correction": "IPS",
    "hit_rate_at_20": 0.49,
    "mrr_at_20": 0.19,
    "training_window_days": 30,
    "session_timeout_min": 30
  }
}
```

**Front-end display recommendation:** Show the top 3 (`insole_superfeet`, `nike_zoom_vomero`, `asics_gel_nimbus`). If `asics_gel_kayano` is already on screen, deduplicate automatically and fill in the 4th-ranked item. Cold-start protection: if any recommended item was listed as a new product in the past 7 days (zero session records), replace it with a best-seller from the same category.
