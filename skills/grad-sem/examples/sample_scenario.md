# Example: SEM Validation of Employee Digital Tool Adoption Behavior

## Scenario

TalentSync is a Taiwanese B2B SaaS company. In 2024 it introduced an AI scheduling assistant into its HR platform. Six months after launch, the product research team surveyed 312 enterprise users to validate the following theoretical model:

> **Perceived usefulness (PU)** and **perceived ease of use (PEOU)** jointly influence **behavioral intention (BI)**, and PEOU also influences BI indirectly through PU (an extension of the TAM framework). In addition, **organizational support (OS)** is hypothesized to positively influence PU.

Researcher Wendy's question: "I collected 312 responses, and each construct has 3-4 Likert-scale items. How do I validate the whole theoretical model? Which comes first, the measurement model or the structural model?"

Survey items:
- **PU** (4 items): PU1–PU4, e.g. "This AI feature improves my work efficiency"
- **PEOU** (3 items): PEOU1–PEOU3, e.g. "This system is easy to learn"
- **OS** (3 items): OS1–OS3, e.g. "My supervisor encourages me to use this system"
- **BI** (3 items): BI1–BI3, e.g. "I intend to keep using this feature in the future"

---

## Analysis

### Step 1 — Check the prerequisites

- N = 312. There are about 38 estimated parameters (13 factor loadings + 6 structural paths + residuals), so N/param ≈ 8.2.
  - **Marginal pass** (slightly below the ideal 10:1). This must be addressed in the limitations section.
- All skewness coefficients fall within ±1.5 and kurtosis does not exceed ±3. **MLR (Robust ML)** estimation is used to guard against the effects of non-normality.
- The analysis uses the R `lavaan` package and the two-step approach (Anderson & Gerbing, 1988).

---

### Step 2 — Measurement model (CFA)

**lavaan model syntax:**

```r
cfa_model <- '
  PU   =~ PU1 + PU2 + PU3 + PU4
  PEOU =~ PEOU1 + PEOU2 + PEOU3
  OS   =~ OS1 + OS2 + OS3
  BI   =~ BI1 + BI2 + BI3
'
fit_cfa <- cfa(cfa_model, data = talentsync_df,
               estimator = "MLR", std.lv = TRUE)
```

**Standardized factor loadings (all p < .001):**

| Construct | Item | Std. Loading | AVE | CR |
|------|------|-------------|-----|-----|
| PU | PU1 | 0.78 | — | — |
| PU | PU2 | 0.82 | — | — |
| PU | PU3 | 0.75 | — | — |
| PU | PU4 | 0.80 | **0.62** | **0.87** |
| PEOU | PEOU1 | 0.71 | — | — |
| PEOU | PEOU2 | 0.84 | — | — |
| PEOU | PEOU3 | 0.79 | **0.61** | **0.82** |
| OS | OS1 | 0.68 | — | — |
| OS | OS2 | 0.76 | — | — |
| OS | OS3 | 0.73 | **0.52** | **0.77** |
| BI | BI1 | 0.86 | — | — |
| BI | BI2 | 0.88 | — | — |
| BI | BI3 | 0.83 | **0.73** | **0.89** |

Convergent validity (AVE ≥ 0.50, CR ≥ 0.70) is satisfied for all constructs.

**Discriminant validity (Fornell-Larcker criterion):** The square root of each construct's AVE is greater than its correlations with the other constructs, so the discriminant validity test is passed.

---

### Step 3 — Evaluate measurement model fit

| Index | Value | Threshold | Assessment |
|-------|-------|-----------|------------|
| CFI | 0.96 | ≥ 0.90 | ✓ Pass |
| TLI | 0.95 | ≥ 0.90 | ✓ Pass |
| RMSEA | 0.051 | ≤ 0.08 | ✓ Pass |
| SRMR | 0.049 | ≤ 0.08 | ✓ Pass |
| χ²/df | 1.87 | ≤ 3.0 | ✓ Pass |

**Modification indices (MI):** The highest MI is for the residual covariance between PU1 and PU3 (MI = 8.4). Because the two items are semantically similar (both concern "efficiency"), the **decision was not to modify the model**. A modification would lack theoretical justification and could lead to overfitting.

---

### Step 4 — Structural model estimation

**lavaan structural path syntax:**

```r
sem_model <- '
  PU   =~ PU1 + PU2 + PU3 + PU4
  PEOU =~ PEOU1 + PEOU2 + PEOU3
  OS   =~ OS1 + OS2 + OS3
  BI   =~ BI1 + BI2 + BI3

  # Structural paths
  PU ~ PEOU + OS
  BI ~ PU + PEOU
'
fit_sem <- sem(sem_model, data = talentsync_df,
               estimator = "MLR", std.lv = TRUE)
```

**Structural path results:**

| Path | Std. β | S.E. | p-value | Supported? |
|------|--------|------|---------|------------|
| PEOU → PU | 0.51 | 0.07 | < .001 | Yes |
| OS → PU | 0.34 | 0.08 | < .001 | Yes |
| PU → BI | 0.47 | 0.09 | < .001 | Yes |
| PEOU → BI | 0.22 | 0.09 | .015 | Yes |

**Variance explained in the endogenous constructs:**
- R²(PU) = 0.48 (PEOU and OS together explain 48% of the variance in PU)
- R²(BI) = 0.54

**Indirect effects (bootstrapping, 5,000 resamples):**

| Indirect path | Indirect effect | 95% CI | Significant? |
|----------|---------|--------|--------|
| PEOU → PU → BI | 0.24 | [0.13, 0.37] | Yes |
| OS → PU → BI | 0.16 | [0.07, 0.27] | Yes |

The direct effect of PEOU on BI (0.22) together with its indirect effect (0.24) shows that PU is a **partial mediator**, not a full mediator.

---

## Result

## SEM Analysis: TalentSync AI Scheduling Assistant Adoption Model

### Measurement Model (CFA)

| Construct | Indicator | Std. Loading | AVE | CR |
|-----------|-----------|-------------|-----|-----|
| PU | PU1–PU4 | 0.75–0.82 | 0.62 | 0.87 |
| PEOU | PEOU1–PEOU3 | 0.71–0.84 | 0.61 | 0.82 |
| OS | OS1–OS3 | 0.68–0.76 | 0.52 | 0.77 |
| BI | BI1–BI3 | 0.83–0.88 | 0.73 | 0.89 |

### Model Fit

| Index | Value | Threshold | Assessment |
|-------|-------|-----------|------------|
| CFI | 0.96 | ≥ 0.90 | Pass |
| TLI | 0.95 | ≥ 0.90 | Pass |
| RMSEA | 0.051 | ≤ 0.08 | Pass |
| SRMR | 0.049 | ≤ 0.08 | Pass |

### Structural Paths

| Path | Std. β | S.E. | p-value | Supported? |
|------|--------|------|---------|------------|
| PEOU → PU | 0.51 | 0.07 | < .001 | Yes |
| OS → PU | 0.34 | 0.08 | < .001 | Yes |
| PU → BI | 0.47 | 0.09 | < .001 | Yes |
| PEOU → BI | 0.22 | 0.09 | .015 | Yes |

### Key Findings

- Overall model fit is good, and the extended TAM framework is supported.
- **Perceived ease of use (PEOU)** is the most important antecedent of behavioral intention. Its direct effect (β = 0.22) and its indirect effect through PU (β = 0.24) are comparable in size, showing that PU is a **partial mediator**.
- **Organizational support (OS)** influences behavioral intention indirectly through PU (95% CI: [0.07, 0.27]). Product rollout strategy should both improve interface usability and secure supervisor endorsement.
- R²(BI) = 0.54, so the model has good explanatory power.

### Limitations

- The N/parameter ratio (8.2:1) is slightly below the recommended 10:1, so the standard errors of the path coefficients may be slightly underestimated.
- The cross-sectional design cannot rule out equivalent models (for example, reverse causation in the BI → PU direction).
- Common method variance (CMV) is a risk. Future research is advised to incorporate objective behavioral log data.
