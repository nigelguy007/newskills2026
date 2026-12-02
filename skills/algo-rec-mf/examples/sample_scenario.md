# Example: Personalized Recommendations for a Music Streaming Platform

## Scenario

**Company:** Cadence Music (an independent music streaming platform in Taiwan)
**Time:** Q1 2026

Vivian, a data engineer at Cadence, came with a question:

> "We have 120,000 active users and 80,000 tracks. Users can rate songs (1–5 stars), but the matrix fill rate is only about 0.8%. We currently use user-based collaborative filtering, but once the user base passed 100,000, the pairwise similarity computation became too slow to use: every recommendation takes 4 seconds. We'd like to switch to matrix factorization. How should we do it?"

---

## Analysis

### Phase 1: Input Validation

**Interaction matrix size:**
- m = 120,000 users, n = 80,000 items
- Observed ratings: 120,000 × 80,000 × 0.8% = **76,800,000 ratings**
- On average, 640 ratings per user and 960 ratings per track

**Density check:**
```
fill_rate = 0.008 (0.8%)
```
> 0.1% threshold → **passes Gate 1**. However, the density falls in the "low but acceptable" range, so k must be chosen carefully.

**Split strategy (temporal split, to avoid data leakage):**
- Train: all data before each user's last 20% of ratings (~61.4M ratings)
- Validation: 10% of each user's last 20% (~7.7M ratings)
- Test: the other 10% of each user's last 20% (~7.7M ratings)

---

### Phase 2: Core Algorithm — ALS

**Why ALS rather than SGD:**
- With 76M ratings, ALS supports parallelization, and Cadence has a Spark cluster
- ALS extends more directly to implicit feedback (they plan to switch from ratings to plays in the future)

**Hyperparameter search (grid search on validation RMSE):**

| k  | λ     | iterations | val_RMSE |
|----|-------|------------|----------|
| 20 | 0.01  | 20         | 1.02     |
| 50 | 0.01  | 20         | 0.89     |
| 50 | 0.1   | 20         | 0.91     |
| 100| 0.01  | 20         | 0.87     |
| 100| 0.01  | 50         | 0.84     |
| 200| 0.01  | 50         | 0.86     |

**Decision: k=100, λ=0.01, iterations=50**

> k=200 actually scores slightly worse, showing mild overfitting (as the Iron Law warns: a k that is too high overfits noise). k=100 is the bias-variance sweet spot.

**Initialization:** Warm-start with truncated SVD (top 100 singular values), which converges 30% faster than random initialization.

**Core ALS update (pseudocode):**
```python
for iteration in range(50):
    # 固定 V，更新 U
    for i in range(m):
        V_i = V[rated_by_user_i]       # shape: (n_i, k)
        R_i = R[i, rated_by_user_i]    # shape: (n_i,)
        U[i] = solve(V_i.T @ V_i + λ*I, V_i.T @ R_i)

    # 固定 U，更新 V
    for j in range(n):
        U_j = U[users_rated_item_j]    # shape: (m_j, k)
        R_j = R[users_rated_item_j, j] # shape: (m_j,)
        V[j] = solve(U_j.T @ U_j + λ*I, U_j.T @ R_j)
```

Note: Vivian specifically asked whether to add bias terms. **The answer is yes:**
```
r̂ᵢⱼ = μ + bᵢ + bⱼ + uᵢ · vⱼ
```
Cadence's users differ widely in how they rate (some users generally give high scores). Adding bias terms lowered val_RMSE from 0.84 to **0.79**.

---

### Phase 3: Verification

**Baseline comparison:**

| Model              | val_RMSE | Recommendation latency |
|-------------------|----------|------------|
| Global mean (μ)   | 1.18     | < 1ms      |
| User mean         | 1.03     | < 1ms      |
| User-based CF     | 0.96     | 4,200ms    |
| **MF k=100 + bias** | **0.79** | **12ms** |

val_RMSE drops a further 0.17 below user-based CF, and latency falls from 4.2 seconds to **12 milliseconds** (a 350× speedup).

**Gate 2 passed:** val_RMSE is significantly lower than all baselines.

**Latent factor interpretability check (sampling the first 3 latent factors):**
- Factor 1: Popularity preference (high loading = Taiwanese-language pop, low loading = avant-garde jazz)
- Factor 2: Era preference (high loading = before the 2000s, low loading = after 2020)
- Factor 3: Tempo preference (high loading = slow tempo, low loading = fast electronic)

---

### Phase 4: Output

Top-5 recommendations for user `u_A8823` (age 28, listens to a lot of indie folk):

```json
{
  "recommendations": [
    {
      "user_id": "u_A8823",
      "items": [
        {"item_id": "track_7741", "title": "落雨聲", "predicted_rating": 4.61},
        {"item_id": "track_2290", "title": "候鳥", "predicted_rating": 4.55},
        {"item_id": "track_8812", "title": "走鋼索的人", "predicted_rating": 4.48},
        {"item_id": "track_0334", "title": "給十年後的你", "predicted_rating": 4.44},
        {"item_id": "track_5501", "title": "海平面以上", "predicted_rating": 4.39}
      ]
    }
  ],
  "metadata": {
    "rank_k": 100,
    "regularization": 0.01,
    "bias_terms": true,
    "iterations": 50,
    "train_rmse": 0.71,
    "val_rmse": 0.79,
    "inference_latency_ms": 12
  }
}
```

---

## Result

**Deployment recommendations:**

1. **Offline training schedule:** Retrain every day at 2:00 AM on the most recent 90 days of data (a full ALS training run takes about 45 minutes)
2. **Factor vector caching:** U (120K × 100) ≈ 96 MB and V (80K × 100) ≈ 64 MB, loaded directly into Redis
3. **New-user cold start:** New users have no U factor, so use a popularity fallback for now; once they have accumulated ≥ 10 ratings, trigger a user-only ALS update

**All of Vivian's original pain points are resolved:**
- Recommendation latency: 4,200ms → **12ms**
- Model quality: val_RMSE 0.96 → **0.79**
- Scalability: O(n²) similarity computation → O(k × nnz × iter), feasible at the million-user scale

**Caveats (mapped to the Gotchas):**
- If Cadence later replaces ratings with play counts (implicit feedback), it will need to switch to **Hu et al. (2008) weighted MF**; the current RMSE objective cannot be applied directly
- Newly released tracks (cold-start items) cannot be recommended by MF; we suggest bridging them with an item embedding built from content features (genre, BPM)
