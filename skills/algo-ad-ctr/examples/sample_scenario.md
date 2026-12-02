# Example: CTR Calibration Drift Fix in an E-commerce Ad Ranking Model

## Scenario

**Company:** ShopWave (B2C e-commerce platform, 8 million monthly active users)
**Time:** Q1 2026

Iris, an ad engineer at ShopWave, noticed that ad revenue had fallen 12% over the past three weeks. After investigating, she suspected a problem with the CTR prediction model: the predicted pCTR was systematically too high, which inflated the Expected Value (EV = Bid × pCTR) of high-bid ads, so low-quality ads were crowding out high-quality ones.

Iris's question:
> "My GBDT model still has an AUC of 0.79, which looks fine, but advertisers are complaining that their ROI has gotten worse. I did apply Platt scaling, but I'm not sure the calibration is actually working. How do I verify it?"

Available data:
- 20 million impression logs from the past 30 days (with click labels)
- Model version: GBDT, last retrained 45 days ago
- Model output: pCTR for each impression (a float between 0 and 1)
- Actual overall CTR: 1.8%

---

## Analysis

### Phase 1: Input Validation

| Check | Status |
|---------|------|
| Sample size (100K+ required) | ✅ 20 million records |
| Click label completeness | ✅ No gaps |
| Data leakage risk | ⚠️ Feature leakage to be confirmed |
| Model freshness | ❌ Trained 45 days ago, too long |

**Finding 1:** The GBDT model has gone 45 days without retraining. After the Lunar New Year promotion, ShopWave's ad mix turned over substantially, and the ad category distribution of the new ads now differs from the training data.

**Finding 2:** The feature audit showed that `ad_historical_ctr_7d` (the ad's CTR over the past 7 days) is computed over the same time window at both training and inference time. **The training set has no strict time-based split**, so there is feature leakage.

---

### Phase 2: Calibration Diagnosis

The 20 million impressions were split into 10 buckets (deciles) by pCTR, and predicted CTR was compared with actual CTR in each bucket:

| Decile | Predicted pCTR (avg) | Actual CTR | Ratio (pred/actual) |
|--------|---------------------|------------|---------------------|
| 1 (lowest) | 0.003 | 0.004 | 0.75 |
| 2 | 0.007 | 0.008 | 0.88 |
| 3 | 0.012 | 0.013 | 0.92 |
| 4 | 0.018 | 0.017 | 1.06 |
| 5 | 0.025 | 0.021 | 1.19 |
| 6 | 0.034 | 0.026 | 1.31 |
| 7 | 0.048 | 0.033 | 1.45 |
| 8 | 0.071 | 0.046 | 1.54 |
| 9 | 0.110 | 0.067 | 1.64 |
| 10 (highest) | 0.198 | 0.108 | 1.83 |

**Conclusion:** Calibration is badly off, and the error grows in the higher score buckets. Low-scoring ads are slightly underestimated, while high-scoring ads are overestimated by nearly 2×. This is the root cause of the systematic overestimate of EV for high-bid ads.

> **IRON LAW violation confirmed:** AUC = 0.79 (ranking ability is fine), but ECE (Expected Calibration Error) is as high as 0.031, far above the acceptable threshold of 0.01. Platt scaling was applied, but it was fitted on data from 45 days ago and has since gone stale.

---

### Phase 3: Remediation Plan

**Fix 1: Refit Platt scaling immediately**

Refit the Platt scaling parameters on the most recent 7-day holdout set (the second half of the latest 14 days of data):

```
原始 Platt: σ(A·f(x) + B)，A=0.91, B=-0.02（45 天前）
重新擬合後: A=0.74, B=-0.08
```

Decile comparison after recalibration:

| Decile | Predicted pCTR (recalibrated) | Actual CTR | Ratio |
|--------|------------------------------|------------|-------|
| 10 (highest) | 0.112 | 0.108 | 1.04 |
| 7 | 0.035 | 0.033 | 1.06 |
| 3 | 0.013 | 0.013 | 1.00 |

ECE dropped to 0.006, which meets the standard.

**Fix 2: Remove the feature leakage**

Change `ad_historical_ctr_7d` to use a `[t-14, t-7]` window at training time (relative to each impression's timestamp), so that it contains no future information. AUC is expected to dip slightly from 0.79 to 0.76, but calibration quality will be more reliable.

**Fix 3: Build a daily retraining pipeline**

Model freshness SLA: no more than 7 days.

---

### Phase 4: Post-Fix Validation

Backtest on 1 million impressions from 2026-03-28:

**EV calculation before the fix (problem version):**
```
廣告 A: Bid=50元, pCTR=0.11 → EV=5.5  ← 贏得競標（pCTR 高估）
廣告 B: Bid=80元, pCTR=0.06 → EV=4.8
```

**EV calculation after the fix:**
```
廣告 A: Bid=50元, pCTR=0.058 → EV=2.9
廣告 B: Bid=80元, pCTR=0.059 → EV=4.7  ← 廣告 B 應贏（實際 CTR 相近，出價更高）
```

Advertiser ROI simulation: after the fix, impression volume for ads like Ad B (high bid, moderate CTR) is expected to recover by 23%.

---

## Result

```json
{
  "prediction": {
    "ctr": 0.058,
    "confidence_interval": [0.051, 0.065]
  },
  "top_features": [
    {"feature": "query_ad_match",      "importance": 0.34},
    {"feature": "ad_historical_ctr_7d","importance": 0.28},
    {"feature": "position_1",          "importance": 0.19},
    {"feature": "user_is_mobile",      "importance": 0.11},
    {"feature": "ad_category_match",   "importance": 0.08}
  ],
  "metadata": {
    "model": "gbdt",
    "auc": 0.76,
    "log_loss": 0.19,
    "calibration_error": 0.006
  }
}
```

**Action list (Iris's next steps):**

1. **Immediately (today):** Refit Platt scaling on the most recent 7-day holdout and deploy it as a hotfix
2. **This week:** Fix the time-based split for `ad_historical_ctr_7d` and retrain the GBDT on the full dataset
3. **Next week:** Build a daily retraining pipeline plus an ECE monitoring dashboard, with an automatic alert when ECE > 0.01
4. **Ongoing:** Add position bias correction (IPW or DLA) so that CTR for position-1 ads is not overestimated

> **Key lesson:** A high AUC does not mean calibration is correct. In an EV-based bidding system, calibration error translates directly into bid error and changes auction outcomes. Every time the CTR model is updated, Platt scaling must be updated along with it.
