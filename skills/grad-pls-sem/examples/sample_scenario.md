# Example: PLS-SEM Analysis of Mobile Payment Adoption Intention

## Scenario

**Researcher**: A doctoral student in the management school of a national university in Taiwan, writing a dissertation on mobile payment usage intention.

**Research question**: What factors influence the adoption of mobile payment (such as LINE Pay and JKOPAY) among small and medium-sized enterprise (SME) owners in Taiwan?

**Research model**:
- Exogenous constructs (3): **Perceived Usefulness** (PU, reflective, 4 items), **Perceived Ease of Use** (PEOU, reflective, 3 items), **Service Quality** (SQ, formative, 4 items)
- Mediating construct (1): **Attitude toward Use** (ATT, reflective, 3 items)
- Endogenous construct (1): **Adoption Intention** (BI, reflective, 3 items)

**Question**: "My sample is only N = 143, and my advisor said it isn't enough for CB-SEM and suggested switching to PLS-SEM. I ran it in SmartPLS 4, but I'm not sure how to interpret the results, which numbers to report, or how to handle Service Quality (it's formative)."

**Data characteristics**: N = 143 (questionnaire survey of Taiwanese SME owners), 7-point Likert scale, non-normal distribution (Skewness > 1.0 for most items).

---

## Analysis

### Step 1 — Confirm the Model Specification Is Reasonable

**Why PLS-SEM?**
- N = 143; at most 1 path points to BI (ATT → BI), and 3 paths point to ATT (PU, PEOU, SQ → ATT). The PLS minimum threshold = 10 × 3 = 30, which 143 far exceeds, but it is still on the small side for CB-SEM.
- The model contains a formative construct (SQ): CB-SEM cannot directly estimate a formative model.
- The research goal is prediction and explaining variance (R²), not strict theory testing (CFI/RMSEA are not needed).

**Construct specification**:
- PU, PEOU, ATT, BI → Reflective (the indicators reflect the latent concept; removing one item does not change the meaning of the construct)
- SQ → Formative (four dimensions jointly constitute service quality: system stability, response speed, privacy and security, customer support; missing any one dimension changes the construct)

---

### Step 2 — Evaluate the Reflective Measurement Model

SmartPLS 4 bootstrapping (5,000 samples) results:

**Indicator Reliability (Factor Loadings)**

| Construct | Indicator | Loading | t-value |
|------|------|---------|---------|
| PU | PU1 | 0.82 | 18.4 |
| PU | PU2 | 0.79 | 15.2 |
| PU | PU3 | 0.85 | 22.1 |
| PU | PU4 | 0.71 | 10.3 |
| PEOU | PEOU1 | 0.88 | 26.7 |
| PEOU | PEOU2 | 0.84 | 19.8 |
| PEOU | PEOU3 | 0.78 | 14.1 |
| ATT | ATT1 | 0.91 | 38.2 |
| ATT | ATT2 | 0.87 | 29.5 |
| ATT | ATT3 | 0.83 | 21.6 |
| BI | BI1 | 0.93 | 47.3 |
| BI | BI2 | 0.89 | 31.4 |
| BI | BI3 | 0.86 | 24.8 |

All loadings ≥ 0.70 ✓ (the lowest, PU4 = 0.71, is borderline but acceptable)

**Convergent Validity and Reliability**

| Construct | CR | AVE | Cronbach's α |
|------|----|-----|--------------|
| PU | 0.884 | 0.658 | 0.836 |
| PEOU | 0.880 | 0.709 | 0.797 |
| ATT | 0.912 | 0.776 | 0.856 |
| BI | 0.928 | 0.811 | 0.883 |

CR ≥ 0.70 ✓, AVE ≥ 0.50 ✓ (convergent validity is established)

**Discriminant Validity (HTMT)**

| | PU | PEOU | ATT | BI |
|--|-----|------|-----|-----|
| PU | — | | | |
| PEOU | 0.61 | — | | |
| ATT | 0.74 | 0.68 | — | |
| BI | 0.72 | 0.65 | 0.81 | — |

All HTMT < 0.90 ✓ (discriminant validity is established)

> **Note**: HTMT is used here instead of Fornell-Larcker because, in PLS-SEM, HTMT is more sensitive for assessing discriminant validity and is recommended as the first choice (Henseler et al., 2015).

---

### Step 3 — Evaluate the Formative Measurement Model (SQ)

**Indicator Collinearity (VIF)**

| Indicator | Content | VIF |
|------|------|-----|
| SQ1 | System stability | 2.34 |
| SQ2 | Response speed | 1.87 |
| SQ3 | Privacy and security | 2.51 |
| SQ4 | Customer support | 1.62 |

All VIF < 5.0 ✓ (no serious collinearity problem)

**Indicator Weights (Bootstrapping, 5,000 samples)**

| Indicator | Weight | t-value | p-value | Significant? |
|------|--------|---------|---------|--------|
| SQ1 (System stability) | 0.38 | 4.21 | < 0.001 | ✓ |
| SQ2 (Response speed) | 0.29 | 2.87 | 0.004 | ✓ |
| SQ3 (Privacy and security) | 0.41 | 4.56 | < 0.001 | ✓ |
| SQ4 (Customer support) | 0.18 | 1.73 | 0.084 | ✗ |

The SQ4 weight is not significant (p = 0.084). **Recommendation**: Keep SQ4. "Customer support" is theoretically an essential dimension of service quality, and a formative indicator should not be dropped solely because it is statistically non-significant. However, you need to explain this in the dissertation and support it with the loading (SQ4 loading = 0.62, so it is still correlated with the construct).

---

### Step 4 — Evaluate the Structural Model

**Path Coefficients and Hypothesis Tests** (Bootstrapping 95% CI)

| Hypothesis | Path | β | t-value | p-value | 95% CI | f² | Supported? |
|------|------|---|---------|---------|---------|-----|--------|
| H1 | PU → ATT | 0.31 | 4.12 | < 0.001 | [0.16, 0.46] | 0.12 | ✓ |
| H2 | PEOU → ATT | 0.24 | 3.38 | 0.001 | [0.10, 0.38] | 0.07 | ✓ |
| H3 | SQ → ATT | 0.28 | 3.74 | < 0.001 | [0.13, 0.43] | 0.09 | ✓ |
| H4 | ATT → BI | 0.67 | 12.84 | < 0.001 | [0.56, 0.78] | 0.81 | ✓ |

Interpreting f²: 0.02 = small, 0.15 = medium, 0.35 = large (Cohen, 1988)
- H4 (ATT → BI) f² = 0.81, a large effect ✓
- H1 (PU → ATT) f² = 0.12, close to a medium effect
- H3 and H2 are small-to-medium effects

**Model Quality**

| Endogenous Construct | R² | Q² (Blindfolding, d=7) |
|---------|-----|----------------------|
| ATT | 0.548 | 0.387 |
| BI | 0.449 | 0.351 |

- ATT R² = 0.548 (moderate-to-high explanatory power); BI R² = 0.449 (moderate)
- Q² > 0 → both endogenous constructs have predictive relevance ✓

---

## Result

```markdown
## PLS-SEM Analysis: Mobile Payment Adoption Intention Study (N = 143)

### Reflective Measurement Assessment
| Construct | Indicator | Loading | CR | AVE | HTMT (max) |
|-----------|-----------|---------|-----|-----|------------|
| PU | PU1–PU4 | 0.71–0.85 | 0.884 | 0.658 | 0.74 |
| PEOU | PEOU1–PEOU3 | 0.78–0.88 | 0.880 | 0.709 | 0.68 |
| ATT | ATT1–ATT3 | 0.83–0.91 | 0.912 | 0.776 | 0.81 |
| BI | BI1–BI3 | 0.86–0.93 | 0.928 | 0.811 | 0.81 |

### Formative Measurement Assessment (SQ)
| Construct | Indicator | Weight | VIF | p-value |
|-----------|-----------|--------|-----|---------|
| SQ | SQ1 (System stability) | 0.38 | 2.34 | < 0.001 |
| SQ | SQ2 (Response speed) | 0.29 | 1.87 | 0.004 |
| SQ | SQ3 (Privacy and security) | 0.41 | 2.51 | < 0.001 |
| SQ | SQ4 (Customer support) | 0.18 | 1.62 | 0.084* |

*The SQ4 weight does not reach p < 0.05, but it is retained because of its theoretical necessity (loading = 0.62)

### Structural Model
| Path | β | t-value | p-value | f² | Supported? |
|------|---|---------|---------|-----|------------|
| PU → ATT | 0.31 | 4.12 | < 0.001 | 0.12 | Yes |
| PEOU → ATT | 0.24 | 3.38 | 0.001 | 0.07 | Yes |
| SQ → ATT | 0.28 | 3.74 | < 0.001 | 0.09 | Yes |
| ATT → BI | 0.67 | 12.84 | < 0.001 | 0.81 | Yes |

### Model Quality
| Endogenous Construct | R² | Q² |
|---------------------|-----|-----|
| ATT (Attitude toward Use) | 0.548 | 0.387 |
| BI (Adoption Intention) | 0.449 | 0.351 |

### Limitations
- The research goal is prediction and explanation, so no overall model fit indices (CFI, RMSEA) are provided;
  if theory testing is needed, switch to CB-SEM and ensure an adequate sample size
- SQ is a formative construct and cannot be assessed with conventional AVE/CR;
  an additional content validity review is required
- Cross-sectional data cannot support inferences about causal direction
```

**Key recommendations for the researcher**:
1. State clearly in the dissertation the three reasons for choosing PLS-SEM: small sample, a formative construct in the model, and a prediction-oriented goal
2. Do not report CFI/RMSEA in the dissertation. These are CB-SEM indices, and applying them to PLS results is a methodological error
3. The decision to retain SQ4 needs a paragraph in the dissertation explaining the theoretical rationale, to pre-empt questions from reviewers
4. Bootstrapping results must explicitly state 5,000 resamples, and report the 95% bias-corrected CI
