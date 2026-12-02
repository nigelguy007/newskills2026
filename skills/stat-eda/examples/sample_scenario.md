# Example: EDA Before Member Churn Prediction — PChome Store Order Dataset

## Scenario

The data science team at PChome's online store (PChome 商城) is preparing to build a "90-day member churn prediction" model. An analyst has received a dataset of orders and member records from
2024-01-01 to 2025-03-31, with 15 columns and about 320,000 records, and wants to know: "What condition is this data in? Are there problems to deal with first?"

Original data columns:
`member_id`, `order_date`, `order_amount`, `item_count`, `category`,
`payment_method`, `is_member_plus`, `member_since`, `last_login_days`,
`refund_amount`, `coupon_used`, `device_type`, `region`, `support_tickets`,
`churned_90d` (target variable, 1 = no repeat purchase within 90 days)

---

## Analysis

### Step 0: Split first, then explore

The dataset has 320,412 records. It is split by `member_id` with a stratified split (stratified on `churned_90d`):

- Train: 256,329 records (80%)
- Test: 64,083 records (20%)

**All later EDA looks at the train set only.** Data quality checks (nulls, types, duplicates) are the exception and may be run once on the full dataset first, but distribution analysis is strictly limited to train.

---

### Step 1: Data quality scan (full dataset)

| Issue | Column | Count / Share | Initial action |
|-------|--------|---------------|----------------|
| Missing values | `refund_amount` | 87,213 / 27.2% | See MNAR analysis below |
| Missing values | `last_login_days` | 4,109 / 1.3% | Missing at random, impute with the median |
| Missing values | `support_tickets` | 891 / 0.3% | Fill with 0 (no tickets = 0) |
| Duplicate member_id | — | 312 records (the same member_id appears twice, with different order dates) | Keep; these are normal repeat orders |
| Outliers | `order_amount` | 23 records > 500,000 | Investigated and found to be corporate purchasing accounts; flag but keep |

**MNAR investigation of missing `refund_amount` values:**

Of the 87,213 missing records, 92% have `is_member_plus = 0` (non-Plus members).
Cross-checking against the refund process documentation: non-Plus members go through a third-party refund flow, and the system does not write back
`refund_amount`. So missing means "a non-Plus member had no refund, or the refund amount was not recorded", which is
MNAR (Missing Not at Random).

**Handling**: Do not use mean imputation. Add a binary column `refund_data_available` (0/1),
fill missing `refund_amount` values with 0, and at the modeling stage include an interaction with `is_member_plus`.

---

### Step 2: Univariate distributions (train set, N = 256,329)

| Variable | Mean | Median | Std | Min | Max | Distribution shape |
|----------|------|--------|-----|-----|-----|--------------------|
| `order_amount` | 1,842 | 890 | 4,210 | 59 | 498,000 | Heavily right-skewed (log-normal) |
| `item_count` | 2.4 | 2 | 1.9 | 1 | 48 | Right-skewed, mode = 1 |
| `last_login_days` | 34.2 | 18 | 51.7 | 0 | 365 | Right-skewed |
| `support_tickets` | 0.31 | 0 | 0.82 | 0 | 12 | Zero-inflated count distribution |

We recommend log-transforming `order_amount` before using it in the model; for `support_tickets`, consider a
Poisson or negative binomial distribution.

---

### Step 3: Bivariate analysis and Simpson's Paradox check

**Initial finding**: Members with `coupon_used = 1` have a churn rate of 41%, higher than the 38% for members who did not use coupons.
→ On the surface, "people who use coupons are more likely to churn."

**After stratifying by `is_member_plus`:**

| Group | Churn rate, coupon_used=1 | Churn rate, coupon_used=0 |
|-------|---------------------------|---------------------------|
| Plus members | 22% | 28% |
| Non-Plus members | 51% | 58% |

**Within both subgroups, members who used coupons have a lower churn rate.** The aggregate trend reverses = Simpson's
Paradox. The reason: non-Plus members make up 78% of coupon users, which pulls up the overall churn rate.

**Conclusion**: Coupons themselves may have a retention effect, but the effect is masked by Plus membership status. The model must
include a `coupon_used × is_member_plus` interaction term, or be built separately for each group.

---

### Step 4: Data leakage detection

Compute the Pearson r between every numeric feature and `churned_90d`:

| Feature | r | Notes |
|---------|---|-------|
| `refund_amount` | **0.97** | 🚨 Suspected leakage |
| `last_login_days` | 0.61 | Reasonable: the longer since last login, the more likely to churn |
| `support_tickets` | 0.38 | Reasonable |
| `order_amount` | -0.22 | Reasonable: higher spenders are stickier |

The correlation coefficient between `refund_amount` and the target is 0.97. Investigation showed that **refund records are only written after the order
cycle has ended**. If the user's observation window is "the past 90 days", a high refund amount directly equals
"a follow-up refund after churn behavior has already occurred", so it is a consequence of the target, not a cause.

**Handling**: Remove `refund_amount` from the feature set and keep the binary column `refund_data_available`.

---

## Result

# EDA Report: PChome Order and Member Dataset (Train Set)

## Dataset Overview
- Rows: 256,329 (Train), 320,412 (full)
- Date range: 2024-01-01 — 2025-03-31
- Key columns: order behavior (9), member attributes (4), target (1)

## Data Quality

| Issue | Column | Count / Share | Action |
|-------|--------|---------------|--------|
| MNAR missingness | `refund_amount` | 87,213 / 27.2% | Fill with 0 + add `refund_data_available` |
| Random missingness | `last_login_days` | 4,109 / 1.3% | Median imputation (18 days) |
| Sparse missingness | `support_tickets` | 891 / 0.3% | Fill with 0 |
| Corporate account outliers | `order_amount` | 23 records | Flag as `is_corporate=1`, keep |

## Key Statistics

| Variable | Mean | Median | Std | Min | Max | Distribution |
|----------|------|--------|-----|-----|-----|-------------|
| `order_amount` | 1,842 | 890 | 4,210 | 59 | 498,000 | Heavily right-skewed |
| `item_count` | 2.4 | 2 | 1.9 | 1 | 48 | Right-skewed |
| `last_login_days` | 34.2 | 18 | 51.7 | 0 | 365 | Right-skewed |
| `support_tickets` | 0.31 | 0 | 0.82 | 0 | 12 | Zero-inflated |

## Key Findings
1. **Coupon use and churn rate show a Simpson's Paradox**: in aggregate the relationship looks positive (r = +0.06),
   but after stratification it is negative within both subgroups; Plus membership is a confounding variable, so the model needs an interaction term.
2. **`refund_amount` is a target-leakage feature** (r = 0.97): refunds are a result of churn, not a cause,
   and it has been removed from the feature set.
3. **The missing `refund_amount` values are MNAR**, highly correlated with `is_member_plus`; mean imputation
   would introduce systematic bias, so a binary availability flag replaces it.

## Recommendations
- Apply a log1p transform to `order_amount` before feeding it to the model
- Add a `coupon_used × is_member_plus` interaction feature
- Extend stratified analysis to `region` and `device_type` (whether they also show a Simpson's Paradox has not yet been checked)
- For `support_tickets`, consider Poisson regression or a negative binomial distribution to handle the zero inflation
