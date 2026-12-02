# Example: The Effect of Employee Job Autonomy on Job Satisfaction — A Cross-Level Moderation by Supervisor Support

## Scenario

TalentBridge, a Taiwanese HR consulting firm, was commissioned to analyze survey data from 35 mid-sized manufacturing companies, covering 892 full-time employees. The research questions:

> Does individual-level "job autonomy" predict "job satisfaction"? Does the company-level "supervisor support climate" moderate this relationship?

The researchers suspect that part of the similarity among employees comes from company culture, so they are concerned that OLS regression would underestimate the standard errors.

Data structure:
- Level 1 (individual): job autonomy (`autonomy`, 1-7 scale), tenure (`tenure`, years), job satisfaction (`satisf`, 1-7 scale, dependent variable)
- Level 2 (company): supervisor support climate (`mgr_climate`, company mean score, grand-mean centered), company size (`firm_size`, log of employee count)

---

## Analysis

### Step 1 — Null Model (Unconditional)

Intercept only, to estimate between-group variance:

```
Level 1: satisf_ij = β₀j + r_ij
Level 2: β₀j = γ₀₀ + u₀j
```

Estimation results:

| Parameter | Estimate |
|------|--------|
| Grand mean (γ₀₀) | 4.83 |
| Intercept variance (τ₀₀) | 0.31 |
| Residual variance (σ²) | 0.87 |

**ICC = 0.31 / (0.31 + 0.87) = 0.263**

> 26.3% of the variance in job satisfaction lies at the company level. The ICC is far above the 0.05 threshold. With OLS, the standard errors would be seriously underestimated, so HLM must be used.

---

### Step 2 — Random Intercept Model (Adding Level-1 Predictors)

`autonomy` is **group-mean centered**, which isolates the effect of "an individual's autonomy relative to colleagues in the same company" and avoids confounding it with the company-level effect. `tenure` is also group-mean centered.

```
Level 1: satisf_ij = β₀j + β₁j(autonomy_ij − ā_j) + β₂j(tenure_ij) + r_ij
Level 2: β₀j = γ₀₀ + u₀j
         β₁j = γ₁₀              ← fixed slope (not yet allowed to vary randomly)
         β₂j = γ₂₀
```

Fixed-effects results:

| Predictor | γ | S.E. | t | p |
|----------|---|------|---|---|
| Intercept (γ₀₀) | 4.81 | 0.11 | 43.7 | < .001 |
| autonomy (γ₁₀) | 0.42 | 0.04 | 10.5 | < .001 |
| tenure (γ₂₀) | 0.03 | 0.01 | 3.0 | .003 |

The Level-1 residual variance σ² dropped from 0.87 to 0.64, so the proportion of Level-1 variance explained ≈ 26%.

---

### Step 3 — Adding Level-2 Predictors and the Cross-Level Interaction

Theoretically, in companies with a high supervisor support climate, the autonomy–satisfaction slope for employees may be steeper (because autonomy can be put to better use in a supportive culture). The `autonomy` slope is therefore allowed to vary randomly and is explained by `mgr_climate`:

```
Level 1: satisf_ij = β₀j + β₁j(autonomy_cwc) + β₂j(tenure_cwc) + r_ij

Level 2: β₀j = γ₀₀ + γ₀₁(mgr_climate_j) + γ₀₂(firm_size_j) + u₀j
         β₁j = γ₁₀ + γ₁₁(mgr_climate_j) + u₁j   ← cross-level interaction
         β₂j = γ₂₀
```

Fixed effects:

| Predictor | Level | γ | S.E. | t | p |
|----------|-------|---|------|---|---|
| Intercept (γ₀₀) | — | 4.82 | 0.09 | 53.6 | < .001 |
| mgr_climate (γ₀₁) | 2 | 0.38 | 0.12 | 3.17 | .003 |
| firm_size (γ₀₂) | 2 | −0.07 | 0.06 | −1.17 | .251 |
| autonomy (γ₁₀) | 1 | 0.43 | 0.05 | 8.6 | < .001 |
| **autonomy × mgr_climate (γ₁₁)** | 1×2 | **0.19** | **0.07** | **2.71** | **.008** |
| tenure (γ₂₀) | 1 | 0.03 | 0.01 | 3.1 | .002 |

Random effects:

| Component | Variance | SD | p |
|------|------|-----|---|
| Intercept (τ₀₀) | 0.09 | 0.30 | < .001 |
| autonomy slope (τ₁₁) | 0.04 | 0.20 | .012 |
| Residual (σ²) | 0.63 | 0.79 | — |

---

### Step 4 — Model Comparison

| Model | −2LL | AIC | No. of parameters | Δ deviance (p) |
|------|------|-----|--------|----------------|
| Null | 2,341.6 | 2,347.6 | 3 | — |
| Random Intercept + L1 | 2,178.3 | 2,192.3 | 7 | 163.3 (< .001) |
| Final (+ L2 + cross-level) | 2,152.7 | 2,174.7 | 11 | 25.6 (< .001) |

The Level-2 intercept variance dropped from 0.31 (null) to 0.09, so the proportion of Level-2 variance explained ≈ 71%.

---

## Result

```markdown
## HLM Analysis: Employee Job Autonomy and Job Satisfaction

### Data Structure
| Level | Unit | N |
|-------|------|---|
| Level 1 | Employees | 892 |
| Level 2 | Manufacturing companies | 35 |

### ICC (Null Model)
- ICC = 0.26 (26% of the variance in satisfaction lies at the company level)
- Conclusion: the ICC is significant; OLS would underestimate the standard errors, so HLM is necessary

### Fixed Effects (Final Model)
| Predictor | Level | γ | S.E. | t | p |
|----------|-------|---|------|---|---|
| Intercept | — | 4.82 | 0.09 | 53.6 | < .001 |
| Supervisor support climate | 2 | 0.38 | 0.12 | 3.17 | .003 |
| Company size | 2 | −0.07 | 0.06 | −1.17 | .251 |
| Job autonomy (cwc) | 1 | 0.43 | 0.05 | 8.6 | < .001 |
| Autonomy × supervisor support climate | 1×2 | 0.19 | 0.07 | 2.71 | .008 |
| Tenure (cwc) | 1 | 0.03 | 0.01 | 3.1 | .002 |

### Random Effects
| Component | Variance | SD | p |
|------|------|-----|---|
| Intercept (τ₀₀) | 0.09 | 0.30 | < .001 |
| autonomy slope (τ₁₁) | 0.04 | 0.20 | .012 |
| Residual (σ²) | 0.63 | 0.79 | — |

### Model Comparison
| Model | −2LL | AIC | Parameters | Δ deviance (p) |
|------|------|-----|------|----------------|
| Null | 2341.6 | 2347.6 | 3 | — |
| Final | 2152.7 | 2174.7 | 11 | 188.9 (< .001) |

### Substantive Interpretation
- Job autonomy positively predicts satisfaction (γ = 0.43). Holding other
  conditions constant, each 1-point increase in autonomy raises satisfaction
  by 0.43 points on average
- The cross-level interaction is significant (γ = 0.19): the higher a company's
  supervisor support climate, the stronger the effect of autonomy on satisfaction.
  The effect is 0.62 in companies +1 SD above the mean climate,
  and 0.24 in companies −1 SD below it
- Company size has no significant effect on satisfaction and could be considered
  for removal when trimming the final model

### Limitations
- 35 Level-2 units is at the lower bound of acceptable, so the τ₁₁ estimate carries considerable uncertainty
- The data are cross-sectional, so reverse causation cannot be ruled out, such as employees self-selecting into high-autonomy-culture companies
- Individual-level personality traits (such as self-efficacy) were not controlled, which may lead to an overestimate of the autonomy effect
```
