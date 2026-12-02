# Example: Food Brand Crisis Early Warning — Monitoring an Ingredient Controversy

## Scenario

**Company background**: Fresh & Good (鮮食良品) is a mid-sized Taiwanese food brand specializing in organic ready-to-eat meal kits, with annual revenue of about NT$800 million. At the weekly meeting, PR director Iris mentioned that last month a competitor, "Happy Life Kitchen" (樂活廚房), saw its share price fall 12% over a food safety controversy. The CEO has asked for a media monitoring mechanism to be set up immediately, especially one that can send warnings at the very first sign of a problem.

Iris asked: "Right now we only have Google Alerts, and most of the notifications are irrelevant news. How should we set up a useful monitoring system that catches potential crises early and also tracks competitor activity?"

---

## Analysis

### Phase 1: Define Keywords

**Brand keywords (primary monitoring)**
- Official names: `鮮食良品`, `Fresh & Good`
- Common abbreviations / typos: `鮮食良`, `鮮良品`
- Product lines: `鮮食良品料理包` (Fresh & Good meal kits), `有機即食` (organic ready-to-eat)
- Executives: `鮮食良品 CEO`, `{CEO name}`

**Crisis keywords (trigger escalation)**
- `鮮食良品 食安` (food safety)
- `鮮食良品 農藥` (pesticides)
- `鮮食良品 添加物` (additives)
- `鮮食良品 召回` (recall)
- `鮮食良品 客訴` (customer complaint)

**Competitor keywords**
- `樂活廚房` (Happy Life Kitchen; direct competitor)
- `主婦聯盟 即食` (Housewives United ready-to-eat; channel competitor)
- `里仁 料理包` (Li Ren meal kits)

**Exclusion keywords (reduce noise)**
- `-食譜` (recipe; recipe sites use the word "良品" heavily)
- `-日本` (Japan; a Japanese brand has a similar name)

---

### Phase 2: Choose Monitoring Channels

| Channel | Tool / Method | Frequency | Owner |
|------|------------|------|--------|
| Online news | Google Alerts + Meltwater | Real-time | PR assistant |
| Facebook / IG | Mention (keyword tracking) | Daily | Social media editor |
| X/Twitter | TweetDeck lists | Daily | Social media editor |
| PTT (Food board, Gossiping) | PTT keyword search script (every 6 hours) | 6 hours | PR assistant |
| Dcard (Food board, Exposé Club 爆料公社) | Dcard API + manual review | Daily | PR assistant |
| YouTube / TikTok | Brand keyword search | Weekly | Marketing assistant |

> **Taiwan-specific note**: PTT Gossiping and Dcard's Exposé Club (爆料公社) are the earliest nodes where food safety sentiment spreads in Taiwan, so they need to be monitored separately from international tools. Last month's Happy Life Kitchen incident was first posted on PTT, and mainstream media only followed 6 hours later.

---

### Phase 3: Set Trigger Actions

| Trigger condition | Threshold | Action | Time limit |
|----------|------|------|------|
| Negative sentiment spike | Negative share >25% within 24 hours (baseline 8%) | Immediate LINE notification to Iris + brand director | Respond within 30 minutes |
| Crisis keyword appears | Any "Fresh & Good + food safety/recall/pesticides" | Launch crisis initial assessment meeting (see pr-crisis-response) | Meeting within 1 hour |
| PTT/Dcard exposé post | A single post with >50 comments or >200 likes | Notify Iris to assess whether to respond proactively | Decision within 2 hours |
| Major competitor activity | Any Happy Life Kitchen product launch / food safety news | Notify marketing director to assess differentiation opportunities | Within 24 hours |
| Positive influencer mention | Unprompted mention by a KOL with >10K followers | Social media editor screenshots and archives it, then assesses engagement or reposting with permission | Within 48 hours |

---

### Phase 4: Reporting Cadence

- **Real-time**: LINE alerts for crisis triggers
- **Daily**: PR assistant compiles a summary of the previous day's mentions for Iris (readable in 5 minutes)
- **Weekly**: Full monitoring weekly report for marketing leadership
- **Monthly**: Executive report including SOV (Share of Voice) trends

---

## Result

Below is a sample weekly report for the first week after the system was set up (2026-04-07 to 04-13):

---

# Media Monitoring Report: Fresh & Good (鮮食良品) — 2026 W15 (04/07–04/13)

## Summary

| Metric | This week | Last week | Change |
|--------|------|------|------|
| Total mentions | 284 | 231 | +23% |
| Sentiment (positive / neutral / negative) | 61% / 29% / 10% | 64% / 27% / 9% | Negative up slightly, +1% |
| Share of Voice (vs Happy Life Kitchen) | 43% / 57% | 48% / 52% | SOV down 5% |

> **Observation**: The SOV decline is mainly because Happy Life Kitchen announced its recovery plan this week (official statement + press release), which drew a large amount of follow-up coverage. The slight rise in negative sentiment is within tolerance; its main source was a Dcard post about excessive plastic packaging.

## Top Mentions

| Date | Source | Summary | Sentiment | Estimated reach |
|------|------|------|------|---------|
| 04/08 | 食力 foodNEXT | "Organic ready-to-eat meal kit market growth analysis" cites Fresh & Good data | + | 45,000 |
| 04/09 | Dcard Food board | "Too much plastic in the packaging, is it eco-friendly?" with photos, 87 comments | - | 12,000 |
| 04/10 | 商業周刊 (Business Weekly) | Ready-to-eat food market report, Fresh & Good listed as one of the representative brands | + | 120,000 |
| 04/11 | YouTube (cooking channel, 85K subscribers) | Review video with a positive assessment, emphasizing no preservatives | + | 32,000 |
| 04/12 | PTT Gossiping | "Fresh & Good vs Happy Life Kitchen: which is better" discussion thread, Fresh & Good comes out ahead | + | 8,500 |

## Alerts Triggered

| Date | Trigger | Action taken |
|------|------|-----------|
| 04/09 | Dcard plastic packaging post, comment count reached 87 (threshold 50) | After assessment, Iris decided not to intervene proactively; social media editor screenshotted and archived it for reference in next quarter's packaging redesign |
| 04/11 | Unprompted positive KOL mention (85K subscribers) | Social media editor left a thank-you comment and requested permission to repost on the brand's IG Stories |

## Competitor Activity

| Competitor | Mentions this week | Key developments |
|------|-----------|---------|
| Happy Life Kitchen (樂活廚房) | 376 | Published an official food safety improvement statement and launched an "Ingredient Transparency Program," with media exposure recovering |
| Li Ren meal kits (里仁料理包) | 89 | No notable activity, routine social media posts |

## Recommendations

1. **Plan proactively for the plastic packaging issue**: Although that Dcard post did not reach the crisis threshold, eco-friendly packaging has become a long-term sentiment risk for food brands. We recommend PR work with marketing to proactively issue a "plastic reduction milestone" press release with next quarter's product update, turning passive sentiment into an active plus.

2. **Happy Life Kitchen's "Transparency Program" is a source of pressure**: If its statement is well received, it may raise consumers' expectations of transparency across the whole market. We recommend evaluating whether to launch similar "farm-direct" traceability content to protect our SOV.

3. **Keep investing in the KOL channel**: The YouTube review reached 32,000 people, at a CPM far below paid advertising. We recommend the social team build a candidate list for organic KOL partnerships (cooking channels with 5K–100K followers).

---

Skipped: nothing; this is a straight translation. One risk: I rendered the Chinese brand names as English glosses (Fresh & Good, Happy Life Kitchen, Li Ren), so check that matches the names your buyer will see.
