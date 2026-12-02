# Example: Causal Effect of a Delivery Platform's Subsidy Policy on Order Volume

## Scenario

**FoodRocket** is a food delivery platform in Taiwan. In Q2 2024 it launched a "free delivery on first order" subsidy campaign in Taipei (subsidy cap NT$60), starting on 2024-04-01. The campaign was limited to Taipei; Kaohsiung, Taichung, and Tainan did not participate.

The data science team was asked: **Did this subsidy actually drive order growth in Taipei, or is it just a seasonal effect?**

Available data:
- 4 cities, January to June 2024, weekly aggregated order volume
- Weekly panel, 24 weeks × 4 cities = 96 observations
- Control variables: average temperature, share of weekends/holidays, active users (log)

---

## Analysis

### Step 1 — Define the Treatment and Control Groups

| Element | Setting |
|------|------|
| Treatment group (Treat = 1) | Taipei |
| Control group (Treat = 0) | Kaohsiung, Taichung, Tainan (the three cities pooled) |
| Policy launch date | 2024-04-01 (W14) |
| Pre-period (Pre) | W1–W13 (2024-01-01 to 2024-03-31) |
| Post-period (Post) | W14–W24 (2024-04-01 to 2024-06-16) |

Comparability check: before the subsidy, the four cities had similar average order growth rates, user age distributions, and restaurant category mixes, and there were no competing campaigns running at the same time.

---

### Step 2 — Parallel Trends Test

Run an event-study specification with W1 as the base period and estimate the coefficients for each pre-period week:

```
Log(Orders_it) = α_i + γ_t + Σ δ_k × (Treat_i × Week_k) + ε_it
k ∈ {W2,...,W24}, W1 为基准
```

**Pre-period leads (W2–W13) estimates:**

| Pre-period week | δ coefficient | S.E. | p-value |
|----------|--------|------|---------|
| W2 (t-12) | +0.012 | 0.019 | 0.53 |
| W4 (t-10) | -0.008 | 0.021 | 0.71 |
| W6 (t-8)  | +0.015 | 0.018 | 0.41 |
| W8 (t-6)  | -0.003 | 0.020 | 0.88 |
| W10 (t-4) | +0.011 | 0.017 | 0.52 |
| W12 (t-2) | +0.006 | 0.016 | 0.71 |
| W13 (t-1) | -0.009 | 0.018 | 0.62 |

None of the pre-period coefficients is significant (F-test p = 0.84), and the plot shows that Taipei and the other three cities follow highly parallel trends. **The parallel trends assumption holds.**

---

### Step 3 — Estimate the DID Model

Baseline regression equation:

```
Log(Orders_it) = β₀ + β₁×Treat_i + β₂×Post_t + β₃×(Treat_i × Post_t) + Controls_it + α_i + γ_t + ε_it
```

Standard errors are clustered at the city level (4 clusters; note the small number of clusters, see Gotchas).

**Estimation results:**

| Specification | β₃ (Treat×Post) | S.E. | p-value | N |
|------|-----------------|------|---------|---|
| Baseline (two-way fixed effects) | +0.187 | 0.041 | 0.003 | 96 |
| Adding temperature, holidays, Log(users) | +0.163 | 0.037 | 0.004 | 96 |
| Excluding Tainan (sensitivity) | +0.171 | 0.043 | 0.011 | 72 |

**Interpretation:** After the subsidy launched, Taipei's order volume grew by about **16–19%** more than the control cities (ATT). The effect shrinks slightly once control variables are added, but remains significant.

---

### Step 4 — Robustness Checks

**Placebo test (fake treatment date):** Set the treatment date to 2024-02-05 (W6) and rerun DID on the pre-period data: β₃ = +0.021, p = 0.61, **passed**.

**Fake treatment group test:** Treat Kaohsiung as the fake treatment group (with Taichung and Tainan as controls): β₃ = +0.008, p = 0.79, **passed**.

**Wild bootstrap (to compensate for too few clusters):** 4 clusters is far below the safe threshold of 50, so a wild cluster bootstrap (1,000 replications) is used instead. Bootstrap p-value = 0.018; the conclusion is unchanged.

---

## Result

```markdown
## DID Analysis: FoodRocket 台北免運費補貼（2024-Q2）

### Research Design
| Element | Description |
|---------|-------------|
| Treatment group | 台北市（1 城市） |
| Control group | 高雄、台中、台南（3 城市） |
| Treatment date | 2024-04-01（W14） |
| Pre-treatment periods | 2024-01-01 至 2024-03-31（W1–W13） |

### Parallel Trends Test
| Pre-period lead | Coefficient | S.E. | p-value |
|-----------------|-------------|------|---------|
| t-12 | +0.012 | 0.019 | 0.53 |
| t-6  | -0.003 | 0.020 | 0.88 |
| t-2  | +0.006 | 0.016 | 0.71 |
| t-1  | -0.009 | 0.018 | 0.62 |

F-test (all pre-period leads = 0): p = 0.84 ✓

### DID Estimate
| Specification | β (Treat×Post) | S.E. | p-value | N |
|---------------|----------------|------|---------|---|
| Baseline | +0.187 | 0.041 | 0.003 | 96 |
| With controls | +0.163 | 0.037 | 0.004 | 96 |
| Wild bootstrap | +0.163 | — | 0.018 | 96 |

### Robustness
- Placebo test (fake date W6): β = +0.021, p = 0.61 ✓ Passed
- Fake treatment group (高雄 vs 台中/台南): β = +0.008, p = 0.79 ✓ Passed
- Alternative control (排除台南): β = +0.171, p = 0.011 ✓ Conclusion consistent

### Limitations
- Only 4 clusters; a wild bootstrap was used. Splitting the data into finer administrative districts would improve this
- This estimate is the ATT (the average treatment effect on the treated group, Taipei) and cannot be extrapolated to other cities
- We could not rule out that Taipei competitors launched no counter-campaigns during the same period (no competitor data)
- The user composition may have shifted during the subsidy period (low-frequency users being attracted), so there is a slight risk of composition bias
```

**Conclusion:** The Taipei free-delivery subsidy increased order volume by about **16% (ATT)**, and the effect holds across multiple robustness checks. If the subsidy cost is lower than the gross margin from the incremental weekly orders, the policy is worth expanding. Before rolling it out, however, you should assess whether the parallel trends assumption also holds for Kaohsiung and Taichung (a separate DID design needs to be built for each city, rather than assuming the effect carries over directly).
