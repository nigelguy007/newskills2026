# Example: Influencer Screening for a Taiwanese Performance Apparel Brand

## Scenario

**APEX Running** (a mid-sized Taiwanese running gear brand) is preparing to launch a new carbon-plate running shoe, with a budget of NT$600,000 and a target audience of Taiwanese runners aged 25–45. Marketing director Jessica has compiled five candidate influencers and asked for them to be ranked by influence and for a final shortlist to be recommended.

Candidate data (Q1 2026, averages of the most recent 30 posts each):

| Handle | Platform | Followers | Avg. Likes | Avg. Comments | Avg. Shares | Topics |
|--------|----------|-----------|------------|---------------|-------------|--------|
| @runnerchris | Instagram | 480,000 | 2,100 | 48 | 12 | Road running, races |
| @taiwantrail | Instagram | 62,000 | 2,480 | 194 | 87 | Trail running, gear reviews |
| @fitnessmei | TikTok | 310,000 | 18,500 | 420 | 1,200 | Fitness, lifestyle |
| @ultraken | Instagram | 28,000 | 1,540 | 312 | 95 | Ultramarathon, training logs |
| @dailysports | Instagram | 890,000 | 1,780 | 31 | 8 | General sports |

Jessica also provided: @runnerchris was flagged by a third-party tool as having 18% suspicious followers; @fitnessmei is a fitness influencer, with running content making up roughly 15% of posts.

---

## Analysis

### Phase 1: Input Validation

- All accounts supplied data for 30 or more posts, passing the minimum sample threshold (≥20 posts).
- @runnerchris has 18% suspicious followers → adjusted effective followers = 480,000 × 0.82 = **393,600**.
- Platform benchmark differences: Instagram average engagement rate is roughly 1.5–3%; the TikTok like-based engagement benchmark is 5–10%, so normalization must be done per platform.

---

### Phase 2: Core Algorithm

**Weight settings** (carbon-plate running shoe → emphasize social persuasiveness over pure exposure)

| Dimension | Weight |
|-----------|--------|
| Reach | 0.20 |
| Engagement | 0.50 |
| Relevance | 0.30 |

#### Step 1: Reach Score (logarithmic normalization, capped at one million)

```
Reach Score = log10(有效粉絲) / log10(1,000,000) × 100
```

| Handle | Effective Followers | Reach Score |
|--------|---------------------|-------------|
| @runnerchris | 393,600 | log10(393,600)/6 × 100 = **93.7** |
| @taiwantrail | 62,000 | **79.4** |
| @fitnessmei | 310,000 | **91.2** |
| @ultraken | 28,000 | **74.1** |
| @dailysports | 890,000 | **98.3** |

#### Step 2: Engagement Score (weighted engagement rate, normalized to platform benchmark)

Engagement weights: shares × 3, comments × 2, likes × 1

```
加權互動 = (likes×1 + comments×2 + shares×3)
互動率 = 加權互動 / 有效粉絲 × 100
平台正規化分數 = (互動率 / 平台基準互動率) × 70  ← 上限 100
```

Instagram benchmark weighted engagement rate: about 2.5%; TikTok benchmark: about 12%

| Handle | Weighted Engagement | Engagement Rate (%) | Platform Benchmark | Engagement Score |
|--------|---------------------|---------------------|--------------------|-----------------|
| @runnerchris | 2,100+96+36 = 2,232 | 2,232/393,600=0.57% | 2.5% | 0.57/2.5×70 = **15.9** |
| @taiwantrail | 2,480+388+261 = 3,129 | 3,129/62,000=5.05% | 2.5% | 5.05/2.5×70 = **100** (capped) |
| @fitnessmei | 18,500+840+3,600=22,940 | 22,940/310,000=7.4% | 12% | 7.4/12×70 = **43.2** |
| @ultraken | 1,540+624+285=2,449 | 2,449/28,000=8.75% | 2.5% | 8.75/2.5×70 = **100** (capped) |
| @dailysports | 1,780+62+24=1,866 | 1,866/890,000=0.21% | 2.5% | 0.21/2.5×70 = **5.9** |

#### Step 3: Relevance Score (running-topic alignment × audience region match)

Topic alignment (carbon-plate running shoes map to "road running, ultramarathon, trail gear"), with a bonus for the share of Taiwanese audience:

| Handle | Topic Score /100 | Taiwan Audience % | Relevance Score |
|--------|------------------|-------------------|-----------------|
| @runnerchris | 90 (road races) | 92% | **87** |
| @taiwantrail | 85 (trail gear) | 95% | **86** |
| @fitnessmei | 25 (mainly fitness) | 80% | **22** |
| @ultraken | 95 (ultramarathon training) | 98% | **94** |
| @dailysports | 40 (general sports) | 85% | **37** |

#### Step 4: Composite Influence Score

```
Influence = 0.20×Reach + 0.50×Engagement + 0.30×Relevance
```

| Handle | Reach×0.2 | Eng×0.5 | Rel×0.3 | **Influence Score** |
|--------|-----------|---------|---------|---------------------|
| @runnerchris | 18.7 | 8.0 | 26.1 | **52.8** |
| @taiwantrail | 15.9 | 50.0 | 25.8 | **91.7** |
| @fitnessmei | 18.2 | 21.6 | 6.6 | **46.4** |
| @ultraken | 14.8 | 50.0 | 28.2 | **93.0** |
| @dailysports | 19.7 | 3.0 | 11.1 | **33.8** |

### Phase 3: Validation

- @ultraken's past collaboration record (shoe brand BrandX, Q3 2025): UTM tracking on the official website showed a promo code usage rate of 3.8%, higher than that campaign's average of 1.2%. ✅ The high score is well supported.
- On @taiwantrail's recent gear review videos, 28% of comments on average contain purchase-intent keywords ("where's the link," "where to buy"). ✅ Validation passed.
- @dailysports has no past collaborations related to running shoes, and its engagement consists mainly of emotional "cheering" comments, so actual conversion is doubtful. ⚠️

---

## Result

### Ranking Output

```json
{
  "rankings": [
    {
      "account": "@ultraken",
      "influence_score": 93.0,
      "reach": 74.1,
      "engagement": 100,
      "relevance": 94,
      "note": "超馬社群高度信任，promo code 歷史轉換率 3.8%"
    },
    {
      "account": "@taiwantrail",
      "influence_score": 91.7,
      "reach": 79.4,
      "engagement": 100,
      "relevance": 86,
      "note": "裝備評測口碑強，留言購買意圖高"
    },
    {
      "account": "@runnerchris",
      "influence_score": 52.8,
      "reach": 93.7,
      "engagement": 15.9,
      "relevance": 87,
      "note": "觸及廣但互動弱，且含 18% 可疑粉絲，CP 值低"
    },
    {
      "account": "@fitnessmei",
      "influence_score": 46.4,
      "reach": 91.2,
      "engagement": 43.2,
      "relevance": 22,
      "note": "TikTok 互動佳，但受眾與碳板跑鞋主題高度不吻合"
    },
    {
      "account": "@dailysports",
      "influence_score": 33.8,
      "reach": 98.3,
      "engagement": 5.9,
      "relevance": 37,
      "note": "粉絲數最高但互動最差，泛運動定位與品牌訴求錯位"
    }
  ],
  "metadata": {
    "accounts_analyzed": 5,
    "weights": {"reach": 0.2, "engagement": 0.5, "relevance": 0.3},
    "platform_benchmarks": {"instagram": 2.5, "tiktok": 12},
    "bot_adjusted": ["@runnerchris"]
  }
}
```

### Budget Recommendation

| Influencer | Recommended Collaboration Format | Budget Allocation |
|------------|----------------------------------|-------------------|
| @ultraken | In-depth unboxing + race sponsorship | NT$280,000 |
| @taiwantrail | Gear review video series (3 episodes) | NT$220,000 |
| @runnerchris | Not recommended for this campaign | — |
| @fitnessmei | If TikTok breakout reach is needed, short-form video only | NT$100,000 (optional) |
| @dailysports | Excluded | — |

> **Key decision rationale**: @dailysports has the most followers but the lowest Influence Score (33.8).
> Per the IRON LAW: follower count ≠ influence. Its engagement rate is only 0.21% (8% of the platform benchmark),
> so investing in it would amount to burning the budget on empty exposure rather than real influence.

---

Skipped: I left the JSON `note` values and the code-block formula text (e.g. `有效粉絲`, `加權互動`) in Chinese, since they sit inside code and the rules say never to change code. Say so if you want those translated too. I did not re-verify the source's arithmetic (for example, @taiwantrail's Engagement Score is capped at 100 but its source Influence figure uses 50.0 correctly, while a few Reach figures look approximate).
