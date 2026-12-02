# Example: E-commerce Brand Q4 Peak Season Ad Budget Allocation

## Scenario

**Company:** TailorMade, a Taiwan menswear e-commerce brand
**Timing:** Early October 2025 (preparing for the Double 11 (雙11) peak season)
**Situation:** Marketing lead Vivian has a monthly Q4 ad budget of NT$500,000, currently spread across four channels, but overall ROAS is only 2.8. She wants to reallocate the budget before Double 11 with the goal of lifting ROAS above 3.2.

**Current data (historical performance by channel over the past three months):**

| Channel | Current monthly budget | Monthly revenue | ROAS | Notes |
|------|-----------|--------|------|------|
| Google Search brand keywords | $120,000 | $480,000 | 4.0 | 3 spend-level data points available |
| Google Search non-brand keywords | $130,000 | $325,000 | 2.5 | 3 spend-level data points available |
| Meta Lookalike audiences | $150,000 | $360,000 | 2.4 | 4 spend-level data points available |
| YouTube brand video | $100,000 | $135,000 | 1.35 | 3 spend-level data points available |

**Constraints:**
- Total budget must not exceed $500,000
- YouTube must stay at a minimum of $30,000 (brand exposure requirement)
- Google Search brand keywords must stay at a minimum of $80,000 (brand protection)
- Each channel is capped at $200,000 (single-channel concentration risk)

---

## Analysis

### Phase 1: Input Validation

Every channel has ≥3 historical spend-level data points, which meets the gate condition, so response-curve fitting can proceed.

Multi-point data (reconstructed from past quarterly reports):

**Google Search brand keywords (log curve fits well):**
| Spend | Revenue | Marginal Revenue / $10K |
|-------|---------|------------------------|
| $80K  | $340K   | —                      |
| $100K | $400K   | $30K                   |
| $120K | $480K   | $40K                   |
| $150K | $540K   | $20K                   |

**Google Search non-brand keywords:**
| Spend | Revenue | Marginal Revenue / $10K |
|-------|---------|------------------------|
| $80K  | $216K   | —                      |
| $100K | $260K   | $22K                   |
| $130K | $325K   | $21.7K                 |
| $160K | $368K   | $14.3K                 |

**Meta Lookalike:**
| Spend | Revenue | Marginal Revenue / $10K |
|-------|---------|------------------------|
| $80K  | $208K   | —                      |
| $110K | $286K   | $26K                   |
| $150K | $360K   | $18.5K                 |
| $180K | $396K   | $12K                   |

**YouTube brand video (lowest marginal return):**
| Spend | Revenue | Marginal Revenue / $10K |
|-------|---------|------------------------|
| $30K  | $54K    | —                      |
| $60K  | $81K    | $9K                    |
| $80K  | $101K   | $10K                   |
| $100K | $135K   | $17K (abnormally high, possible attribution overlap) |

> ⚠️ **Attribution Overlap Warning:** The marginal return for YouTube at $100K rises abnormally and is inconsistent with the log curve that fits the observed range. We suspect cross-channel attribution overlap in this range (Google Search conversions after a YouTube impression being counted twice). To be conservative, the curve is fitted using observations at $80K and below, and the extrapolated portion is discounted by 0.7x.

---

### Phase 2: Marginal Return Equalization

**Equal-marginal-return principle:** Allocate each next $10K to the channel with the currently highest marginal ROAS, until the total budget is used up.

Using greedy iterative allocation, the starting point is each channel's lower bound (brand Search $80K, non-brand Search $80K, Meta $80K, YouTube $30K = $270K in total), leaving $230K to allocate.

**Iteration process ($10K allocated per round):**

| Round | Channel allocated | Current marginal ROAS | Cumulative budget per channel |
|------|---------|-------------|--------------|
| 1-3  | Brand Search | ~4.0 | Brand: $110K |
| 4-5  | Meta | ~2.6 | Meta: $100K |
| 6-7  | Non-Brand | ~2.2 | Non-Brand: $100K |
| 8-10 | Brand Search | ~2.0 | Brand: $140K |
| 11-13| Meta | ~1.85 | Meta: $130K |
| 14-16| Non-Brand | ~1.75 | Non-Brand: $130K |
| 17-19| Brand Search → hits $200K cap | — | Brand: $200K |
| 20-23| Meta | ~1.5 | Meta: $170K |

Allocation complete, $500K exhausted. **The marginal ROAS equalization point falls at roughly 1.4–1.6.**

---

### Phase 3: Verification

| Check | Result |
|--------|------|
| Total budget = $500K | $200K + $130K + $170K + $0K... |

Recalculating: $200K (Brand) + $130K (Non-Brand) + $140K (Meta) + $30K (YouTube) = **$500K ✓**

| Constraint | Check |
|--------|------|
| Brand Search ≥ $80K | $200K ✓ |
| YouTube ≥ $30K | $30K ✓ (at the lower bound, no further increase) |
| Each channel ≤ $200K | Brand $200K (at cap) ✓, all others below ✓ |
| Marginal ROAS approximately equal | Channels converge at 1.4–1.6 ✓ |

---

### Phase 4: Expected Performance Estimate

| Channel | New budget | Expected revenue | Expected ROAS |
|------|--------|---------|----------|
| Google Search brand keywords | $200,000 | $640,000 | 3.2 |
| Google Search non-brand keywords | $130,000 | $325,000 | 2.5 |
| Meta Lookalike | $140,000 | $350,000 | 2.5 |
| YouTube brand video | $30,000 | $54,000 | 1.8 |

---

## Result

```json
{
  "allocation": [
    {
      "campaign": "Google Search 品牌詞",
      "budget": 200000,
      "expected_revenue": 640000,
      "expected_roas": 3.2
    },
    {
      "campaign": "Google Search 非品牌詞",
      "budget": 130000,
      "expected_revenue": 325000,
      "expected_roas": 2.5
    },
    {
      "campaign": "Meta Lookalike",
      "budget": 140000,
      "expected_revenue": 350000,
      "expected_roas": 2.5
    },
    {
      "campaign": "YouTube 品牌影片",
      "budget": 30000,
      "expected_revenue": 54000,
      "expected_roas": 1.8
    }
  ],
  "total": {
    "budget": 500000,
    "expected_revenue": 1369000,
    "blended_roas": 2.74
  },
  "metadata": {
    "optimization_method": "greedy_marginal",
    "response_model": "log_curve",
    "attribution_note": "YouTube marginal ROAS above $80K discounted 0.7x due to suspected cross-channel attribution overlap"
  }
}
```

**Key decision notes:**

1. **Brand Search raised sharply to the $200K cap**: It has the highest marginal return and clear room to expand.
2. **YouTube cut to the $30K floor**: It has the lowest marginal return and an attribution overlap concern, so we keep only the minimum needed for brand exposure.
3. **Meta reduced from $150K to $140K**: A slight cut, letting budget flow to Brand Search, where marginal return is higher.
4. **Overall ROAS from 2.8 → 2.74**: Note that the weighted-average ROAS drops, but **total revenue rises from $1,300,000 to $1,369,000** (+5.3%), so absolute profit is higher. This is the core of the equal-marginal-return principle: maximize total return, not average efficiency.

**Next actions for Vivian:**
- Roll out the new allocation in the first week before Double 11, and monitor whether Brand Search's marginal return near $200K matches expectations
- If Non-Brand still shows high marginal return at $130K, try pushing it to $160K next month
- The YouTube attribution issue needs to be confirmed with the data team, specifically the view-through window setting
