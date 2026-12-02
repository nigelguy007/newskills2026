以下是 `stat-causal-inference/examples/sample_scenario.md` 的內容 (Here are the contents of `stat-causal-inference/examples/sample_scenario.md`):

```markdown
# Example: Causal Effect of a Free-Shipping Threshold Change on Order Value at an E-commerce Platform

## Scenario

**Company**: ShopStream (a mid-sized Taiwanese e-commerce platform with about 800,000 monthly active users)

**Situation**: On October 1, 2025, ShopStream lowered its free-shipping threshold from NT$499 to NT$299, but only for users in the "northern region" (Taipei, New Taipei, Keelung, Taoyuan). The central and southern regions stayed at NT$499. Marketing analyst Amber presents a report and says:

> "In week 4 after the policy launched, average order value among northern users rose from NT$612 to NT$748, an increase of NT$136 (+22%). Is that because of our policy?"

Data:
- Northern users (treated): 4 weeks in September 2025 (pre) and 4 weeks in October (post), about 42,000 orders
- Central and southern users (control): same time windows, about 61,000 orders
- Average order value for central and southern users over the same period: pre NT$598 → post NT$631 (+NT$33)

---

## Analysis

### Step 1: Define the causal question

- **Treatment**: Free-shipping threshold lowered from NT$499 → NT$299
- **Outcome**: Average order value (AOV)
- **Counterfactual**: "If the threshold had not been lowered for northern users, what would their AOV have been in October?"

Northern AOV rose by NT$136, but this cannot be attributed directly to the policy. Possible causes include:
- The October National Day (Double Tenth) long weekend lifting overall spending
- Northern users' shopping seasonality being naturally higher than the south's
- Other marketing campaigns running at the same time

### Step 2: Identify threats

| Threat | Description |
|--------|-------------|
| Seasonality | The National Day long weekend affects the whole island similarly, but spending in the north may be more elastic |
| Composition | Northern and southern users differ in product preferences and income levels |
| Other marketing interference | Was there a north-only marketing campaign during the period? (Amber confirmed: none) |
| Regression to the mean | Was the north unusually low before the policy? (Checked August data and confirmed it was normal) |

### Step 3: Choose a method — Difference-in-Differences (DID)

**Rationale**:
- The policy was rolled out to a specific geographic group, creating natural treated / control groups
- There is a time series covering before (pre) and after (post) the policy
- DID is a good fit

**Key assumption**: Parallel Trends  
Had the policy not been introduced, AOV in the north and in the central/south would have changed at similar rates.

**Parallel trends pre-test (pre-treatment check)**:

| Week | Northern AOV | Central/Southern AOV | Gap (North − Central/South) |
|------|--------------|----------------------|-----------------------------|
| Aug week 1 | NT$598 | NT$581 | +NT$17 |
| Aug week 2 | NT$603 | NT$585 | +NT$18 |
| Aug week 3 | NT$601 | NT$583 | +NT$18 |
| Aug week 4 | NT$608 | NT$590 | +NT$18 |
| Sep week 1 (pre) | NT$611 | NT$594 | +NT$17 |
| Sep week 4 (pre) | NT$614 | NT$601 | +NT$13 |

→ Over the 6 pre-policy weeks the gap stayed stable at NT$13–18 and the trends are roughly parallel, so the parallel trends assumption **initially holds**.

### Step 4: DID estimate

$$\text{DID} = (Y_{\text{North,post}} - Y_{\text{North,pre}}) - (Y_{\text{Central/South,post}} - Y_{\text{Central/South,pre}})$$

Plugging in the numbers:

$$\text{DID} = (748 - 612) - (631 - 598) = 136 - 33 = \mathbf{NT\$103}$$

**Interpretation**: After removing the common time trend, the policy raised northern users' average order value by about **NT$103** (+16.8%).

### Step 5: Statistical significance (regression form)

Run the following regression on order-level data (each order is one observation):

```
AOV_i = β0 + β1·Post_t + β2·Treated_g + β3·(Post_t × Treated_g) + ε_i
```

| Coefficient | Estimate | Std. error | 95% CI |
|-------------|----------|------------|--------|
| β0 (intercept) | 598 | — | — |
| β1 (Post) | 33 | 4.1 | [25, 41] |
| β2 (Treated) | 14 | 5.3 | [4, 24] |
| **β3 (DID causal effect)** | **103** | **6.8** | **[90, 117]** |

p-value < 0.001; the effect is significant.

### Step 6: Robustness checks

1. **Placebo test**: Set a fake "policy date" of August 1, 2025 (no policy in effect) and rerun the DID → DID estimate = NT$2, p = 0.71. ✅ No spurious effect.
2. **Excluding the National Day long-weekend week** (October week 2): DID = NT$97, and the difference from the main estimate falls within the CI. ✅ Robust.
3. **Different control group**: Rerun using only the central region (excluding the south) → DID = NT$99. ✅ Robust.

---

## Result

```markdown
# Causal Analysis: Free-Shipping Threshold Cut (NT$499→NT$299) → Order Value (AOV)

## Causal Question
- Treatment: Free-shipping threshold in the northern region lowered from NT$499 to NT$299 (2025-10-01)
- Outcome: Average order value (AOV)
- Counterfactual: Had the threshold not been lowered, northern AOV in October is estimated to have stayed around NT$645 (= NT$612 + the central/southern increase over the same period of NT$33)

## Identification Strategy
- Method: Difference-in-Differences (DID)
- Rationale: The policy was rolled out to the northern geographic group, with the central/south as a natural control group; there is a clear pre/post time cutoff
- Key assumption: Parallel Trends — absent the policy, AOV in the north and the central/south would have moved at similar rates
- Assumption test: The gap in the 6 pre-treatment weeks was stable (NT$13–18), supporting parallel trends both visually and statistically; the placebo test gave DID ≈ 0, passed

## Results
- Estimated causal effect: **+NT$103** (95% CI: [90, 117])
- Robustness checks:
  - Excluding the long-weekend week: NT$97 ✅
  - Alternative control group (central only): NT$99 ✅
  - Placebo date test: NT$2, not significant ✅

## Limitations
1. Parallel trends in the post period is an assumption and cannot be verified directly
2. If the compositional differences between northern and central/southern users (income, category preferences) shifted abruptly in October, DID would overestimate the effect
3. Potential SUTVA violation: if southern users knew about the northern promotion and delayed purchases, the control group could be contaminated (no sign of this so far, but it needs monitoring)
4. The effect may include a "stockpiling effect": users buy more in one order, but purchase frequency may drop, so total 30-day spend needs to be tracked
```

**Recommended actions**:
- The policy estimate can be extended nationwide, with an expected +NT$103 AOV contribution per order
- Before rolling out, confirm gross margin: if the free-shipping cost > NT$103 × gross margin, the benefit of expanding is limited
- Track user-level total spend over 30 days (LTV impact) rather than looking only at single-order AOV
```

Please review, and then I will write this content to `stat-causal-inference/examples/sample_scenario.md`.
