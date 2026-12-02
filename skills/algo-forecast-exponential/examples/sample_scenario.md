# Example: Monthly Sales Forecast for a Taiwanese Drugstore and Beauty Chain

## Scenario

**Company:** MedBeauty (美醫美妝), a Taiwan-based chain with 38 stores
**Problem:** Jessica, the supply chain manager, must submit the next two months' stocking requirements to the main supplier by the 15th of each month. She has monthly sales history from 2021–2025 (51 months) and has observed that:

- Overall sales show a mild upward trend (about +1.5% per month)
- There is clear annual seasonality: sales peak before Lunar New Year (January–February) and on Double 11 (November), with a trough in July–August
- No external promotional event variables are available

She asks: "I want to forecast sales for April and May 2025. A simple smoothing method is fine; I don't want to build an ML model."

**Data summary (most recent 12 months, in thousands of units):**

| Month | Sales volume |
|------|--------|
| 2024-04 | 142 |
| 2024-05 | 138 |
| 2024-06 | 133 |
| 2024-07 | 121 |
| 2024-08 | 118 |
| 2024-09 | 134 |
| 2024-10 | 148 |
| 2024-11 | 187 |
| 2024-12 | 161 |
| 2025-01 | 195 |
| 2025-02 | 178 |
| 2025-03 | 152 |

---

## Analysis

### Phase 1: Input Validation — Confirm the Component Structure

**Level?** Yes. A stable base level of sales exists.
**Trend?** Yes, a mild linear upward trend.
**Seasonality?** Yes, with period s = 12, and **additive** in form (peak amplitude is about ±40K and does not grow in proportion to the level).

**Conclusion: use Holt-Winters Additive (HWA)**, with three smoothing parameters α, β and γ.

Additive vs. multiplicative check: look at the absolute gap between the November peak and the baseline:
- 2022-11: +39K; 2023-11: +41K; 2024-11: +39K → the amplitude does not grow with the level → additive is correct.

**Gate ✓** Components confirmed, seasonal period = 12.

---

### Phase 2: Initialization and Parameter Estimation

**Initial values (using the first 12 months, 2021-04 to 2022-03, as the first complete season):**

```
ℓ₀ = mean(season 1) = 118.5  （千件）
b₀ = (mean(season 2) - mean(season 1)) / 12 = (129.3 - 118.5) / 12 ≈ 0.90  （千件/月）
s₀[m] = mean_m(season 1) - ℓ₀  （各月季節指數）
```

(Units: 千件 = thousand units; 千件/月 = thousand units per month; 各月季節指數 = seasonal index for each month.)

Representative seasonal indices (estimated from the training data):

| Month | sₘ (thousand units) |
|----|-----------|
| Jan | +38.2 |
| Feb | +21.4 |
| Mar | +4.1 |
| Apr | -5.8 |
| May | -9.3 |
| Jun | -14.2 |
| Jul | -26.7 |
| Aug | -28.9 |
| Sep | -12.4 |
| Oct | +5.3 |
| Nov | +41.1 |
| Dec | +14.6 |

**Parameter optimization (minimizing in-sample MSE, grid search):**

```
α = 0.28   （水準平滑：反應適中，不過度追隨單月雜訊）
β = 0.07   （趨勢平滑：趨勢變化緩慢，使用低 β）
γ = 0.12   （季節平滑：季節型態相對穩定）
```

(Level smoothing: moderate responsiveness that does not over-follow single-month noise. Trend smoothing: the trend changes slowly, so a low β is used. Seasonal smoothing: the seasonal pattern is relatively stable.)

> **IRON LAW application:** β = 0.07 reflects a trend that is real but very slow. If β were set by hand to 0.5, the trend would swing sharply after any anomalous month, causing the May forecast to be off by more than 20%.

---

### Phase 3: Recursive Updating Through 2025-03

Taking 2025-03 (t = 51) as the forecast origin, the final state is:

```
ℓ₅₁ = 152.4  （千件）
b₅₁ = 1.12   （千件/月）
s₅₁₋₁₁ = s[4月] = -5.6   → 用於 h=1（2025-04）
s₅₁₋₁₀ = s[5月] = -9.1   → 用於 h=2（2025-05）
```

(s[4月] = the April seasonal index, used for h=1 (2025-04); s[5月] = the May seasonal index, used for h=2 (2025-05).)

---

### Phase 4: Computing the Forecasts

**Holt-Winters Additive forecast formula:**

```
ŷₜ₊ₕ = ℓₜ + h × bₜ + sₜ₊ₕ₋ₛ
```

**2025-04 (h = 1):**
```
ŷ = 152.4 + 1 × 1.12 + (-5.6) = 147.9 ≈ 148 千件
```

**2025-05 (h = 2):**
```
ŷ = 152.4 + 2 × 1.12 + (-9.1) = 145.5 ≈ 146 千件
```

---

### Phase 3: Verification

**In-sample RMSE (51 months):** 8.3 thousand units (error rate ≈ 5.7%)

**Comparison with baselines:**

| Method | RMSE |
|------|------|
| Seasonal Naive (same period last year) | 14.2 thousand units |
| Last Value Naive | 21.7 thousand units |
| **Holt-Winters Additive** | **8.3 thousand units** |

**Residual checks:**
- Ljung-Box Q statistic p = 0.21 (no residual autocorrelation, Pass)
- Residual standard deviation: 8.1 thousand units, with no systematic bias

**Gate ✓** Outperforms Seasonal Naive, and the residuals show no systematic pattern.

---

## Result

```json
{
  "forecasts": [
    {
      "period": "2025-04",
      "forecast": 148,
      "level": 153.5,
      "trend": 1.1,
      "seasonal": -5.6
    },
    {
      "period": "2025-05",
      "forecast": 146,
      "level": 153.5,
      "trend": 1.1,
      "seasonal": -9.1
    }
  ],
  "parameters": {
    "alpha": 0.28,
    "beta": 0.07,
    "gamma": 0.12
  },
  "metadata": {
    "method": "holt_winters_additive",
    "seasonal_period": 12,
    "rmse": 8.3,
    "training_periods": 51,
    "baseline_rmse_seasonal_naive": 14.2
  }
}
```

**Stocking recommendation for Jessica:**

- **2025-04 forecast: 148 thousand units** (±17K, ±1 RMSE interval)
- **2025-05 forecast: 146 thousand units** (±17K)
- April–May is traditionally the off-season, so a dip below March's 152K is a normal seasonal decline
- If the supplier requires safety stock, use RMSE ≈ 8K multiplied by 1.5 as the buffer (+12K)

**Caveats:**
- This model includes no promotional event variables. If there is a Mother's Day special campaign in May, actual sales may be 10–20% above the forecast
- If the series later falls below 24 months (for example, for a new product category), switch to Holt (without the seasonal term) or SES
