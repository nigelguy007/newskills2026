# Example: Monthly Sales Forecast for a Taiwanese Pharmacy Chain

## Scenario

The purchasing department of Dashu Pharmacy (大樹藥局) needs to forecast Q2 2025 (April–June) sales of vitamin C supplements so it can stock up in advance. The historical data is monthly sales volume (in boxes) for 63 months, from 2020-01 to 2025-03. The data shows a clear peak every Q1 (flu season) and a slow upward trend overall.

Raw monthly sales (63 months; the last 18 months are shown as a representative sample):

| Month | Sales |
|------|--------|
| 2023-10 | 8,420 |
| 2023-11 | 8,650 |
| 2023-12 | 9,100 |
| 2024-01 | 12,300 |
| 2024-02 | 11,800 |
| 2024-03 | 10,200 |
| 2024-04 | 8,800 |
| 2024-05 | 8,500 |
| 2024-06 | 8,200 |
| 2024-07 | 8,350 |
| 2024-08 | 8,600 |
| 2024-09 | 8,750 |
| 2024-10 | 8,900 |
| 2024-11 | 9,150 |
| 2024-12 | 9,600 |
| 2025-01 | 13,100 |
| 2025-02 | 12,500 |
| 2025-03 | 10,800 |

---

## Analysis

### Phase 1: Input Validation

- **Number of observations**: 63 months (> 50, covering 5 complete annual seasonal cycles) ✓
- **Time interval**: fixed monthly, no gaps ✓
- **Missing values**: none ✓
- **Visual inspection**: positive trend + clear annual seasonality (s=12)

**ADF test (raw series):**
- Statistic = −1.83, p = 0.37 → **p > 0.05, non-stationary**, differencing is needed

**Gate passed:** The data is complete; proceed with differencing.

---

### Phase 2: Stationarity Treatment

**ADF test after first-order differencing (d=1):**
- Statistic = −5.62, p = 0.000 → **p < 0.05, stationary** ✓

First-order differencing is sufficient; d=2 is not needed (to avoid over-differencing).

---

### Phase 3: Parameter Selection

**ACF / PACF analysis (series after first-order differencing):**

- ACF: a significant negative spike at lag 12 (seasonal MA); a slight cut-off at lag 1 → q=1, Q=1
- PACF: a significant positive spike at lag 12 (seasonal AR); a slight cut-off at lag 1 → p=1, P=1

Initial candidate model: **SARIMA(1,1,1)(1,1,1,12)**

**Auto-ARIMA AIC comparison (top 3):**

| Model | AIC |
|------|-----|
| SARIMA(1,1,1)(1,1,1,12) | 892.4 |
| SARIMA(0,1,1)(0,1,1,12) | 896.1 |
| SARIMA(1,1,0)(1,1,0,12) | 901.7 |

Selected: **SARIMA(1,1,1)(1,1,1,12)** (lowest AIC).

---

### Phase 4: Model Fit & Residual Diagnostics

**Ljung-Box test (residuals, lag=24):**
- Q statistic = 21.3, p = 0.56 → **p > 0.05, no autocorrelation in residuals** ✓

**Residual normality (Shapiro-Wilk):**
- p = 0.18 → the normality assumption is not rejected ✓

**Gate passed:** The residuals are white noise; the model is usable.

---

### Phase 5: Forecast (2025-04 to 2025-06)

Starting from the last value of the training period (2025-03 = 10,800), the model captures:
- A long-term month-over-month upward trend of ≈ +42 boxes/month
- The seasonal drop-off after Q1 (April is about 30% lower than January)

---

## Result

```json
{
  "forecasts": [
    {"period": "2025-04", "forecast": 9100, "lower_95": 8450, "upper_95": 9750},
    {"period": "2025-05", "forecast": 8800, "lower_95": 7950, "upper_95": 9650},
    {"period": "2025-06", "forecast": 8550, "lower_95": 7550, "upper_95": 9550}
  ],
  "model": {
    "order": [1, 1, 1],
    "seasonal_order": [1, 1, 1, 12],
    "aic": 892.4
  },
  "metadata": {
    "training_periods": 63,
    "forecast_horizon": 3
  }
}
```

**Purchasing recommendation:**

| Month | Forecast sales | Recommended stock (with 10% safety stock) |
|------|----------|---------------------------|
| 2025-04 | 9,100 boxes | 10,010 boxes |
| 2025-05 | 8,800 boxes | 9,680 boxes |
| 2025-06 | 8,550 boxes | 9,405 boxes |

**Notes:**
- By the third month the 95% confidence interval already spans more than ±1,000 boxes, so we recommend not extending this model beyond Q3 (forecast uncertainty widens sharply beyond 6 months).
- Any 2025 policy change to National Health Insurance (健保) reimbursement, or a major flu epidemic, would be a structural break, and the model would need to be retrained.
- This series includes no holiday-effect variables. If the Lunar New Year falls at a different point from year to year (e.g. 2024 vs 2025), the Q1 peak may shift, so we recommend adding "Lunar New Year week count" as an exogenous regressor in future.
