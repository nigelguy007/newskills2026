# Example: E-Commerce Checkout Flow A/B Test

## Scenario

Irene, a product analyst at MomoBuy (a Taiwanese e-commerce platform), comes to ask:

> "Last month we tested a new checkout flow that replaces the three-step process with a single page. In the test group, 312 of 2,400 users completed a purchase; in the control group, 264 of 2,400 did. That works out to a conversion rate that rose from 11.0% to 13.0%, an increase of 2 percentage points. But the engineers say we need to wait for the p-value. Is this result significant? Is it worth a full rollout?"

Additional information:
- Experiment period: 2026-03-01 to 2026-03-28 (28 days)
- Random assignment: hash of user ID, 2,400 users per group
- Primary metric: checkout completion rate (successful payments / visits to the checkout page)
- Default α of 0.05, pre-registered before the experiment

---

## Analysis

### Step 1: Confirm the hypotheses (pre-registered, so no p-hacking concern)

- **H₀**: The completion rate of the new single-page checkout = the completion rate of the old three-step checkout (p₁ − p₀ = 0)
- **H₁**: The completion rate of the new version > the completion rate of the old version (one-tailed, because we only care about "whether there is an improvement")
- **α = 0.05** (standard threshold, set in advance)

### Step 2: Choose the statistical test

| Condition | This case |
|------|------|
| Data type | Binary (bought / did not buy) → categorical |
| Number of groups | 2 groups (test vs. control) |
| Independence | Users are independent of each other (random assignment) |

→ Use a **Two-proportion Z-test**
(The sample is large enough: n₁p₁ = 312 > 5; n₀p₀ = 264 > 5, so the normal approximation conditions are met)

### Step 3: Calculation

**Raw figures:**

| Group | n | Conversions | Conversion rate |
|------|---|--------|--------|
| Control (old version) | 2,400 | 264 | p₀ = 0.1100 |
| Test (new version) | 2,400 | 312 | p₁ = 0.1300 |

**Pooled proportion:**

```
p̂ = (264 + 312) / (2400 + 2400) = 576 / 4800 = 0.1200
```

**Standard Error:**

```
SE = √[ p̂(1 − p̂)(1/n₀ + 1/n₁) ]
   = √[ 0.12 × 0.88 × (1/2400 + 1/2400) ]
   = √[ 0.1056 × 0.000833 ]
   = √0.00008800
   ≈ 0.009381
```

**Z statistic (one-tailed):**

```
Z = (p₁ − p₀) / SE
  = (0.1300 − 0.1100) / 0.009381
  = 0.0200 / 0.009381
  ≈ 2.132
```

**p-value (one-tailed):**

```
P(Z > 2.132) ≈ 0.0165
```

**95% confidence interval (two-tailed, for reporting):**

```
(p₁ − p₀) ± 1.96 × SE
= 0.0200 ± 1.96 × 0.009381
= 0.0200 ± 0.0184
= [0.0016, 0.0384]
```

**Effect size (Cohen's h):**

```
h = 2 × arcsin(√p₁) − 2 × arcsin(√p₀)
  = 2 × arcsin(0.3606) − 2 × arcsin(0.3317)
  ≈ 2(0.3685) − 2(0.3382)
  ≈ 0.061
```

Cohen's h = 0.06 counts as a **small effect** (< 0.2 is small).

### Step 4: Hypothesis decision

- p-value = 0.0165 < α = 0.05 → **Reject H₀**
- The result is statistically significant

### Step 5: Assess practical significance (IRON LAW check)

> ⚠️ Statistical significance ≠ practical importance; the size of the benefit must be assessed

- Absolute lift: +2.0 percentage points (11% → 13%)
- Relative lift: +18.2%
- Lower bound of the confidence interval: +0.16 pp (even the most pessimistic estimate is still positive)
- MomoBuy gets about 500,000 checkout page visits per month
  → Annualized incremental orders: 500,000 × 12 × 0.020 ≈ **120,000 orders/year**
  → At an average order value of NT$1,200, annual incremental revenue is about **NT$144,000,000**

The benefit is clear. Although Cohen's h is small, the absolute numbers are commercially significant.

---

## Result

```markdown
# Hypothesis Test: MomoBuy Single-Page Checkout Flow A/B Test

## Hypotheses
- H₀: New-version checkout completion rate = old-version checkout completion rate (Δp = 0)
- H₁: New-version checkout completion rate > old-version checkout completion rate (Δp > 0)
- α = 0.05 (one-tailed, set in advance)

## Test Selection
- Test: Two-proportion Z-test
- Rationale: Binary outcome variable, two independent samples, n large enough for the normal approximation
- Assumptions checked:
  - Independence: ✅ Users randomly assigned by user ID hash, no overlap between groups
  - Sample size: ✅ np > 5 for all cells (264, 2136, 312, 2088)
  - No repeated exposure: ✅ Each user assigned only once

## Results
- Test statistic: Z = 2.132
- p-value: 0.0165 (one-tailed)
- Effect size: Cohen's h = 0.06 (small)
- 95% CI for Δp: [+0.16%, +3.84%]
- Absolute lift: +2.0 pp (11.0% → 13.0%)

## Decision
**Reject H₀** (p = 0.0165 < α = 0.05)

## Interpretation
The new single-page checkout is statistically significantly better than the old version (p = 0.0165). Although
Cohen's h = 0.06 is a small effect, an absolute lift of 2 pp at MomoBuy's
traffic scale is estimated to bring in about NT$144M in additional annual revenue. The lower bound of the 95% CI
is still positive (+0.16 pp), showing that even the most conservative estimate has a positive benefit.

We recommend a full rollout, with continued monitoring for 28 days after launch to check whether the conversion rate stays within
[12.16%, 14.84%] (95% CI), to confirm that the experimental result is reproducible.
```

---

**Addendum: common misreadings to flag for Irene**

1. **p = 0.0165 does not mean "there is a 98.35% chance the new version is better"**. The p-value is "the probability of seeing this data assuming H₀ is true," not the probability that H₀ is true (base rate fallacy).

2. **No Bonferroni correction is needed**. This experiment has only one primary metric, so there is no multiple-comparison problem. If secondary metrics such as "average order value" were also tested, their α would need additional adjustment.

3. **"Fail to reject H₀ ≠ H₀ is true"**. If n had been 200 instead of 2,400, insufficient power might have made it impossible to see the same 2 pp difference, but the difference would still exist.

Skipped: I did not recompute the statistics (Z, p-value, CI, Cohen's h are carried over as in the source). Also, I dropped the source's opening line ("I will create the file directly at the correct path…" and the path block), since it is tool chatter, not file content.
