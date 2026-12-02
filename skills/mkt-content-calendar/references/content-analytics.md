# Content Analytics — Content Performance Analysis Reference

## Core Metrics Framework

### Metric Layers: From Shallow to Deep

```
Layer 1 — Reach (曝光)
  └── Impressions, Reach, Follower Growth

Layer 2 — Engagement (互動)
  └── Likes, Comments, Shares, Saves, Clicks

Layer 3 — Action (行動)
  └── Link Clicks, Profile Visits, DMs, Website Traffic

Layer 4 — Conversion (轉換)
  └── Email Sign-ups, Purchases, Lead Forms
```

**Principle**: Layers 1-2 are Vanity Metrics. Layers 3-4 are the business metrics. In the monthly review, the Layer 3-4 numbers matter more than the Layer 1-2 numbers.

---

## The Six Metrics to Track, with Formulas

### 1. Engagement Rate (ER)

```
ER = (Likes + Comments + Shares + Saves) / Reach × 100%
```

**Worked example**:
- One IG post: Reach = 2,400, Likes = 180, Comments = 24, Shares = 12, Saves = 60
- ER = (180 + 24 + 12 + 60) / 2,400 × 100% = 276 / 2,400 × 100% = **11.5%**

**Industry benchmarks (2024)**:

| Platform | Below average | Normal | Excellent |
|----------|---------------|--------|-----------|
| Instagram | < 1% | 1–3% | > 5% |
| Facebook | < 0.5% | 0.5–1% | > 2% |
| LinkedIn | < 1% | 2–4% | > 5% |
| X (Twitter) | < 0.5% | 0.5–1% | > 2% |

> Note: Reach-based ER and Follower-based ER are different formulas. Native platform reports often use Follower-based ER (the denominator is follower count rather than reach). When comparing across platforms, you must use one consistent formula.

---

### 2. Save Rate — A Content Value Metric

```
Save Rate = Saves / Reach × 100%
```

Saves are the signal that best shows whether content has practical value. When a user saves a post, it means "I'll be able to use this later."

**Benchmark**: A Save Rate > 2% indicates strongly useful content.

**In practice**: Each month, find the top 3 posts by Save Rate and analyze what they have in common (format? topic? Pillar?). Produce more of that next month.

---

### 3. Share Rate — A Virality Metric

```
Share Rate = Shares / Reach × 100%
```

Shares mean "my friends need to see this too." They are the engine of organic reach.

**Benchmark**: A Share Rate > 1% is a strong signal of organic spread.

---

### 4. Click-Through Rate (CTR)

```
CTR = Link Clicks / Impressions × 100%
```

**Worked example**:
- LinkedIn post: Impressions = 5,200, Link Clicks = 94
- CTR = 94 / 5,200 × 100% = **1.8%**

**Industry benchmarks**:

| Platform | Average CTR |
|----------|-------------|
| Instagram (bio link) | 0.5–1% |
| Facebook posts | 1–3% |
| LinkedIn posts | 1–2% |
| Email newsletter | 2–5% |

---

### 5. Follower Growth Rate

```
Growth Rate = (New Followers - Lost Followers) / Followers at Start of Month × 100%
```

**Worked example**:
- Start of month: 12,400 followers
- New this month: 380, lost: 90
- Net new = 290
- Growth Rate = 290 / 12,400 × 100% = **2.3%**

**Benchmark**: A monthly growth rate > 2% is healthy organic growth. Below 0.5%, revisit your strategy.

---

### 6. Content ROI — An Advanced Metric

```
Content ROI = (Social-attributed Revenue - Content Production Cost) / Content Production Cost × 100%
```

If you can't track Revenue directly, estimate Social-attributed Revenue as "number of conversion events × average order value."

UTM parameters must be set up in GA4 or on the back end to enable tracking.

---

## Monthly Performance Review — Standard Process

### Step 1: Collect the Data (Days 1-2)

Export from each platform's native analytics tool:

```
Fields needed for each post:
- Post date
- Platform
- Content Pillar
- Format (Carousel / Reel / Static image / Text)
- Reach
- Impressions
- Likes / Comments / Shares / Saves
- Link Clicks
- Follower change (on the day of posting)
```

Export tools: Instagram Insights, Facebook Business Suite, LinkedIn Analytics, X Analytics

---

### Step 2: Calculate Summary Metrics (Day 2)

Use a spreadsheet to calculate the month's overall figures:

| Metric | How to calculate | This month | Last month | Change |
|--------|------------------|------------|------------|--------|
| Total posts | COUNT | 24 | 22 | +2 |
| Average ER | AVG(ER of all posts) | 4.2% | 3.8% | +0.4pp |
| Average Save Rate | AVG(Save Rate of all posts) | 1.8% | 1.2% | +0.6pp |
| Net follower gain | End of month - start of month | +340 | +210 | +62% |
| Social referral traffic | GA4 / UTM | 1,840 | 1,520 | +21% |

---

### Step 3: Analyze by Pillar (Day 3)

Group posts by Content Pillar and calculate each Pillar's average ER and Save Rate:

```
Pillar analysis example:

Educational (40%): avg ER 6.1%, avg Save Rate 3.2% ← strongest
Engagement  (20%): avg ER 8.4%, avg Save Rate 0.3% ← high ER but little practical value
Promotional (20%): avg ER 1.8%, avg Save Rate 0.1% ← lowest, but necessary
Brand Story (10%): avg ER 5.2%, avg Save Rate 0.8%
Curated     (10%): avg ER 2.9%, avg Save Rate 1.1%
```

**Conclusion logic**:
- Educational has the highest Save Rate → keep or increase its share next month
- Engagement has high ER but low Save Rate → it brings interactions but not a loyal audience, so don't overincrease it
- Promotional has the lowest ER → normal, but if it falls below 0.5%, revisit the copy

---

### Step 4: Find the Top 3 / Bottom 3 (Day 3)

**Sort dimension**: Rank by ER from high to low to find the Top 3 and Bottom 3.

**Analyze what the Top 3 have in common**, and fill in this table:

| Characteristic | What the Top 3 share | What the Bottom 3 share |
|----------------|----------------------|--------------------------|
| Format | Carousel | Single static image |
| Pillar | Educational | Promotional |
| Posting time | Tue 12:00 / Thu 18:00 | Mon 08:00 |
| Topic type | How-to / quick-guide roundups (懶人包) | Pure advertising message |
| CTA present? | Yes, placed on slide 1 | None, or placed last |

This table becomes the production guide for next month.

---

### Step 5: Produce the Monthly Insight Report

```markdown
## {Month} Content Performance Summary

### Numbers
- Posts: {N} posts / {N} platforms
- Average ER: {%} (last month: {%})
- Net follower gain: +{N} (growth rate {%})
- Social referral traffic: {N} visits (last month: {N})

### Strongest Posts This Month
1. [{post description}] — ER {%}, Saves {N}
   → Why it performed well: {1 sentence}

### Weakest Posts This Month
1. [{post description}] — ER {%}
   → Hypothesis for the cause: {1 sentence}

### Adjustments for Next Month
- Increase: {specific change}
- Decrease: {specific change}
- Test: {hypothesis to test}
```

---

## Format Effectiveness Comparison Table

Based on format performance differences commonly observed across platforms (not a universal law; validate against your own data):

| Format | Best for | Typical ER | Save Rate | Production cost |
|--------|----------|------------|-----------|-----------------|
| Carousel | Education, quick-guide roundups | High | High | Medium |
| Reel / Short Video | Reaching new audiences | Medium-High | Low | High |
| Single static image | Brand image, holidays | Medium | Low | Low |
| Text post | LinkedIn thought leadership | High (LinkedIn) | Low | Low |
| Story | Real-time interaction, polls | High interaction | N/A | Low |
| UGC repost | Community building | Medium | Low | Very low |

**How to use it**: If Save Rate is this month's main KPI, schedule Carousels first; if the goal is reaching new audiences, schedule Reels first.

---

## A/B Testing Framework

Single-variable testing: change only one element at a time.

### Variables You Can Test

| Variable | Test method | Metric |
|----------|-------------|--------|
| Posting time | Same type of post: Week A at 12:00, Week B at 18:00 | Reach, ER |
| Hook on the first image | Same topic, test a "number-style" cover vs. a "question-style" cover | Carousel completion rate |
| CTA position | CTA at the end of the post vs. CTA mid-post | Link Clicks |
| Caption length | Short copy (< 100 characters) vs. long copy (> 300 characters) | ER, Comments |
| Number of hashtags | 5 vs. 15 vs. 30 | Reach |

### Test Duration

- Run at least **4 sets of posts of the same type** to get a sufficient sample
- Control for external factors: avoid comparing across promotion periods or around holidays
- Record results in a spreadsheet and keep building up historical data

---

## Common Analysis Pitfalls

**Mixing up Impressions and Reach**
- Impressions = total number of times a post was seen (the same person can be counted repeatedly)
- Reach = number of unique people who saw the post
- Use Reach as the denominator when calculating ER; using Impressions underestimates the engagement rate

**Follower ER vs. Reach ER**
- Follower-based ER = Engagements / Followers → good for comparing overall account performance
- Reach-based ER = Engagements / Reach → good for evaluating the quality of an individual post
- Both numbers are useful, but they can't be compared against each other

**Using totals instead of rates**
- "Total Likes this month: 3,200" means nothing unless the account size is fixed
- Always use rates (ER%, Save Rate%) so months can be compared

**Looking only at native platform data**
- Each platform defines "Reach" slightly differently
- For cross-platform comparison, consistent UTM + GA4 tracking is the only reliable approach

**Looking at data only at month-end**
- Check once a week so you can spot anomalies immediately (a post with unusually high ER → ask right away why, and whether it can be replicated)
- The month-end review is a roll-up, not the first time you look at the data

---

## UTM Parameter Standard Format

Social referral links must carry UTM parameters to be tracked in GA4:

```
utm_source   = platform name (instagram / facebook / linkedin / x)
utm_medium   = social
utm_campaign = campaign name or month (2024-april / summer-sale)
utm_content  = post identifier (post-001 / carousel-tips-seo)
```

**Example URL**:
```
https://example.com/blog/seo-tips
?utm_source=instagram
&utm_medium=social
&utm_campaign=2024-april
&utm_content=carousel-seo-tips-0408
```

Add a UTM URL column to the post log in your spreadsheet so you can filter by it in GA4 later.

---

## Quarterly Trend Analysis

Do a deep review once a quarter, comparing each Pillar's performance across the three months:

```
Example: Q1 Pillar ER trend

           Jan    Feb    Mar
Educational  5.2%   6.1%   7.3%  ← steady growth, strategy is working
Promotional  1.4%   1.6%   1.2%  ← volatile, copy needs adjusting
Engagement   7.8%   6.2%   8.1%  ← unstable, depends on current events/topics
Brand Story  3.9%   4.4%   5.0%  ← steady growth
Curated      2.1%   2.3%   2.2%  ← flat, maintain the status quo
```

Output of the quarterly review: adjust the Content Pillar proportions for the next quarter. If Educational keeps performing strongly, consider raising it from 40% to 50% and trimming the weaker-performing Pillars to match.
