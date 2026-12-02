以下是 `grad-panel-data/examples/sample_scenario.md` 的完整內容，請直接建立此檔案：

Below is the complete content of `grad-panel-data/examples/sample_scenario.md`. Please create this file directly:

---

```markdown
# Example: Panel Effects of Digital Ad Spend on Retail Store Sales

## Scenario

**User question**: A Taiwanese chain retailer (hypothetically "Island-wide Supermarket (全島超市)") holds quarterly data on its 84 stores from 2019 to 2023. The data include store sales, quarterly digital advertising budget, store manager tenure, the unemployment rate of the county/city where each store is located, and the year each store opened.

Researcher Mei-Ling wants to know: "For every additional dollar spent on digital advertising, how much incremental sales does it bring?" She is concerned that unobservable factors such as each store's "location quality" and "customer loyalty" will confound the estimate. The Chief Marketing Officer also suspects that strong sales in past quarters affect the current quarter's ad budget (reverse causality).

**Data specification**:
- N = 84 stores, T = 20 quarters (2019Q1–2023Q4)
- Balanced panel (no missing periods)
- Dependent variable: `ln_sales` (log of store quarterly sales)
- Main explanatory variable: `ln_adspend` (log of quarterly digital ad spend)
- Control variables: `manager_tenure` (manager tenure, in quarters), `city_unemp` (county/city unemployment rate), `store_age` (years since store opening)

---

## Analysis

### Step 1 — Explore the Panel Structure

**Basic panel statistics**:

| Dimension | Value |
|------|----|
| Number of stores (N) | 84 |
| Number of time periods (T) | 20 quarters |
| Total observations | 1,680 |
| Balanced? | Yes |

**Within vs. between variation decomposition** (`ln_adspend`):

| Source of variation | Standard deviation |
|----------|--------|
| Overall | 0.612 |
| Between | 0.481 |
| Within | 0.374 |

Within variation accounts for about 61% of overall variation, so FE estimation has sufficient identifying power.

> **Note**: `store_age` increases by exactly 0.25 each quarter, making it nearly a linear function of time. Once time fixed effects are included, this variable is absorbed by collinearity, so it is excluded from the main model.

Store-level trend charts show significant differences in sales **intercepts** across stores (location effects), while the **slopes** of advertising elasticity are relatively consistent, which matches the intuition behind a fixed-effects specification.

---

### Step 2 — Estimate the FE and RE Models

**Model specification** (both use store-level cluster-robust SE):

$$\ln\_sales_{it} = \beta_1 \ln\_adspend_{it} + \beta_2 \text{manager\_tenure}_{it} + \beta_3 \text{city\_unemp}_{it} + \alpha_i + \lambda_t + \varepsilon_{it}$$

- $\alpha_i$: store fixed effect (FE) or random effect (RE)
- $\lambda_t$: quarter fixed effects (included in both models to control for common demand shocks such as COVID-19)

**Estimation results** (cluster-robust standard errors in parentheses):

| Variable | FE (β) | RE (β) |
|------|--------|--------|
| `ln_adspend` | **0.183** (0.041)*** | **0.224** (0.037)*** |
| `manager_tenure` | 0.008 (0.004)* | 0.011 (0.004)** |
| `city_unemp` | −0.092 (0.031)** | −0.079 (0.028)** |
| Time fixed effects | ✓ | ✓ |
| R² (within) | 0.347 | 0.312 |
| Observations | 1,680 | 1,680 |

FE estimates the advertising elasticity at 0.183 (a 10% increase in spend → about a 1.8% increase in sales). RE is somewhat higher (0.224), implying that if RE is inconsistent, the direction of the bias is overestimation.

> **IRON LAW check**: FE controls for time-invariant factors such as "location quality" and "customer loyalty", but **time-varying confounders** (such as competitors' seasonal promotions) are still not fully ruled out.

---

### Step 3 — Hausman Test

**H₀**: Individual effects are uncorrelated with the explanatory variables (RE is consistent)  
**H₁**: Individual effects are correlated with the explanatory variables (only FE is consistent)

| Statistic | Value |
|--------|------|
| Hausman χ²(3) | 14.72 |
| p-value | 0.002 |
| Decision | **Reject H₀ → use FE** |

The result is driven mainly by the difference in the `ln_adspend` coefficient (Δ = 0.041). This is intuitively plausible: the company tends to allocate more marketing resources to stores in better locations, so RE overestimates the advertising effect by about 22%.

**Conclusion**: The FE coefficient of 0.183 is the primary reported value.

---

### Step 4 — Dynamic GMM (Addressing Reverse Causality)

The CMO worries that "good sales this period → higher ad budget next period" creates reverse causality. After adding `ln_sales_{t-1}` to the FE model, Nickell bias is present (T = 20 is tolerable but not negligible), so we use **Arellano-Bond System GMM**.

**Instrumental variable strategy**:
- The t−2 and t−3 lags of `ln_adspend` serve as instruments for the differenced equation
- The first difference of `ln_adspend` serves as an additional instrument for the level equation (System GMM condition)
- Total number of instruments: 22 (using a collapsed matrix to avoid instrument proliferation)

**GMM estimation results** (cluster-robust SE):

| Variable | System GMM (β) |
|------|----------------|
| `ln_sales_{t-1}` | 0.341 (0.087)*** |
| `ln_adspend` | **0.147** (0.053)** |
| `manager_tenure` | 0.006 (0.005) |
| `city_unemp` | −0.081 (0.034)* |

**Diagnostic tests**:

| Test | Statistic | p-value | Result |
|------|--------|-------|------|
| AR(1) | −4.21 | < 0.001 | Significant, as expected ✓ |
| AR(2) | 1.18 | 0.238 | Pass (no second-order autocorrelation) ✓ |
| Hansen J (df = 14) | 18.63 | 0.181 | Instrument validity passes ✓ |

After controlling for sales dynamics, the advertising elasticity falls to 0.147. Reverse causality does exist, but its magnitude is limited; the FE model overestimates by only about 25%.

---

## Result

## Panel Data Analysis: Island-wide Supermarket (全島超市) Digital Advertising Effect Study (2019–2023)

### Panel Structure

| Dimension | Value |
|------|----|
| Number of stores (N) | 84 |
| Number of time periods (T) | 20 quarters (2019Q1–2023Q4) |
| Balanced? | Yes |

### Estimation Results

| Variable | FE (β) | RE (β) | GMM (β) |
|------|--------|--------|---------|
| `ln_adspend` | 0.183 (0.041)*** | 0.224 (0.037)*** | 0.147 (0.053)** |
| `manager_tenure` | 0.008 (0.004)* | 0.011 (0.004)** | 0.006 (0.005) |
| `city_unemp` | −0.092 (0.031)** | −0.079 (0.028)** | −0.081 (0.034)* |
| `ln_sales_{t-1}` | — | — | 0.341 (0.087)*** |

*p<0.05, **p<0.01, ***p<0.001; cluster-robust SE at the store level

### Model Selection

| Test | Statistic | p-value | Decision |
|------|--------|-------|------|
| Hausman χ²(3) | 14.72 | 0.002 | Use FE |
| AR(2) | 1.18 | 0.238 | Pass |
| Hansen J (df = 14) | 18.63 | 0.181 | Instruments valid |

### Key Findings

- The sales elasticity of digital advertising is **0.147–0.183** (from static FE to dynamic GMM); a 10% increase in ad spend corresponds to a 1.5–1.8% increase in sales
- The Hausman test confirms that stores in better locations also receive more advertising resources; RE overestimates the advertising effect by about 22%, and FE is the consistent estimator
- After adding sales dynamics, the advertising elasticity declines slightly; the magnitude of reverse causality is limited (about 0.036), and the FE results remain useful for practical reference
- Each 1-percentage-point rise in the county/city unemployment rate reduces quarterly store sales by about 8–9%, a significant macro-environment effect

### Limitations

- The strict exogeneity assumption may be violated by competitors' advertising behavior (time-varying confounding); we recommend adding a county/city-level competitive intensity indicator in follow-up work
- The GMM uses t−2 and t−3 lags as instruments, which implies that advertising decisions only take effect after a lag of two quarters; confirm with the business unit whether the budget planning cycle supports this assumption
- `store_age` is highly collinear with the time fixed effects, so the "store aging effect" cannot be identified on its own
- The sample is limited to a single retailer, so external validity across retail formats is limited
```
