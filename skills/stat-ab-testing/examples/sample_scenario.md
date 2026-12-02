# Example: Impact of Checkout Page Button Color on Purchase Conversion Rate

## Scenario

**Company**: Shopmatic (a mid-sized SaaS e-commerce platform with ~180,000 monthly active users)

**Background**:
Shopmatic's designer proposed changing the primary CTA button on the checkout page from gray to orange. The designer believes orange conveys more urgency and will raise the purchase completion rate. The product manager asked: "How many users do we need to confirm this change works? We plan to run it for two weeks. Is that enough?"

**Existing data (past 30 days)**:
- Average daily checkout page traffic: 6,000 unique sessions/day
- Current button click → order completion conversion rate (baseline): 8.2%
- The team wants an improvement of at least 15% (relative), i.e. 8.2% → 9.4%
- Acceptable error: α = 0.05 (two-tailed), power = 0.80

---

## Analysis

### Step 1: Sample Size Calculation (BEFORE launching the experiment)

Apply the sample size formula for a difference in proportions:

```
p₁ = 0.082  (control)
p₂ = 0.094  (treatment, +15% relative)
MDE = 0.012 (absolute)

Z_α/2 = 1.96  (α=0.05, two-tailed)
Z_β   = 0.842 (power=0.80)

Numerator: (1.96 + 0.842)² × [0.082×0.918 + 0.094×0.906]
     = 7.854 × [0.07528 + 0.08516]
     = 7.854 × 0.16044
     = 1.260

Denominator: (0.094 - 0.082)² = 0.000144

n per group ≈ 1.260 / 0.000144 ≈ 8,750 sessions per group
```

**→ About 8,750 sessions per group are needed, ~17,500 sessions in total.**

Compared with traffic: 6,000 sessions/day, 50/50 split → 3,000 per group per day.

Days required: 8,750 / 3,000 ≈ **2.9 days (statistically)**

### Step 2: Experiment Duration Planning

The raw numbers say 3 days, but a seasonality correction must be added:

- User behavior differs significantly between weekdays and weekends (weekend conversion is typically 2-3 percentage points lower)
- The test must cover **at least 1 full 7-day cycle**, and **2 weeks (14 days)** is recommended

**→ Run for 14 days.** This is well beyond what the statistics require, but it rules out timing bias. Stop after two weeks, with no early stopping.

### Step 3: Experiment Design

**Hypotheses**:
- H₀: The order completion conversion rate is the same for the orange and gray buttons
- H₁: The orange button's conversion rate > the gray button's (one-sided), but the analysis uses a two-tailed test as a conservative choice

**Randomization unit**: User ID (not session), so the same user never switches between groups.

**Primary metric**: Checkout page → order completion conversion rate

**Guardrail metrics (must not decline)**:
- Average order value (AOV) — to prevent orange from triggering impulse purchases that are later refunded
- Page error rate
- Checkout page bounce rate

**Stopping rule**: Fixed horizon. Analyze once at the end of day 14, and do not peek at p-values midway.

### Step 4: Results After the Experiment (Day 14)

| Group | Sessions | Orders | Conversion rate |
|------|---------|-------|-------|
| Control (gray) | 41,820 | 3,517 | 8.41% |
| Treatment (orange) | 41,950 | 3,912 | 9.33% |

**Observed difference**: +0.92 percentage points (+10.9% relative lift)

**Significance test (Z-test for proportions)**:

```
pooled p = (3517 + 3912) / (41820 + 41950) = 0.0887
SE = sqrt(0.0887 × 0.9113 × (1/41820 + 1/41950)) = 0.00197

Z = (0.0933 - 0.0841) / 0.00197 = 4.67

p-value ≈ 0.000003  (< 0.0001)
95% CI: [+0.53%, +1.31%]
```

**Guardrail metrics**:
- AOV: Control $142, Treatment $139 (difference -2.1%, not significant)
- Page error rate: flat across both groups
- Bounce rate: flat across both groups

---

## Result

```markdown
# A/B Test Design: Checkout Page CTA Button Color (Gray → Orange)

## Hypothesis
- H₀: No difference in order completion conversion rate between the two groups
- H₁: The orange button's conversion rate is higher than the gray button's
- Primary metric: Checkout page order completion conversion rate
- MDE: +15% relative (8.2% → 9.4%)

## Sample Size
- Baseline rate: 8.2%
- Required N per group: ~8,750 sessions
- Estimated duration: 14 days (covering 2 full cycles)

## Results (post-test, Day 14)
| Metric | Control | Treatment | Diff | CI (95%) | p-value |
|--------|---------|-----------|------|----------|---------|
| Conversion rate | 8.41% | 9.33% | +0.92pp (+10.9%) | [+0.53%, +1.31%] | <0.0001 |
| AOV | $142 | $139 | -$3 (-2.1%) | [-$6, +$0.4] | 0.11 |

## Decision
**Ship** — The orange button achieved both statistical and practical significance (p<0.0001; the CI lower bound of +0.53pp already exceeds the business threshold).
The AOV guardrail shows no significant decline. We recommend a full rollout, and tracking retention for the following 30 days
to confirm the lift is not caused by a novelty effect.
```

> **Note:** The actual relative lift is +10.9%, below the originally planned MDE of +15%, but because the sample size was ample, the result is still significant. This is exactly why the sample size should be calculated up front: if the test had run for only 3 days (~18,000 sessions), the same effect size would have given p = 0.08 and been wrongly judged "ineffective."
