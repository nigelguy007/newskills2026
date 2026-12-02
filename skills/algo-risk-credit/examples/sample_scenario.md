# Example: Taiwan SME Lending Credit Scoring Model

## Scenario

**Company**: "QuickLoan" (快貸通), a microloan platform under Fubon FinTech (富邦 FinTech)  
**Date**: 2024-Q4  
**Requester**: Risk control analyst Vivian Chen

QuickLoan offers unsecured personal credit loans, with about 8,000 applications per month. The current scoring model is a logistic regression built in 2021, and a recent PSI monitoring alert shows the model may have drifted. Vivian needs to rebuild the credit scoring model and confirm that the new model can go live officially once it passes review.

**Available data**:
- Training set: 2022-01 ~ 2023-12, 45,000 applications in total (approved only)
- Validation set: 2024-01 ~ 2024-06, 12,000 records
- Observation window: 90 days past due within 12 months after approval = bad debt (Default=1)
- Bad debt rate: 3.8% in the training set, 4.7% in the validation set (↑ indicates population drift)

---

## Analysis

### Phase 1: Input Validation

**Feature list (available at the time of approval)**:

| Feature | Description | Missing rate |
|------|------|--------|
| `monthly_income` | Monthly income (NT$) | 2.1% |
| `dti` | Debt-to-income ratio (%) | 0.8% |
| `credit_history_months` | Length of credit history (months) | 0% |
| `delinquency_count_24m` | Number of delinquencies in the past 24 months | 0% |
| `utilization_rate` | Credit card utilization rate (%) | 5.3% |
| `inquiry_count_6m` | Number of inquiries in the past 6 months | 0% |
| `loan_amount_requested` | Requested loan amount (NT$) | 0% |

**Gate checks**:
- Number of bad debt events: 45,000 × 3.8% = **1,710** ✓ (above the 300 threshold)
- All features are available at the time of application ✓
- Missing values are imputed with the training set median (`utilization_rate` has the most missing values, imputed with 45%)

> ⚠️ Note: The training set consists of approved samples only (OTB, "on-the-books"), which introduces **reject inference bias** that must be handled.

---

### Phase 2: Core Algorithm

#### 2a. WOE Binning (logistic regression path)

Taking `utilization_rate` as an example:

| Range | Sample count | Bad debt rate | WOE | IV contribution |
|------|--------|--------|-----|---------|
| 0–30% | 18,200 | 1.9% | +0.62 | 0.041 |
| 30–60% | 14,500 | 3.5% | +0.08 | 0.001 |
| 60–80% | 8,100 | 5.8% | -0.38 | 0.018 |
| 80–100% | 4,200 | 9.2% | -0.94 | 0.052 |

Total IV = **0.112** (predictive, keep)

IV summary for all features:

| Feature | IV |
|------|-----|
| `delinquency_count_24m` | 0.31 |
| `utilization_rate` | 0.11 |
| `dti` | 0.09 |
| `inquiry_count_6m` | 0.08 |
| `credit_history_months` | 0.07 |
| `monthly_income` | 0.04 |
| `loan_amount_requested` | 0.02 |

> `loan_amount_requested` has IV < 0.02 and could be excluded, but it is kept to support regulatory explanations.

#### 2b. Model Training

Using **L2-regularized logistic regression** (preferred by regulators, interpretable):

```
logit(PD) = -3.82
           + 1.45 × WOE(delinquency_count_24m)
           + 0.89 × WOE(utilization_rate)
           + 0.67 × WOE(dti)
           + 0.54 × WOE(inquiry_count_6m)
           + 0.48 × WOE(credit_history_months)
           + 0.21 × WOE(monthly_income)
           + 0.09 × WOE(loan_amount_requested)
```

#### 2c. Calibration

Platt Scaling calibration results on the validation set:

| Score decile | Predicted PD | Actual default rate | Error |
|-----------|---------|-----------|------|
| D1 (lowest risk) | 0.8% | 0.9% | +0.1% |
| D3 | 2.1% | 2.3% | +0.2% |
| D5 | 3.9% | 4.1% | +0.2% |
| D7 | 6.8% | 7.2% | +0.4% |
| D10 (highest risk) | 18.4% | 19.1% | +0.7% |

Calibration error < 1pp, **passed**.

#### 2d. Score Transformation

```
Score = 600 + 40 × log(odds)
       where log(odds) = log((1-PD)/PD)
       Design anchor: PD=5% → Score=600, odds double every 40 points
```

Actual score range distribution: 340–820, truncated to **350–800**.

#### 2e. Reject Inference Handling

The training set consists of approved samples, so **Fuzzy Augmentation** is used to correct it:
- The bad debt rate of rejected samples (about a 15% rejection rate) is estimated as the bad debt rate of marginally approved samples (scores 420–480) × 1.8
- The synthetic bad debt samples are weighted at 0.3 and the model is retrained
- AUC is almost unchanged (+0.001), but PD calibration in the high-score range improves

---

### Phase 3: Validation

| Metric | Training set | Validation set | Threshold | Status |
|------|--------|--------|------|------|
| AUC | 0.81 | **0.79** | > 0.70 | ✓ |
| KS statistic | 0.48 | **0.44** | > 0.30 | ✓ |
| Gini coefficient | 0.62 | **0.58** | — | Reference |
| PSI (vs training) | — | **0.09** | < 0.25 | ✓ |
| Calibration RMSE | — | **0.003** | < 0.01 | ✓ |

**Fairness testing** (gender, age group):
- AUC is 0.76 for applicants under 30 and 0.80 for those 30 and over; the gap is within an acceptable range
- No postal code or ethnicity-related proxy variables are used ✓

---

## Result

### Single Application Output Example

**Applicant**: Wang Daming (王大明), monthly income NT$55,000, DTI 38%, credit history 62 months, 0 delinquencies, utilization 72%, 2 inquiries in the past 6 months

```json
{
  "score": 641,
  "pd": 0.058,
  "risk_grade": "C",
  "top_risk_factors": [
    {"factor": "high_utilization_rate_72pct", "impact": -38},
    {"factor": "dti_38pct", "impact": -22},
    {"factor": "inquiry_count_6m_2", "impact": -11}
  ],
  "metadata": {
    "model": "logistic_regression_woe",
    "auc": 0.79,
    "vintage": "2024-Q4",
    "reject_inference": "fuzzy_augmentation"
  }
}
```

**Decision recommendation**: Score 641, Grade C → conditional approval (credit line reduced to NT$150,000, interest rate 12.5%). Scores < 600 are rejected; scores > 700 receive standard approval.

### Model Deployment Summary

| Item | Old model (2021) | New model (2024-Q4) |
|------|--------------|----------------|
| AUC | 0.74 | **0.79** |
| Current PSI | 0.31 (⚠️ exceeds threshold) | 0.09 ✓ |
| Calibration error (D10) | 3.2% | 0.7% |
| Reject inference | Not handled | Fuzzy Augmentation |

> **Ongoing monitoring**: Calculate PSI monthly; issue a warning when PSI > 0.15 and trigger retraining when PSI > 0.25. Conduct the first vintage review in 2025-Q2.
