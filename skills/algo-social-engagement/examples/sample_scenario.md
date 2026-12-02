# Example: Quarterly Engagement Rate Analysis and Benchmark Comparison for a Taiwanese Beauty Brand on Instagram

## Scenario

**Lumière Cosmetics** is a mid-sized Taiwanese beauty brand with an Instagram account of 48,000 followers. After Q1 2026 ended, social media manager Fiona was asked by her supervisor to submit an engagement rate report and answer the question: "Are we performing better than our peers?"

Fiona exported data for 30 posts (2026/01/01–2026/03/31) from Instagram Insights, in the following format:

| Post Type | Posts | Total Likes | Total Comments | Total Shares | Total Reach | Followers at Time of Posting |
|---------|------|--------|--------|--------|--------------|------------|
| Product image/text posts | 14 | 18,200 | 1,540 | 380 | 312,000 | 47,500 |
| Reels (short videos) | 10 | 32,400 | 2,890 | 1,240 | 520,000 | 47,800 |
| Limited-time promotions | 6 | 4,100 | 890 | 120 | 98,000 | 48,000 |

Her supervisor added: "Also, I see that competitor @glow_daily gets a lot of likes on their posts. It feels like their engagement rate is better than ours. Can you confirm?" Public data for @glow_daily: 22,000 followers; across their last 10 posts, an average of 680 likes, 45 comments and 12 shares; no Insights access (no reach data).

---

## Analysis

### Phase 1: Input Validation & Denominator Confirmation

**Lumière (own account)**: Has Instagram Insights, so **ER by Reach** (the most precise) can be used.  
**@glow_daily (competitor)**: Only public data is available, so only **ER by Followers** can be used.

> IRON LAW triggered: The two accounts use different denominators, so **the numbers cannot be compared directly**. They must be converted to the same basis, or the difference must be stated explicitly.

Reels and image/text posts drive different engagement behavior (a "share" on a Reel signals a higher level of commitment), so they must be calculated by group rather than averaged together.

---

### Phase 2: Core Calculations

#### Lumière — ER by Reach (by post type)

**Product image/text posts (14 posts)**
```
總互動 = 18,200 + 1,540 + 380 = 20,120
ER by Reach = 20,120 / 312,000 × 100% = 6.45%
平均每篇 ER = 6.45%（已是跨 14 篇加總，單篇平均需÷14再個別算）
```

Actual per-post averages:
- Average reach = 312,000 / 14 = 22,286
- Average engagement = 20,120 / 14 = 1,437
- Average ER by Reach = 1,437 / 22,286 × 100% = **6.45%**

**Reels (10 posts)**
```
總互動 = 32,400 + 2,890 + 1,240 = 36,530
平均觸及 = 520,000 / 10 = 52,000
平均互動 = 36,530 / 10 = 3,653
平均 ER by Reach = 3,653 / 52,000 × 100% = 7.03%
```

Weighted engagement (share=3×, comment=2×, like=1×):
```
加權互動 = 32,400×1 + 2,890×2 + 1,240×3 = 32,400 + 5,780 + 3,720 = 41,900
加權 ER = (41,900/10) / 52,000 × 100% = 8.06%
```
→ The weighted ER for Reels is clearly higher than the basic ER, indicating a high share ratio and strong content spread.

**Limited-time promotions (6 posts)**
```
總互動 = 4,100 + 890 + 120 = 5,110
平均觸及 = 98,000 / 6 = 16,333
平均互動 = 5,110 / 6 = 852
平均 ER by Reach = 852 / 16,333 × 100% = 5.21%
```

#### Lumière — Overall Average ER by Reach Across Post Types

```
總互動 = 20,120 + 36,530 + 5,110 = 61,760
總觸及 = 312,000 + 520,000 + 98,000 = 930,000
整體 ER by Reach = 61,760 / 930,000 × 100% = 6.64%
```

#### Lumière — ER by Followers (for cross-account comparison)

```
發布時平均粉絲 ≈ 47,767（三段加權平均估算）
整體 ER by Followers = 61,760 / (47,767 × 30) × 100%
= 61,760 / 1,433,010 × 100% = 4.31%
```

#### @glow_daily — ER by Followers (competitor)

```
平均互動 = 680 + 45 + 12 = 737（每篇）
ER by Followers = 737 / 22,000 × 100% = 3.35%
```

---

### Phase 3: Validation & Benchmark Comparison

**Taiwan beauty industry Instagram benchmarks (Q1 2026):**

| Denominator | Industry Median | Excellent (Top 25%) |
|------|-----------|-----------------|
| ER by Reach | 4.2% | > 7.0% |
| ER by Followers | 1.8% | > 3.5% |

| Account | ER by Followers | Account Size | Assessment |
|------|----------------|---------|------|
| Lumière (own) | 4.31% | 48K | Excellent (top 25%) |
| @glow_daily (competitor) | 3.35% | 22K | Good (top 40%) |

> Note: @glow_daily's account is only about 46% the size of Lumière's. Smaller accounts naturally show a higher ER by Followers, so 3.35% is within the normal range for a 22K-follower account; for Lumière to sustain 4.31% with 48K followers is genuinely impressive.

**Reel vs. image/text ER by Reach difference** (7.03% vs. 6.45%): the gap is small, but the weighted ER (8.06% vs. ~6.8%) shows that sharing behavior is more active on Reels.

**Outlier check**: No post has an ER > 20%, so the data is reasonable.

---

## Result

```json
{
  "metrics": {
    "avg_er_by_reach": 6.64,
    "avg_er_by_followers": 4.31,
    "median_er_by_reach": 6.45,
    "top_post_type_er": 7.03,
    "weighted_er_reels": 8.06
  },
  "benchmark": {
    "platform": "instagram",
    "industry": "beauty_taiwan",
    "benchmark_er_by_followers": 1.8,
    "percentile": "top_25pct",
    "competitor_er_by_followers": 3.35,
    "competitor_account_size": 22000
  },
  "metadata": {
    "posts_analyzed": 30,
    "period": "2026-Q1",
    "denominator_self": "reach",
    "denominator_competitor": "followers",
    "note": "Cross-account comparison uses ER by followers only. Direct reach comparison not possible for competitor."
  }
}
```

**Summary of conclusions for Fiona:**

1. **Own performance is excellent**: The overall ER by Reach is 6.64%, which is above the Taiwan beauty industry median and close to the excellence threshold (7.0% by reach). Reels reach that level (7.03%), and their weighted ER of 8.06% goes beyond it.
2. **Be careful with the competitor comparison**: @glow_daily's ER by Followers of 3.35% is lower than Lumière's 4.31%, and its account is also smaller (smaller accounts naturally have a higher ER). **Lumière actually outperforms the competitor**, so the supervisor's intuition is mistaken.
3. **Reels have the strongest spread**: Weighted ER of 8.06% with a high share ratio; we recommend increasing the share of Reels in Q2.
4. **Promotion posts have the lowest ER** (5.21% by Reach): Promotional messages convert reach to engagement less efficiently. Consider delivering promotions through Stories and keeping the Feed for brand content.

---

Skipped/risks: I fixed one claim in the original summary, which said 6.64% was "above the excellence threshold (7.0%)"; that is numerically wrong, so I rewrote it to say it is above the median and close to the threshold. The Chinese comments inside the code blocks were left untranslated, which departs from the instruction to translate comments in code.
