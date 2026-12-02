# Example: Taiwan Health Supplement Brand — Lowering Meta Ads CPA and Improving Overall ROAS

## Scenario

**Vitazen Taiwan** (a mid-sized health supplement e-commerce business with monthly revenue of about NT$1,800,000) has a marketing manager, Christine, who came to Asgard with the following problem:

> "We spend about NT$120,000 each on Meta and Google every month, NT$240,000 in total ad spend. Last month ROAS was only 2.1x, and the company requires 3x. I know which ads 'look good,' but CPA just won't come down. I don't know where the problem is."

The data she provided (March 2026):

| Platform | Monthly Budget | Spend | Conversions | CPA | Revenue | ROAS |
|------|--------|------|--------|-----|------|------|
| Google Search | NT$80,000 | NT$78,500 | 41 | NT$1,915 | NT$193,000 | 2.46x |
| Meta (FB/IG) | NT$120,000 | NT$118,200 | 38 | NT$3,111 | NT$152,000 | 1.29x |
| **Total** | NT$200,000 | NT$196,700 | 79 | NT$2,490 | NT$345,000 | 1.75x |

> Additional notes: Average order value is NT$4,350. Target CPA ≤ NT$1,450, target ROAS ≥ 3x.

---

## Analysis

### Phase 1: Audit Current Performance

**Google Search — Initial Health Check**

Christine shared the Search Terms Report, which showed:
- Top-spend keywords: "維生素 C" (vitamin C), "葉黃素推薦" (lutein recommendations), "膠原蛋白哪個好" (which collagen is best)
- "維生素 C" accounts for 32% of spend but converts at only 0.8% (a category term, not brand intent)
- "葉黃素推薦" has a CPA of NT$890, the best performer
- The search terms include many informational queries such as "免費" (free), "副作用" (side effects), and "評測" (reviews), yet all of them land on the purchase page

Average Quality Score is 5/10, mainly because the ad copy emphasizes "free shipping" but the landing page's first screen doesn't show it.

**Meta Ads — Initial Health Check**

- Main audience: Taiwanese women aged 25-55, with interests in "health" and "beauty and skincare" (cold audience)
- Ad Sets: 4, each with a budget of NT$30,000
- The only creative in use: the same static studio product photo, which has been live for 9 weeks
- Frequency: 6.2 (the same person sees the ad 6.2 times on average) → severe creative fatigue
- No retargeting audience and no Lookalike

**Core diagnosis**:

| Problem | Platform | Severity |
|------|------|----------|
| Creative fatigue (creative not changed in 9 weeks) | Meta | 🔴 High |
| Cold audience not segmented, no retargeting | Meta | 🔴 High |
| Category terms eat budget but don't convert | Google | 🟡 Medium |
| Ad promise doesn't match landing page | Google | 🟡 Medium |
| No cross-platform UTM tracking, so each platform calculates ROAS on its own | All | 🟡 Medium |

---

### Phase 2: Quick Wins (Week 1–2)

**Google Search**

1. **Add negative keywords**: Exclude informational terms such as "免費" (free), "副作用" (side effects), "評測" (reviews), "PTT", and "dcard"; expected to save about NT$12,000/month in wasted spend
2. **Cut the "維生素 C" (vitamin C) bid by 50%**: Switch from broad match to exact match to avoid noisy traffic
3. **Fix the landing page**: Add a "Free shipping on orders over NT$1,500 sitewide" banner to the first screen to match the ad copy → Quality Score expected to recover to 7

**Meta Ads**

1. **Pause immediately any ad set with frequency > 5**: Stop continuing to serve impressions to a fatigued audience
2. **Launch 2 new creatives**: A short video of customer usage scenarios (15 seconds) and a UGC-style static image, replacing the studio shots
3. **Add a Retargeting ad set**: Target the audience "viewed a product page in the past 30 days but did not purchase," with a budget of NT$20,000/month

---

### Phase 3: Structural Improvements (Week 3–4)

**Rebuilding the Meta audience-tier structure**

```
冷受眾 (Cold)    — NT$60,000   興趣受眾 + 1% Lookalike（以過去購買名單為種子）
暖受眾 (Warm)    — NT$20,000   過去 60 天網站訪客、IG 互動用戶
熱受眾 (Hot)     — NT$20,000   加購未結帳、產品頁訪客 30 天
既有客戶 (Loyal) — NT$10,000   過去購買名單，推薦補貨 / 新品
```

*(English gloss of the diagram above: Cold: NT$60,000, interest audiences + 1% Lookalike seeded from past purchasers. Warm: NT$20,000, website visitors in the past 60 days and IG engagers. Hot: NT$20,000, add-to-cart without checkout and product page visitors in the past 30 days. Loyal (existing customers): NT$10,000, past purchaser list, promoting replenishment / new products.)*

**Google account structure adjustments**

- Add a separate "brand terms" Campaign: the `Vitazen` keyword, with its own budget of NT$8,000, to prevent competitors from intercepting traffic
- Put high-intent keywords such as "葉黃素推薦" (lutein recommendations) and "葉黃素功效" (lutein benefits) in their own Ad Group and raise the budget to NT$25,000
- Switch bidding from Manual CPC to **Target CPA NT$1,200** (with 41 conversions on record, it just meets the threshold, so smart bidding can begin)

---

### Phase 4: Scaling Roadmap (Month 2+)

If CPA is confirmed on target after Week 3-4:
- Increase the Google budget by 20%: NT$80,000 → NT$96,000
- Expand the Meta Lookalike audience to 2% and 3%
- Evaluate adding LINE LAP: Vitazen's core customers are women aged 35-55, and LINE's reach among this group is higher than Facebook's

---

## Result

# Ad Optimization Report: Vitazen Taiwan — 2026-03

## Performance Summary (Current vs. Target)

| Metric | Current | Target | Status |
|--------|---------|--------|--------|
| Spend | NT$196,700/month | NT$200,000 | — |
| CPA | NT$2,490 | NT$1,450 | 🔴 |
| ROAS | 1.75x | 3.0x | 🔴 |
| CVR (Meta) | 0.9% | 2.5% | 🔴 |
| CVR (Google) | 1.8% | 3.0% | 🟡 |

## Top Performing

| Campaign/Ad | CPA | ROAS | Action |
|------------|-----|------|--------|
| Google — Lutein (葉黃素) high-intent Ad Group | NT$890 | 4.9x | Scale +20%, separate Campaign |
| Google — Brand terms (new) | NT$420 (estimated) | 10x+ | Set NT$8,000 protection budget |

## Underperforming

| Campaign/Ad | CPA | Issue | Action |
|------------|-----|-------|--------|
| Meta — Cold audience static studio shot (9 weeks) | NT$3,890 | Creative fatigue, frequency 6.2 | Pause immediately |
| Google — "維生素 C" (vitamin C) broad match | NT$4,200 | Category intent, not purchase intent | Switch to exact match, cut bid 50% |
| Meta — No retargeting audience | No data | Missing structure | Add Hot audience NT$20,000 |

## Optimization Plan

| Priority | Action | Expected Impact | Timeline |
|----------|--------|----------------|----------|
| 1 | Launch new Meta creatives (short video + UGC) | CPA -40%, back to NT$1,900 | Week 1 |
| 2 | Add Google negative keywords to cut wasted spend | Save NT$12,000/month | Week 1 |
| 3 | Add Meta Retargeting audience tiers | CVR +120% (Hot audience) | Week 2 |
| 4 | Switch Google to Target CPA NT$1,200 | CPA -25% | Week 3 |
| 5 | Increase Lutein Campaign budget by 20% | Conversions +8 | Week 4 |
| 6 | Evaluate and test LINE LAP (women 35-55) | Reach on a new platform | Month 2 |

**Projected Month 2 results** (if the optimizations are executed smoothly):
- CPA: NT$2,490 → NT$1,380 (-45%)
- ROAS: 1.75x → 3.2x (target met)
- Monthly conversions: 79 → 145 (+84%)

> ⚠️ **Note**: After switching Google to Target CPA, allow a 2-3 week learning phase. Conversion volume may drop 15-20% temporarily during this period. Do not adjust bids or budgets again during the learning phase, or the learning will reset.
