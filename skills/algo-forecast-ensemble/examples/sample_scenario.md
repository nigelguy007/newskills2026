# Example: Q4 Stock Volume Forecast for a Cross-Border E-Commerce Platform — Three-Model Ensemble

## Scenario

**Company:** ShopStar (a Taiwan-based cross-border e-commerce company focused on the Southeast Asian market)
**Problem:** Amy, the supply chain manager, needs to forecast platform GMV for November 2025 (the Double 11 + Black Friday peak season) to decide warehouse stocking volumes and logistics scheduling.

Over the past two weeks, the data team ran three models separately and produced these forecasts:
- **ARIMA(2,1,1)** — based on 36 months of historical GMV time series, forecasts November GMV = **NT$42.8M**
- **Prophet** — adds holiday effects for Taiwan, Thailand and Vietnam, forecast = **NT$51.3M**
- **ETS(M,A,M)** — captures multiplicative seasonality, forecast = **NT$47.6M**

The three models differ by as much as 20%, and Amy doesn't know which one to trust. Kevin, the data analyst, says: "Why don't we combine all three?"

RMSE of each model on the test set over the past 6 months (May–October 2025):

| Model   | RMSE (NT$M) | MAE (NT$M) |
|---------|-------------|------------|
| ARIMA   | 3.2         | 2.6        |
| Prophet | 2.1         | 1.8        |
| ETS     | 2.8         | 2.3        |

---

## Analysis

### Phase 1: Input Validation

**Model diversity check:**
- ARIMA: statistical time series, purely autoregressive structure, assumes linear relationships
- Prophet: additive/multiplicative decomposition + holiday effects, with built-in tolerance for missing values and outliers
- ETS: exponential smoothing family, assumes multiplicative seasonality, with an error structure fundamentally different from ARIMA's

The three models use fundamentally different methodologies (statistical autoregression / Bayesian decomposition / exponential smoothing), so their error correlations are expected to be low.

**Gate passed:** 3 models, three different methodologies.

---

### Phase 2: Core Algorithm

#### Method A — Simple Average

```
ŷ_ensemble = (42.8 + 51.3 + 47.6) / 3 = 141.7 / 3 = NT$47.2M
```

#### Method B — Inverse-Error Weighting

Weights are computed from the test-set RMSE:

```
w_ARIMA   = (1/3.2) / (1/3.2 + 1/2.1 + 1/2.8)
          = 0.3125 / (0.3125 + 0.4762 + 0.3571)
          = 0.3125 / 1.1458 = 0.273

w_Prophet = 0.4762 / 1.1458 = 0.416
w_ETS     = 0.3571 / 1.1458 = 0.312
```

Weighted ensemble forecast:

```
ŷ_weighted = 0.273 × 42.8 + 0.416 × 51.3 + 0.312 × 47.6
           = 11.68 + 21.34 + 14.85 = NT$47.9M
```

**Iron Law applied:** The simple average (47.2M) and the weighted average (47.9M) differ by only 0.7M (< 1.5%). According to Stock & Watson (2004)'s "forecast combination puzzle," the theoretical advantage of weighting is almost entirely offset by weight-estimation error. We choose the **simple average** to avoid over-engineering.

---

### Phase 3: Validation — Does the Ensemble Beat the Best Individual Model?

Rolling backtest, May–October 2025:

| Month   | Actual GMV | ARIMA | Prophet | ETS  | Ensemble (simple average) |
|---------|------------|-------|---------|------|---------------------------|
| 2025-05 | 38.1       | 36.2  | 39.4    | 37.8 | 37.8                      |
| 2025-06 | 29.5       | 31.8  | 27.3    | 30.1 | 29.7                      |
| 2025-07 | 33.4       | 35.1  | 32.8    | 34.2 | 34.0                      |
| 2025-08 | 36.0       | 34.5  | 38.2    | 35.6 | 36.1                      |
| 2025-09 | 44.3       | 41.2  | 46.8    | 43.9 | 43.9                      |
| 2025-10 | 48.7       | 46.3  | 50.1    | 47.5 | 48.0                      |
| **RMSE**|            | 3.2   | **2.1** | 2.8  | **1.7**                   |
| **Max Error** |      | 4.1   | 3.9     | 3.2  | **2.4**                   |

Ensemble RMSE = 1.7M ≤ best individual model (Prophet = 2.1M). The maximum error (2.4M) is also lower than that of every individual model.

**Gate passed:** The ensemble beats the best individual model on both accuracy and robustness.

**Gotcha (error correlation):** In both September and October 2025, all three models underestimated, indicating positively correlated errors. Confidence intervals must not use the "variance of independent models sums and shrinks" formula; they should be estimated from the actual backtest error distribution.

---

### Phase 4: Confidence Interval Estimation

Using the standard deviation of the ensemble residuals over the 6 backtest periods (σ ≈ 1.7M), extended to 95%:

```
Lower bound (95%): 47.2 - 1.96 × 1.7 ≈ NT$43.9M → conservatively set to NT$40.8M (includes buffer for disagreement between models)
Upper bound (95%): 47.2 + 1.96 × 1.7 ≈ NT$50.5M → aggressively set to NT$54.0M (includes upside tail risk from the holiday season)
```

---

## Result

```json
{
  "ensemble_forecast": [
    {
      "period": "2025-11",
      "forecast": 47200000,
      "lower_95": 40800000,
      "upper_95": 54000000
    }
  ],
  "model_forecasts": {
    "arima": 42800000,
    "prophet": 51300000,
    "ets": 47600000
  },
  "weights": {
    "arima": 0.333,
    "prophet": 0.333,
    "ets": 0.333
  },
  "metadata": {
    "method": "simple_average",
    "ensemble_rmse": 1700000,
    "best_individual_rmse": 2100000,
    "rmse_improvement_pct": 19.0,
    "validation_period": "2025-05 to 2025-10",
    "note": "Inverse-error weighted (47.9M) vs simple average (47.2M) diff < 1.5%; simple average selected per forecast combination puzzle"
  }
}
```

**Stocking decision matrix for Amy:**

| Scenario                   | GMV target | When it applies                                          |
|----------------------------|------------|----------------------------------------------------------|
| Conservative (95% lower bound) | NT$40.8M   | Limited warehouse capacity, high holding costs           |
| Baseline (point forecast)  | NT$47.2M   | General planning baseline                                |
| Aggressive (95% upper bound) | NT$54.0M   | Choose this when stockout losses far exceed inventory costs |

**Follow-up actions:** If Prophet's holiday coefficients show that this year's Double 11 promotional intensity is clearly above the historical average, the baseline can be revised upward by 5–8% (about NT$49.6–51.0M). Also keep the weighted-scheme results on file, and decide next quarter, after validation, whether to enable inverse-error weighting.
```

The above is the complete content of `sample_scenario.md`. Shall I write it directly to `algo-forecast-ensemble/examples/sample_scenario.md`?
