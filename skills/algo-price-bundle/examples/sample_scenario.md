# Example: Product Bundle Pricing for a SaaS Data Analytics Platform

## Scenario

**Company:** Lumenix Analytics (Taiwanese B2B SaaS, founded 2021)
**Products:** Two standalone modules
- **Data Studio**: visual dashboard tool, TWD $2,400 per month
- **Insight Engine**: AI anomaly detection and predictive analytics, TWD $1,800 per month

**User question:**
> "We sell the two modules separately, but sales says customers often buy only one of them. Marketing wants to push a bundle, but the PM is worried it will lower revenue. Should we offer a bundle at all? And how should we price it?"

**Known data (customer survey, N=200 business customers):**

| Segment | Headcount | Data Studio WTP | Insight Engine WTP |
|---------|-----------|----------------|-------------------|
| Marketing analysts | 80 | TWD $2,600 | TWD $800 |
| Engineering/Ops teams | 70 | TWD $900 | TWD $2,200 |
| Management/Strategy | 50 | TWD $1,800 | TWD $1,600 |

---

## Analysis

### Phase 1: Input Validation — Estimating Valuation Correlation

Compute the direction of the cross-product valuation correlation:

- Marketing analysts: Data Studio high ($2,600), Insight Engine low ($800)
- Engineering/Ops: Data Studio low ($900), Insight Engine high ($2,200)
- Management: both moderate ($1,800 / $1,600)

**Correlation direction: negative** (marketing analysts and engineers have opposite preferences, with management in between).

**Gate passed:** Valuations are negatively correlated, so the condition for effective bundling holds.

---

### Phase 2: Core Algorithm

#### 2a. Optimal Individual Pricing

**Data Studio pricing analysis:**

| Price | Segments that buy | Revenue |
|-------|-------------------|---------|
| $2,600 | Marketing (80) | $208,000 |
| $1,800 | Marketing (80) + Management (50) | $234,000 ✓ |
| $900 | Everyone (200) | $180,000 |

Optimal individual price: **TWD $1,800 → revenue $234,000**

**Insight Engine pricing analysis:**

| Price | Segments that buy | Revenue |
|-------|-------------------|---------|
| $2,200 | Engineering (70) | $154,000 |
| $1,600 | Engineering (70) + Management (50) | $192,000 ✓ |
| $800 | Everyone (200) | $160,000 |

Optimal individual price: **TWD $1,600 → revenue $192,000**

**Total revenue under individual pricing: $234,000 + $192,000 = $426,000/month**

---

#### 2b. Pure Bundle Pricing

Compute each segment's joint WTP (Data Studio + Insight Engine):

| Segment | Joint WTP |
|---------|-----------|
| Marketing analysts | $2,600 + $800 = $3,400 |
| Engineering/Ops | $900 + $2,200 = $3,100 |
| Management | $1,800 + $1,600 = $3,400 |

| Bundle price | Segments that buy | Revenue |
|--------------|-------------------|---------|
| $3,400 | Marketing (80) + Management (50) = 130 people | $442,000 |
| $3,100 | Everyone (200) | $620,000 ✓ |

Optimal pure bundle price: **TWD $3,100 → revenue $620,000/month**

---

#### 2c. Mixed Bundle Pricing

Setup: individual sales and a bundle option exist side by side.

Goal: let high-WTP marketing analysts and engineers still buy their high-value module at the standalone price, while using the bundle to attract management and cross-functional buyers.

**Mixed pricing plan:**
- Data Studio standalone: $1,800
- Insight Engine standalone: $1,600
- Bundle: $2,900 (a 15% discount off the standalone sum of $3,400)

**Purchase behavior simulation (rational consumers, choosing the highest remaining consumer surplus):**

| Segment | Buy DS alone (surplus) | Buy IE alone (surplus) | Buy bundle (surplus) | Choice |
|---------|------------------------|------------------------|----------------------|--------|
| Marketing analysts | $2,600-$1,800=$800 | $800-$1,600<0 | $3,400-$2,900=$500 | **Buy DS alone** |
| Engineering/Ops | $900-$1,800<0 | $2,200-$1,600=$600 | $3,100-$2,900=$200 | **Buy IE alone** |
| Management | $1,800-$1,800=$0 | $1,600-$1,600=$0 | $3,400-$2,900=$500 | **Buy bundle** |

**Mixed bundle revenue:**
- Marketing analysts: 80 × $1,800 = $144,000
- Engineering/Ops: 70 × $1,600 = $112,000
- Management: 50 × $2,900 = $145,000
- **Total: $401,000/month**

> Under this plan the mixed bundle does worse than the pure bundle. Adjusting the bundle to $3,000:

| Segment | Surplus (bundle at $3,000) | Choice |
|---------|----------------------------|--------|
| Marketing analysts | $3,400-$3,000=$400, DS alone=$800 | **Buy DS alone** |
| Engineering | $3,100-$3,000=$100, IE alone=$600 | **Buy IE alone** |
| Management | $3,400-$3,000=$400 vs DS=$0, IE=$0 | **Buy bundle** |

Revenue is unchanged. The root cause: for marketing analysts and engineers, the surplus from their single product is much larger than the bundle surplus, so the mixed bundle holds no appeal for them.

**Final conclusion: the pure bundle at $3,100 is the best option.**

---

### Phase 3: Validation

| Strategy | Monthly revenue |
|----------|-----------------|
| Individual pricing (optimal) | $426,000 |
| Pure bundle at $3,100 | $620,000 |
| Mixed bundle (best attempt) | $401,000 |

✅ **Validation passed**: the pure bundle beats individual pricing by 45.5%. The mixed bundle did not outperform in this scenario, as expected: when high-valuation segments' standalone surplus is significantly higher than their bundle surplus, a mixed bundle has weak appeal.

---

## Result

```json
{
  "recommendation": "pure_bundling",
  "prices": {
    "data_studio_individual": null,
    "insight_engine_individual": null,
    "bundle_ab": 3100
  },
  "profit_comparison": {
    "individual": 426000,
    "pure_bundle": 620000,
    "mixed_bundle": 401000
  },
  "metadata": {
    "segments": 3,
    "valuation_correlation": "negative",
    "bundle_uplift_pct": 45.5
  }
}
```

**Recommended actions:**
1. **Launch the pure bundle at TWD 3,100/month** and stop selling the individual modules (or price standalone subscriptions above the bundle so they lose their appeal).
2. **Messaging focus**: "You used to evaluate two separate tools; now one plan covers everything." Emphasize the value of integration, not the size of the discount.
3. **Watch for potential cannibalization**: some marketing analysts who were willing to pay $1,800 for Data Studio alone will now have to pay $3,100. Confirm that new-customer acquisition can make up for the price-sensitive customers you may lose.
4. **Legal check**: Article 20 of Taiwan's Fair Trade Act (公平交易法) governs tying arrangements. This case involves a voluntary bundle purchase (not forced), so compliance risk is low, but we recommend having legal confirm.
