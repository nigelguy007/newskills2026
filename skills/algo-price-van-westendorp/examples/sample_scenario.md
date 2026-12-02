# Example: SaaS Project Management Tool Monthly Pricing

## Scenario

**Company:** Flowdesk (Taiwanese startup, B2B SaaS)
**Product:** AI-assisted project management tool aimed at small and mid-sized design firms (5-50 people)
**Timing:** Q1 2026, preparing to move from a free Beta to a paid subscription

The PM asks: "We've had 400+ companies trying us during the Beta, and now we need to set a monthly fee. We want a price that won't scare users off, but also isn't so cheap that we look unprofessional. We ran a survey and got 220 valid responses. Please run a Van Westendorp analysis."

Raw survey data (four questions, priced per user per month in NT$):

| Price range | Too cheap (quality in doubt) % | Cheap (good value) % | Getting expensive (still acceptable) % | Too expensive (wouldn't buy) % |
|---------|----------------|------------|----------------|--------------|
| 99      | 38             | 72         | 4              | 1            |
| 149     | 28             | 65         | 8              | 2            |
| 199     | 18             | 54         | 14             | 4            |
| 249     | 11             | 41         | 23             | 8            |
| 299     | 7              | 30         | 35             | 15           |
| 349     | 4              | 20         | 48             | 26           |
| 399     | 2              | 13         | 59             | 38           |
| 449     | 1              | 8          | 68             | 52           |
| 499     | 1              | 5          | 76             | 65           |
| 599     | 0              | 2          | 87             | 82           |

---

## Analysis

### Phase 1: Input validation

- **Sample size:** 220 valid responses ✓ (threshold 100+)
- **Respondents:** Decision-makers or purchasing contacts at small and mid-sized design firms in Taiwan
- **Price range:** NT$99–599 (10 test points)
- **Plottability of the four curves:** All four questions have responses ✓

**Gate passed.**

---

### Phase 2: Core algorithm

#### Cumulative percentages (converted to standard PSM direction)

PSM requires:
- **"Too cheap"**: cumulative descending curve (low percentage at the high-price end) → use the raw data directly
- **"Cheap / good value"**: cumulative descending curve → use the raw data directly
- **"Getting expensive"**: cumulative ascending curve → use the raw data directly
- **"Too expensive"**: cumulative ascending curve → use the raw data directly

After organizing (each column is already a cumulative proportion):

| Price  | Too cheap↓ | Cheap↓ | Getting expensive↑ | Too expensive↑ |
|------|--------|------|--------|------|
| 99   | 38%    | 72%  | 4%     | 1%   |
| 149  | 28%    | 65%  | 8%     | 2%   |
| 199  | 18%    | 54%  | 14%    | 4%   |
| 249  | 11%    | 41%  | 23%    | 8%   |
| 299  | 7%     | 30%  | 35%    | 15%  |
| 349  | 4%     | 20%  | 48%    | 26%  |
| 399  | 2%     | 13%  | 59%    | 38%  |
| 449  | 1%     | 8%   | 68%    | 52%  |
| 499  | 1%     | 5%   | 76%    | 65%  |
| 599  | 0%     | 2%   | 87%    | 82%  |

#### Intersection calculation (linear interpolation)

**OPP (Optimal Price Point) = "Too cheap" × "Too expensive" intersection**

- NT$299: too cheap 7%, too expensive 15%
- NT$249: too cheap 11%, too expensive 8%
- Between 249 and 299, too cheap goes from 11→7 and too expensive goes from 8→15
- Intersection: 249 + (11-8)/（(11-8)+(15-7)) × 50 = 249 + 3/11 × 50 ≈ **NT$263**

**IPP (Indifference Price Point) = "Cheap" × "Getting expensive" intersection**

- NT$299: cheap 30%, getting expensive 35%
- NT$249: cheap 41%, getting expensive 23%
- Between 249 and 299, cheap goes from 41→30 and getting expensive goes from 23→35
- Intersection: 249 + (41-23)/((41-23)+(35-30)) × 50 = 249 + 18/23 × 50 ≈ **NT$288**

> Note: IPP (288) > OPP (263), which matches the expected ordering.

**PMC (Point of Marginal Cheapness) = "Too cheap" × "Getting expensive" intersection**

- NT$199: too cheap 18%, getting expensive 14%
- NT$149: too cheap 28%, getting expensive 8%
- Between 149 and 199, too cheap goes from 28→18 and getting expensive goes from 8→14
- Intersection: 149 + (28-8)/((28-8)+(14-18)) → the denominator needs correcting to use absolute differences
- The two lines narrow from a gap of 20 percentage points at 149 to a gap of 4 percentage points at 199
- Intersection: 149 + 20/(20+4) × 50 = 149 + 41.7 ≈ **NT$191**

**PME (Point of Marginal Expensiveness) = "Cheap" × "Too expensive" intersection**

- NT$449: cheap 8%, too expensive 52%
- NT$399: cheap 13%, too expensive 38%
- The gap keeps widening, so we need to look back for the intersection
- NT$349: cheap 20%, too expensive 26%
- NT$399: cheap 13%, too expensive 38%
- Between 349 and 399, cheap goes from 20→13 and too expensive goes from 26→38
- Intersection: 349 + (20-26)/((20-26)+(38-13)) = 349 + (-6)/(-6+25) × 50 → direction correction
- Equivalently: at 349, cheap > too expensive does not hold (20 > 26 is false), so the crossing happened before this point
- Between 299 and 349: cheap 30%, too expensive 15% (at 299); cheap 20%, too expensive 26% (at 349)
- Intersection: 299 + (30-15)/((30-15)+(26-20)) × 50 = 299 + 15/21 × 50 ≈ **NT$335**

---

### Phase 3: Validation

Ordering check: PMC(191) < OPP(263) < IPP(288) < PME(335) ✓

Acceptable range: NT$191–335, width NT$144 (about ±28% around the midpoint), indicating moderate price sensitivity.

**Gate passed.**

---

## Result

```json
{
  "price_points": {
    "opp": 263,
    "ipp": 288,
    "pmc": 191,
    "pme": 335
  },
  "acceptable_range": {
    "min": 191,
    "max": 335
  },
  "metadata": {
    "respondents": 220,
    "currency": "TWD",
    "product": "Flowdesk AI 專案管理工具（per user/month）",
    "survey_date": "2026-02",
    "segment": "台灣中小型設計公司（5-50人）"
  }
}
```

### Pricing recommendation

| Pricing option | Monthly fee / user | Positioning rationale |
|---------|--------|---------|
| Starter (path of least price resistance) | NT$249 | Near the OPP, highest conversion rate, suited to winning market share |
| Standard (recommended) | NT$299 | Near the IPP, balances conversion rate and ARPU, seen by the market as "reasonable" |
| Advanced (includes AI quota) | NT$349 | At the edge of the PME, needs feature differentiation to support it |

### Known limitations (key points to discuss with the PM)

1. **Hypothetical bias:** Survey figures typically overstate actual willingness to pay by 10-20%. Treat the recommended NT$299 as an upper bound and adjust after observing the real conversion rate.
2. **No competitors in the study:** This analysis includes no competitor comparison (local Taiwan pricing for Notion, Monday.com). A competitor anchoring analysis is recommended as a follow-up.
3. **Newton-Miller-Smith extension:** Adding the question "How likely are you to buy at this price? (1-5)" at the OPP (263) and IPP (288) lets you estimate potential revenue; see `references/nms-extension.md`.
4. **Beta user bias:** All 220 responses came from free Beta users, who may be more accepting than new paying users. After the official launch, re-run the analysis with a sample of prospective new customers.
