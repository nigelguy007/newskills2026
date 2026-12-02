# Example: Annual Order Volume Forecast for a Taiwan E-commerce Platform

## Scenario

**Company:** HaoMai.com.tw (好買網), a mid-sized Taiwanese B2C e-commerce company whose main categories are beauty and health supplements.

**Need:** The marketing department's Q4 2025 budget planning deadline is 2025-10-15. Analyst Amy needs to forecast daily order volume from 2025-10-01 to 2025-12-31 to plan warehouse staffing and allocate the advertising budget. She has a complete daily order history starting 2023-01-01 (1,003 days). Order volume shows a steady growth trend, clear peaks around Double 11 (雙十一, Singles' Day) and Christmas, and weekends run about 15-20% lower than weekdays.

**Amy's question:**
> "I have a little over two years of daily order data and want to run a 90-day forecast. I have to capture the Double 11 and Christmas sales windows. I tried ARIMA before and it couldn't capture the holiday effects. Do you have a recommended approach?"

---

## Analysis

### Phase 1: Input Validation

The DataFrame Amy prepared (`orders.csv`):

| ds | y |
|---|---|
| 2023-01-01 | 4,210 |
| 2023-01-02 | 3,987 |
| … | … |
| 2025-09-30 | 7,340 |

Checklist:
- **Length:** 1,003 days ✓ (> 2 full yearly seasonal cycles)
- **Missing values:** 2024-02-10 (Lunar New Year's Eve, 農曆除夕) is missing → Prophet natively tolerates missing values, so no interpolation is needed
- **Growth pattern:** y grows from ~4,200 to ~7,300, roughly 15% year over year, so choose `growth='linear'`
- **Outliers:** 18,500 orders on 2024-11-11 (Double 11) and 14,200 on 2024-12-25 are genuine holiday peaks, **do not delete them; model them as holidays**

**Gate passed:** The format is correct and the data is long enough.

---

### Phase 2: Core Algorithm

#### 2a. Build the Holiday DataFrame

Amy defines three categories of holidays:

```python
import pandas as pd
from prophet import Prophet

# Taiwan public holidays (built in)
# Additional custom festivals
custom_holidays = pd.DataFrame({
    'holiday': [
        '雙十一', '雙十一',
        '耶誕季', '耶誕季',
        '母親節', '母親節',
    ],
    'ds': pd.to_datetime([
        '2023-11-11', '2024-11-11',
        '2023-12-24', '2024-12-24',
        '2023-05-14', '2024-05-12',
    ]),
    'lower_window': [-1, -1, -3, -3, -2, -2],   # how many days before the holiday the effect starts
    'upper_window': [1,  1,  1,  1,  1,  1],    # how many days after the holiday the effect continues
})
```

`lower_window=-1` lets the model capture the Double 11 warm-up day (11/10); `upper_window=1` captures the following day's shipping and backfilled orders.

#### 2b. Model Configuration

```python
m = Prophet(
    growth='linear',
    changepoint_prior_scale=0.08,   # slightly above the 0.05 default, allowing growth to accelerate
    seasonality_mode='multiplicative',  # seasonal amplitude grows with the trend
    yearly_seasonality=True,
    weekly_seasonality=True,
    holidays=custom_holidays,
)

# Add Taiwan national holidays
m.add_country_holidays(country_name='TW')

m.fit(df)  # df = the ds/y columns from orders.csv
```

**Why `multiplicative`:** The Double 11 peak was about 3.2× the baseline in 2023 and grew to 3.5× in 2024; the amplitude scales up together with the trend. Additive mode would underestimate the 2025 peak.

#### 2c. Generate the Forecast

```python
future = m.make_future_dataframe(periods=92)   # through 2025-12-31
forecast = m.predict(future)
```

---

### Phase 3: Verification

#### Cross-validation

```python
from prophet.diagnostics import cross_validation, performance_metrics

df_cv = cross_validation(
    m,
    initial='540 days',   # train on the first 18 months
    period='30 days',     # roll forward every 30 days
    horizon='90 days',    # evaluate the next 90 days
)
df_perf = performance_metrics(df_cv)
```

**Results:**

| horizon | MAPE | RMSE |
|---------|------|------|
| 7 days | 4.2% | 318 |
| 30 days | 6.1% | 467 |
| 90 days | 8.7% | 589 |

A MAPE of 8.7% at the 90-day horizon is within the acceptable error for marketing budget planning (< 10%). **Gate passed.**

#### Visual Check of Components

- **Trend:** Linear upward; one changepoint detected in 2024-Q3 (coinciding with the rebranding campaign), which is reasonable
- **yearly_seasonality:** A clear Q4 peak and a trough after Lunar New Year in Q1, matching intuition
- **weekly_seasonality:** Saturday and Sunday are 16-18% lower than weekdays, consistent with historical observation
- **holidays:** The Double 11 effect coefficient is +2.8 (multiplicative) and the Christmas season is +1.6; the model captures them correctly

---

### Phase 4: Output

Final results (key dates excerpted):

```json
{
  "forecasts": [
    {"ds": "2025-10-01", "yhat": 7510, "yhat_lower": 6820, "yhat_upper": 8240},
    {"ds": "2025-10-10", "yhat": 7680, "yhat_lower": 6950, "yhat_upper": 8450},
    {"ds": "2025-11-10", "yhat": 9200, "yhat_lower": 8100, "yhat_upper": 10350},
    {"ds": "2025-11-11", "yhat": 25800, "yhat_lower": 22400, "yhat_upper": 29600},
    {"ds": "2025-11-12", "yhat": 11400, "yhat_lower": 9800, "yhat_upper": 13200},
    {"ds": "2025-12-24", "yhat": 19200, "yhat_lower": 16800, "yhat_upper": 21900},
    {"ds": "2025-12-25", "yhat": 14500, "yhat_lower": 12600, "yhat_upper": 16600},
    {"ds": "2025-12-31", "yhat": 8900, "yhat_lower": 7800, "yhat_upper": 10100}
  ],
  "components": {
    "trend": "linear_upward_15pct_annual",
    "yearly_seasonality": "peak_in_november_december_trough_in_february",
    "weekly_seasonality": "weekday_16pct_above_weekend",
    "holiday_effects": {
      "雙十一": "multiplicative_x2.8",
      "耶誕季": "multiplicative_x1.6"
    }
  },
  "metadata": {
    "mape_90d": 0.087,
    "rmse_90d": 589,
    "training_days": 1003,
    "forecast_days": 92,
    "changepoints_detected": 3,
    "seasonality_mode": "multiplicative"
  }
}
```

---

## Result

**Amy's Q4 forecast summary:**

| Period | Forecast avg. daily orders | Key peak |
|---|---|---|
| 2025-10 | ~7,600 | Ordinary days; slight dip over the National Day holiday |
| 2025-11 | ~10,400 (including Double 11) | 25,800 on 11/11 |
| 2025-12 | ~12,100 (including Christmas) | 19,200 on 12/24 |

**Recommended actions:**

1. **Warehouse staffing:** For 11/08–11/12 and 12/22–12/26, line up overtime staff 3 weeks in advance; peak-day order volume is roughly 3-4× that of a normal day.
2. **Advertising budget:** Set conservative and aggressive budgets based on `yhat_lower` and `yhat_upper`. The width of the Double 11 interval (±14%) reflects year-to-year volatility, so keep a 15% contingency reserve.
3. **Monitoring trigger:** If actual orders on 11/11 exceed `yhat_upper` (29,600), activate the emergency restocking SOP.

**Gotchas worth noting:**
- Amy originally did not set `lower_window=-1`, which made the forecast for the 11/10 warm-up day 22% too low; after adding it, the error dropped to 5%.
- After switching `seasonality_mode` from `additive` to `multiplicative`, the Double 11 peak forecast rose from 21,000 to 25,800, closer to the actual 2024 value of 26,100.
