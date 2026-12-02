# Example: SaaS Project Management Tool Pricing and Feature Trade-offs

## Scenario

**Company:** Flowdesk (a Taiwanese B2B SaaS startup; target market: project management for small and medium-sized businesses)

**PM's question:**
> We're planning the new plan restructuring for 2026 Q3. Our current plans are Free / Pro ($599/month) / Enterprise. Market research shows users care most about "AI auto-scheduling", "number of integrations (Slack/Jira/…)" and "price", but we don't know the relative importance of these three, and we're not sure how much the AI feature is worth. Can you quantify user WTP (willingness to pay)?

**Data:**
- A CBC (choice-based conjoint) survey has been completed, sample N=318 (IT purchasing decision-makers at small and medium-sized businesses in Taiwan)
- Design: 3 attributes × 3 levels, D-optimal design, 12 choice tasks, each with 3 alternatives + a no-purchase option

**Attributes and levels:**
| Attribute | Level 1 | Level 2 | Level 3 |
|------|---------|---------|---------|
| AI auto-scheduling | None | Basic (suggestions) | Fully automatic |
| Number of integrations | 5 | 15 | Unlimited |
| Monthly fee (/user) | $299 | $599 | $999 |

---

## Analysis

### Phase 1: Input Validation

- **Attribute independence:** AI scheduling and number of integrations do not depend on each other ✓
- **Level realism:** $999 is the actual price of a higher-tier plan on the market (Asana Business), not a hypothetical ✓
- **Sample:** N=318 > the minimum threshold of 200 ✓
- **Design:** D-optimal, 12 tasks × 3 alternatives, with each attribute appearing in balanced frequency across positions ✓

**Gate passed.**

---

### Phase 2: Model Estimation (Hierarchical Bayes)

Individual-level part-worth utilities were estimated using HB-MNL (prior: normal hierarchical prior, 10,000 MCMC iterations, burn-in of 2,000).

**Part-worth utilities (population average):**

| Attribute | Level | Part-worth |
|------|------|-----------|
| AI scheduling | None | −1.42 |
| AI scheduling | Basic (suggestions) | +0.61 |
| AI scheduling | Fully automatic | +1.89 |
| Integrations | 5 | −0.83 |
| Integrations | 15 | +0.44 |
| Integrations | Unlimited | +0.97 |
| Monthly fee | $299 | +2.31 |
| Monthly fee | $599 | +0.18 |
| Monthly fee | $999 | −2.14 |

**Attribute importance calculation:**
- AI scheduling range = 1.89 − (−1.42) = **3.31**
- Integrations range = 0.97 − (−0.83) = **1.80**
- Monthly fee range = 2.31 − (−2.14) = **4.45**
- Sum = 9.56

| Attribute | Importance |
|------|--------|
| Monthly fee | 46.5% |
| AI scheduling | 34.6% |
| Integrations | 18.8% |

**WTP derivation (utility-to-price conversion):**

price coefficient (per $100) = (2.31 − (−2.14)) / (($999 − $299) / $100) = 4.45 / 7 = **0.636 utils / $100**

- WTP for AI scheduling (None → Fully automatic) = 3.31 / 0.636 × $100 = **$520/user/month**
- WTP for AI scheduling (None → Basic) = 2.03 / 0.636 × $100 = **$319/user/month**
- WTP for integrations (5 → Unlimited) = 1.80 / 0.636 × $100 = **$283/user/month**

---

### Phase 3: Validation

**Holdout tasks (2 tasks held out of estimation):**
- Holdout hit rate = **71.4%** (> 60% threshold ✓)
- Sign check: the higher the price, the lower the utility (−2.14 → −0.18 → +2.31, i.e. $999 < $599 < $299) ✓
- AI fully automatic > basic > none ✓

**Gate passed.**

---

### Latent Segments (Latent Class, 2-segment solution)

| Segment | Share | Profile | AI scheduling importance | Price importance |
|------|------|------|--------------|-----------|
| Feature-oriented (Segment A) | 58% | IT staff in software/tech | 41% | 35% |
| Price-sensitive (Segment B) | 42% | Purchasing staff in traditional industries | 22% | 58% |

> **Key finding:** Segment A's WTP for fully automatic AI is ≈ $680, while Segment B's is only ≈ $310.

---

## Result

```json
{
  "attribute_importance": [
    {"attribute": "price", "importance_pct": 46.5},
    {"attribute": "ai_scheduling", "importance_pct": 34.6},
    {"attribute": "integrations", "importance_pct": 18.8}
  ],
  "part_worths": {
    "ai_scheduling": {"none": -1.42, "basic": 0.61, "full_auto": 1.89},
    "integrations": {"5": -0.83, "15": 0.44, "unlimited": 0.97},
    "price": {"$299": 2.31, "$599": 0.18, "$999": -2.14}
  },
  "wtp": {
    "ai_scheduling_none_to_full_auto": 520,
    "ai_scheduling_none_to_basic": 319,
    "integrations_5_to_unlimited": 283
  },
  "metadata": {
    "respondents": 318,
    "model": "hierarchical_bayes",
    "holdout_hit_rate": 0.714,
    "segments": 2
  }
}
```

**Three recommendations for the PM:**

1. **Fully automatic AI scheduling is the biggest differentiator.** A WTP of $520 far exceeds the estimated development cost of the feature. Make it the core selling point of a new Pro+ plan; pricing it at $799/month still falls within the acceptable range for Segment A (58% of the market).

2. **Integrations show diminishing marginal returns:** going from 5 to 15 integrations is worth a WTP of ≈ $126, but the increment from 15 to unlimited is only ≈ $83. Keeping "15 integrations in the Pro plan" is enough; leave unlimited integrations for Enterprise and don't fill the Pro tier with them.

3. **Do not extrapolate below $299 or above $999:** this study's design covers $299–$999, and WTP estimates outside this range are unreliable. If you want to consider free-plan conversion rates, design a separate Free vs. Paid CBC study.
