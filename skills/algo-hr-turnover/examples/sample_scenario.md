# Example: TechStream Software Engineer Retention Crisis Prediction

## Scenario

TechStream is a mid-sized Taiwanese SaaS company with about 800 employees, 320 of whom are software engineers. In Q3 2025, the engineering department's attrition rate jumped to 22% (the industry average is about 13%). HR Director Vivian needs to identify, before Q4 budget allocation, which engineers are most likely to leave in the next 12 months and what the main drivers of attrition are, so that the retention budget can be concentrated on high-risk people.

Vivian provided an HR dataset covering the past 3 years (2022-2025), with historical records for 750 engineers, including 163 known attrition events (voluntary departures).

**Available features:**

| Feature | Type | Description |
|------|------|------|
| tenure_months | Numeric | Months since hire |
| comp_ratio | Numeric | Salary / market median (Radford benchmark) |
| months_since_promotion | Numeric | Months since last promotion |
| manager_change_2yr | Boolean | Whether the employee has changed managers in the past 2 years |
| perf_rating_last | Categorical | Last performance rating (1-5) |
| engagement_trend | Numeric | Score difference between the last 2 employee surveys (positive = improving) |
| commute_km | Numeric | Commute distance (km) |
| team_headcount_change | Numeric | Team headcount change rate over the past 6 months |

---

## Analysis

### Phase 1: Input Validation

**Gate check:**
- Attrition events: 163 < the 200 threshold ⚠️. This is slightly low but within an acceptable margin (163 / 750 = 21.7% base rate, so the sample is still adequate). Vivian was told that the model's confidence interval will be wider, and it is recommended to add 2021 data to reach 200+ events.
- All features are taken from the point in time "before departure", so there is no future leakage.
- Protected attributes (gender, age, marital status) and proxy variables (postal code is highly correlated with ethnic group, so it is not included) are excluded.

**Feature Engineering:**

```python
# tenure_bucket: 新手 / 成長期 / 資深 / 老鳥
df["tenure_bucket"] = pd.cut(df["tenure_months"],
    bins=[0, 12, 36, 72, 999],
    labels=["0-1yr", "1-3yr", "3-6yr", "6yr+"])

# comp_ratio 已標準化；< 0.90 視為低於市場
df["below_market"] = (df["comp_ratio"] < 0.90).astype(int)

# 晉升停滯：超過 30 個月未晉升
df["promotion_stalled"] = (df["months_since_promotion"] > 30).astype(int)

# 組織動盪複合指標
df["org_disruption"] = (
    df["manager_change_2yr"].astype(int) +
    (df["team_headcount_change"] < -0.15).astype(int)
)
```

### Phase 2: Core Algorithm

**Model selection:** XGBoost (Vivian's audience is the CHRO, who needs interpretable SHAP output) plus Logistic Regression as an interpretable baseline.

**Class imbalance handling:**
- Attrition rate is 21.7%, a moderate imbalance. Use `scale_pos_weight = (750-163)/163 ≈ 3.6` (built into XGBoost).
- SMOTE is not used (the sample is small, and synthetic data would amplify noise).

**Train / validation split:**
- Time-series split: train on 2022-2024, validate on 2025 H1 (to avoid future leakage).
- Training set: 620 records / validation set: 130 records.

**Hyperparameters (simplified):**
```
n_estimators: 200
max_depth: 4
learning_rate: 0.05
subsample: 0.8
```

**Validation results:**

| Metric | Value |
|------|----|
| AUC-ROC | 0.76 |
| Precision (Top Decile) | 58% |
| Recall (Top Decile) | 34% |
| F1 (threshold=0.45) | 0.51 |

Gate passed: AUC 0.76 > 0.70, Top Decile Precision 58% > 50%.

**SHAP global importance (top 5):**

| Rank | Feature | Mean |SHAP| |
|------|------|------|
| 1 | comp_ratio | 0.18 |
| 2 | months_since_promotion | 0.15 |
| 3 | engagement_trend | 0.12 |
| 4 | org_disruption | 0.09 |
| 5 | tenure_bucket (1-3yr) | 0.08 |

### Phase 3: Verification (Backtest)

Backtest: compare the 28 people who left in 2025 H1 against the model's predicted scores as of the end of 2024.
- Of the 28, 21 fell in the Top Quartile (Risk ≥ 0.55) → 75% capture rate.
- The 7 people the model missed: 5 were "sudden acceptance of an external poaching offer" (their engagement was still normal at the time), and 2 left for family reasons (not predictable from HR data).

Conclusion: the model captures "preventable attrition" well; unpredictable sudden events are not counted as model defects.

---

## Result

### Risk segmentation (current 320 engineers)

| Risk tier | Threshold | Headcount | Recommended action |
|--------|------|------|---------|
| 🔴 High | ≥ 0.60 | 38 (12%) | Immediate 1-on-1, salary adjustment, fast-track promotion |
| 🟡 Medium | 0.40–0.59 | 74 (23%) | Quarterly check-ins, development plan |
| 🟢 Low | < 0.40 | 208 (65%) | Routine management |

### Sample high-risk employee output

```json
{
  "risk_scores": [
    {
      "employee_id": "E0472",
      "turnover_prob": 0.81,
      "risk_tier": "high",
      "top_drivers": [
        "comp_ratio_0.82",
        "no_promotion_38mo",
        "engagement_trend_-12pts",
        "manager_change_2yr"
      ]
    },
    {
      "employee_id": "E0319",
      "turnover_prob": 0.68,
      "risk_tier": "high",
      "top_drivers": [
        "comp_ratio_0.88",
        "tenure_bucket_1-3yr",
        "team_headcount_change_-22pct"
      ]
    }
  ],
  "metadata": {
    "model": "xgboost",
    "auc": 0.76,
    "prediction_window_months": 12,
    "cohort_size": 320,
    "high_risk_count": 38,
    "training_period": "2022-01_to_2024-12"
  }
}
```

### Retention budget recommendations

The main attrition drivers are pay below market (comp_ratio < 0.90 covers 71% of the High Risk group) and promotion stagnation (> 30 months, covering 58%). Vivian is advised to prioritize:

1. **Salary correction**: for those in the High Risk group with comp_ratio < 0.90 (an estimated 27 people), raise to 0.95 or above. At an average increase of 8% and an average salary of NTD 120K/month, the annual cost is about NTD 3.1M, far lower than the cost of replacing one senior engineer who leaves (estimated at NTD 800K-1.2M).
2. **Fast-track promotion**: for those stalled for > 30 months with a performance rating ≥ 4 (an estimated 14 people), prioritize them for the promotion pipeline in the Q4 performance cycle.
3. **Organizational stability**: for the 3 teams with the most frequent changes (team_headcount_change < -20%), have managers give an organizational briefing to avoid rumor-driven attrition.

> **⚠️ Note (Iron Law):** The model output is a risk probability, not a verdict. An 81% attrition risk for E0472 does not mean the employee "has decided to leave", and the employee should never be flagged as "about to leave" in their personnel records without their consent. HR intervention should be framed as care and development, not surveillance.
