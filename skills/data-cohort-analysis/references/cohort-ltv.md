# Cohort LTV Projection from Retention Data

LTV (Lifetime Value) is the present value of the total revenue a cohort brings in over its entire lifetime. Projecting LTV from cohort retention data is the most direct method with the fewest assumptions, because the retention curve itself is observed from real user behavior.

---

## Core Formula

```
LTV = Σ (retention_n × ARPU_n × discount_n)
      for n = 0, 1, 2, ... until curve flattens near zero
```

| Variable | Definition |
|------|------|
| `retention_n` | Retention rate at Month n (M0 = 1.0) |
| `ARPU_n` | Average revenue per active user in Month n |
| `discount_n` | Discount factor for period n = `1 / (1 + r)^n`, where r = monthly discount rate |

If ARPU is the same every month (a simplifying assumption), it can be factored out:

```
LTV = ARPU × Σ (retention_n × discount_n)
```

---

## Minimum Viable Dataset

Before you start calculating, you need:

1. **Retention matrix**: at least 6 months of observed data, or a retention curve that has clearly flattened
2. **ARPU (per cohort, per month)**: for subscriptions, use MRR / active users; for transactional businesses, use average monthly spend / active users
3. **Discount rate**: B2C SaaS commonly uses a 10% annual rate (≈ 0.80% monthly); if you are unsure, compute undiscounted LTV first by using 0

---

## Step 1: Organize the Cohort Retention Curve

The example below uses a fictional SaaS product. The 2024-01 cohort started with 1,000 users:

| Month | Surviving users | Retention |
|------|---------|-----------|
| M0 | 1,000 | 100.0% |
| M1 | 650 | 65.0% |
| M2 | 480 | 48.0% |
| M3 | 400 | 40.0% |
| M4 | 370 | 37.0% |
| M5 | 355 | 35.5% |
| M6 | 348 | 34.8% |

The curve flattens out between M4 and M6, which means a stable core user base has formed (the **flattening tail**).

---

## Step 2: Decide How Many Months to Observe

The problem: the data only goes up to M6, but users may keep paying for another 2-3 years.

There are three ways to handle this:

### Method A: Truncated calculation (conservative, only counts observed values)

Calculate only the observed M0–M6. LTV is underestimated, but it is 100% based on real data.

### Method B: Extrapolate the plateau (most common)

If the retention curve flattens after M4, assume that from then on each month's retention equals the average of the last few periods, up to a reasonable cutoff month (usually 24-36 months).

Extrapolation rules:
- Take the M4–M6 average retention: (37.0% + 35.5% + 34.8%) / 3 ≈ **35.8%**
- From M7 onward, monthly retention is fixed at 35.8% (relative to M0, not month-over-month)
- Set the cutoff month to M24

### Method C: Fit a mathematical model (requires enough data points)

Fit the retention curve with a shifted-Beta-geometric (sBG) model or a negative binomial model, then predict the future. This suits cases with enough data (>12 months observed) where a more precise LTV is needed. It is not covered in this document; see Fader & Hardie 2007.

---

## Step 3: Calculate LTV (Method B, Extrapolated to M24)

**Assumptions**:
- ARPU = $20/month (constant, simplified)
- Monthly discount rate r = 0.83% (equivalent to 10% annualized)
- M7–M24 retention fixed at 35.8%

Discount factor formula: `d_n = 1 / (1.0083)^n`

| Month | Retention | ARPU | Discount | Discounted revenue |
|------|-----------|------|----------|---------|
| M0 | 100.0% | $20 | 1.0000 | $20.00 |
| M1 | 65.0% | $20 | 0.9918 | $12.89 |
| M2 | 48.0% | $20 | 0.9836 | $9.44 |
| M3 | 40.0% | $20 | 0.9754 | $7.80 |
| M4 | 37.0% | $20 | 0.9673 | $7.16 |
| M5 | 35.5% | $20 | 0.9593 | $6.81 |
| M6 | 34.8% | $20 | 0.9513 | $6.62 |
| M7 | 35.8% | $20 | 0.9434 | $6.76 |
| M8 | 35.8% | $20 | 0.9356 | $6.71 |
| … | … | … | … | … |
| M24 | 35.8% | $20 | 0.8195 | $5.87 |

**Observed LTV for M0–M6 (discounted)**: $20.00 + $12.89 + ... ≈ **$70.72**

**Extrapolated LTV for M7–M24 (discounted)**: 18 months × 35.8% × $20 × average discount factor (≈ 0.877) ≈ **$112.58**

**Total LTV (24 months) ≈ $183**

---

## Step 4: Python Calculation Script

```python
def compute_ltv(retentions, arpu_per_month, monthly_discount_rate=0.0083,
                plateau_retention=None, project_to_month=24):
    """
    retentions: list of observed retention rates, e.g. [1.0, 0.65, 0.48, ...]
                Index = month number (M0 = index 0)
    arpu_per_month: float or list; if float, assumed constant
    plateau_retention: float; if set, extend curve beyond observed data
    project_to_month: final month to include in LTV calculation
    """
    if isinstance(arpu_per_month, (int, float)):
        arpu_per_month = [arpu_per_month] * (project_to_month + 1)

    full_retentions = list(retentions)

    # extend with plateau if needed
    if plateau_retention is not None:
        while len(full_retentions) <= project_to_month:
            full_retentions.append(plateau_retention)

    ltv = 0.0
    breakdown = []
    for n in range(min(len(full_retentions), project_to_month + 1)):
        ret = full_retentions[n]
        arpu = arpu_per_month[n] if n < len(arpu_per_month) else arpu_per_month[-1]
        discount = 1 / (1 + monthly_discount_rate) ** n
        contribution = ret * arpu * discount
        ltv += contribution
        breakdown.append({
            "month": n,
            "retention": ret,
            "arpu": arpu,
            "discount": round(discount, 4),
            "contribution": round(contribution, 2),
            "cumulative_ltv": round(ltv, 2)
        })

    return ltv, breakdown


# Usage example
retentions = [1.0, 0.65, 0.48, 0.40, 0.37, 0.355, 0.348]
ltv, breakdown = compute_ltv(
    retentions=retentions,
    arpu_per_month=20,
    monthly_discount_rate=0.0083,
    plateau_retention=0.358,
    project_to_month=24
)
print(f"24-month LTV: ${ltv:.2f}")
for row in breakdown[:8]:
    print(row)
```

---

## Comparing LTV Across Cohorts

After calculating LTV for several cohorts, build a comparison table:

| Cohort | M1 Ret | M3 Ret | M6 Ret | Plateau | 24M LTV |
|--------|--------|--------|--------|---------|---------|
| 2024-01 | 65% | 40% | 35% | 35.8% | $183 |
| 2024-02 | 60% | 35% | 30% | 30.2% | $157 |
| 2024-03 | 70% | 48% | 41% | 40.5% | $208 |
| 2024-04 | 68% | 45% | 39% | — | TBD |

**Key reading points**:

- The 2024-03 cohort's LTV is 14% higher than 2024-01. What happened at that point in time? (Map it to the product changelog, onboarding redesigns, or marketing channel changes.)
- 2024-02 is the worst cohort. Check whether a specific acquisition channel brought in low-quality users.

---

## Handling Non-Constant ARPU

A common situation in subscription businesses: ARPU is lower in the early months (trials, discounts) and stabilizes later.

```python
# Example with non-uniform ARPU
arpu_schedule = [
    5.0,   # M0: trial month $5
    15.0,  # M1: standard monthly fee begins
    20.0,  # M2
    20.0,  # M3+
]
# Just pass in a list; the script uses the last value for any months beyond it
ltv, _ = compute_ltv(
    retentions=retentions,
    arpu_per_month=arpu_schedule,
    plateau_retention=0.358,
    project_to_month=24
)
```

For e-commerce (non-subscription), ARPU may rise with cohort age (long-time customers buy more often). In that case, we recommend observing "average monthly spend by cohort age" as the ARPU input rather than a global ARPU.

---

## Discount Rate Selection Guide

| Scenario | Suggested monthly discount rate | Annualized equivalent |
|------|------------|---------|
| Early-stage startup (high cost of capital) | 1.5–2.0% | 19–27% |
| Growth-stage SaaS | 0.8–1.0% | 10–13% |
| Stable large company | 0.4–0.6% | 5–7% |
| No discounting (comparison baseline) | 0% | 0% |

If you are unsure, **start with 0% to compute nominal LTV**, then compute discounted LTV at 10% annualized, and report both numbers together. The effect of discounting on 24-month LTV is usually 10-15%, which is not a decisive difference.

---

## Common Pitfalls

**Double-counting revenue at M0 retention = 100%**: M0 is the month of acquisition, and the cost is usually booked in the same period, so including M0 revenue in LTV is correct. But when comparing against CAC, make sure both use the same basis (both include M0 or both exclude it).

**Extrapolating too aggressively**: If the retention curve has not yet flattened (it is still declining) and you assume a plateau anyway, you will badly overestimate LTV. Wait until the month-over-month drop has been < 1pp for 2–3 consecutive months before applying the plateau assumption.

**Using global ARPU instead of cohort-specific ARPU**: Different cohorts may come from different channels with different spending power. Using a global ARPU underestimates the LTV of high-spending cohorts and overestimates the LTV of low-spending ones.

**Ignoring cohort size**: LTV estimates for a 10-person cohort have very high variance and should not be compared with equal weight against a 1,000-person cohort. Include the cohort size when reporting.

**Stopping the analysis once LTV > CAC**: LTV/CAC > 3 is a common threshold, but the **payback period** (how many months to recover CAC) matters more. A very high LTV with an 18-month payback can still be fatal for cash flow.

---

## Calculating Payback Period

```
Payback Period = smallest n such that cumulative_ltv(n) >= CAC
```

You can read it directly from the `cumulative_ltv` column in the `breakdown` table above:

```python
cac = 80  # customer acquisition cost $80

payback = None
for row in breakdown:
    if row["cumulative_ltv"] >= cac:
        payback = row["month"]
        break

print(f"Payback period: Month {payback}")
# → Payback period: Month 6
```

If `cumulative_ltv` still has not exceeded CAC within 24 months, that cohort is unprofitable.
