# Taiwan Media Monitoring Guide

## Core Difference: Why Taiwan Needs Separate Treatment

The crawlers of international monitoring tools (Meltwater, Brandwatch, Talkwalker) have clear blind spots in Taiwan:

| Platform | International tool coverage | Notes |
|------|-------------|------|
| PTT | Poor | Some tools can capture it, but often with a 24-48 hour delay and a high miss rate |
| Dcard | Poor to none | The vast majority of international tools do not cover it |
| LINE groups | None | A closed ecosystem that cannot be crawled |
| Yahoo奇摩新聞 (Yahoo Taiwan News) | Average | Confirm the tool is configured with Traditional Chinese keywords |
| 巴哈姆特 (Bahamut) | None to poor | Gaming and ACG (anime, comics, games) brands must be handled manually |
| Mobile01 | None to poor | Highly relevant for 3C (computers, communications, consumer electronics), automotive and lifestyle brands |

**Practical conclusion**: Taiwan monitoring must combine three layers: "international tools + local tools + manual spot checks."

---

## Layer 1: Platform Map

### Forums (where public opinion ferments)

**PTT (ptt.cc)**
- The most influential anonymous forum, with users mainly aged 25-45
- Key boards: `Gossiping` (the gossip board), `Stock`, `Beauty`, `Tech_Job`, `PC_Shopping`
- Speed profile: a crisis can accumulate 200+ push comments on the Gossiping board within 2 hours, spreading faster than mainstream media
- Monitoring focus: post titles (reposts of push comments, not just post counts, are what drive viral spread)

**Dcard (dcard.tw)**
- Main users: university students aged 18-25; real-name registration, but anonymous posting
- Key boards: `時事` (Current Affairs), `情感` (Relationships), the brand's official board (if one exists), `工作板` (Work board)
- Speed profile: slower than PTT, but a more accurate indicator of Gen Z brand perception
- Note: negative reviews of consumer brands on Dcard tend to spread through a linked effect with Instagram

**巴哈姆特 (Bahamut) (gamer.com.tw)**
- Limited to games, anime and 3C peripherals
- Brands outside these areas can skip it

**Mobile01 (mobile01.com)**
- A must-monitor for 3C, automotive, photography and real estate brands
- Articles carry high weight (Mobile01 often appears in Google search results)

### Social Media

| Platform | Taiwan penetration | Monitoring focus |
|------|----------|---------|
| Facebook | ~75% of adult users | Fan page comments, groups (closed groups are a blind spot) |
| Instagram | ~50%, mainly ages 18-35 | Hashtags, Stories (cannot be monitored), post comments |
| YouTube | ~85% | Video comments, mentions on related channels |
| TikTok (Douyin's Taiwan version) | Growing fast, ages 18-30 | Hashtag trends, creator mentions |
| X/Twitter | ~5-8%, mainly tech and media professionals | Opinion leader volume; does not represent the general public |
| LINE | ~90%, but closed | Only LINE TODAY news and LINE Official Account data can be monitored |

### News Media

**Mainstream news sites (usually capturable by international tools)**
- 三立新聞 (SET News), ETtoday, 中時 (China Times), 聯合新聞網 (UDN), 自由時報 (Liberty Times), 蘋果日報 (Apple Daily; no longer published, but its archive still carries influence)
- TVBS, 民視 (FTV), 東森 (EBC)

**Digital-native media (some international tools have gaps)**
- The Reporter (報導者): in-depth investigations, frequently cited
- 關鍵評論網 (thenewslens.com): audience of opinion leaders
- 換日線, 天下 (CommonWealth), 商業周刊 (Business Weekly): relevant to B2B and brand image

---

## Layer 2: Tool Matrix

### Recommended Tool Combinations (by budget)

**Budget A: < NT$5,000/month (startups, small brands)**

```
Google Alerts (free)
  → Set up the brand name, competitor names and crisis keywords
  → Drawback: virtually zero coverage of Taiwan forums

Manual PTT monitoring (free)
  → Daily search: https://www.ptt.cc/bbs/search?q={brand name}
  → Focus: Gossiping and Stock boards

Manual Dcard monitoring (free)
  → https://www.dcard.tw/search?query={brand name}

Facebook Search (free)
  → Search the brand name in the FB search bar and filter by "Most recent"

Estimated total time: about 30-45 minutes/day
```

**Budget B: NT$5,000-30,000/month (mid-size brands)**

```
OpView social listening database (Taiwanese local tool)
  → Covers PTT, Dcard, Mobile01 and Yahoo 知識+ (Yahoo Knowledge+)
  → The best mid-priced choice for the Taiwan market

Pair with Google Alerts for news
Pair with manual PTT/Dcard spot checks (2-3 times a week)
```

**Budget C: NT$30,000+/month (large brands, listed companies)**

```
Meltwater or Talkwalker (international news coverage)
  paired with
OpView or QSearch (Taiwan social media and forums)
  paired with
A manual monitoring team or an agency (LINE ecosystem, livestream platforms)
```

### Key OpView Settings

OpView is the local social listening tool with the widest coverage in Taiwan. Keep the following in mind when configuring it:

1. **Set Traditional and Simplified Chinese side by side**: If the brand has Simplified Chinese users, add both character forms
2. **Homophones and variant characters**: If the brand name has common misspellings, include them too (e.g. 「星巴克」/「星把客」)
3. **Negative keyword exclusion**: Avoid picking up unrelated terms with the same name (e.g. when monitoring the brand 「蘋果」 (Apple), exclude content such as 「蘋果派食譜」 (apple pie recipes))

---

## Layer 3: PTT Monitoring SOP

PTT is the most important place where public opinion ferments in Taiwan. The full monitoring procedure is below.

### Daily Quick Scan (15 minutes)

```
1. Go to https://www.ptt.cc/bbs/Gossiping/search?q={brand keyword}
   → Sort by "Latest"
   → Check for new posts in the past 24 hours

2. Go to https://www.ptt.cc/bbs/Stock/search?q={brand keyword}
   (A must-check board if the company is listed)

3. Look at the titles of the top 20 "popular posts" on each board and eyeball whether the brand is mentioned

Judgment criteria:
- Fewer than 20 push comments: low risk, just log it
- 20-100 push comments: medium risk, read the comments to judge sentiment
- More than 100 push comments or reaching the popular list: high risk, report to the PR lead immediately
```

### Quick Sentiment Coding of Push Comments

PTT's built-in "推/噓/→" (upvote/downvote/neutral arrow) mechanism allows quick quantification:

```
Sentiment index = (number of 推 × 1) + (number of 箭頭 × 0) + (number of 噓 × -1)
Normalized: sentiment score = sentiment index / total push comments

Interpretation:
 > +0.5 : Positive (community support)
 +0.2 ~ +0.5 : Leaning positive
 -0.2 ~ +0.2 : Neutral or divided
 -0.2 ~ -0.5 : Leaning negative
 < -0.5 : Strongly negative (crisis alert)
```

**Example calculation:**
A post has 推:45 →:12 噓:23
- Sentiment index = 45 - 23 = +22
- Sentiment score = 22 / 80 = +0.275 (leaning positive)

### Judging Viral Spread

Indicators for judging whether a PTT post will cross over to mainstream media (not absolute; based on historical observation):

| Condition | Probability of crossing to media |
|------|----------|
| More than 500 push comments, appearing within 24 hours | High (about 60-70%) |
| Negative sentiment score < -0.3 and more than 200 push comments | High |
| Marked as 「精華」 (featured) or 「爆」 (exploding) on the Gossiping board | Extremely high |
| More than 100 push comments but neutral sentiment | Low |

---

## Layer 4: Taiwan Public Opinion Context Reference

Taiwan's media ecosystem has several local characteristics that affect how monitoring results should be interpreted:

### Media Political Leanings

Mainstream Taiwanese media have clear political positions, and **the same story will have different headlines and angles in different outlets**, which affects sentiment analysis accuracy:

| Outlet | General leaning | Monitoring notes |
|------|---------|------------|
| 三立新聞 (SET News) | Pan-Green / localist | If the brand touches on cross-strait issues, the coverage angle will carry a stance |
| 中時電子報 (China Times) | Pan-Blue / pro-China | Same as above |
| ETtoday | Relatively neutral, traffic-driven | Sensational headlines, but achieves broad coverage |
| 報導者 (The Reporter) | Investigative journalism, no clear party line | Appearing in The Reporter usually means an in-depth negative investigation |

**Practical advice**: Sentiment analysis cannot rely on tools alone; manually confirm the direction of coverage within its political context.

### Holidays and Public Opinion Cycles

Taiwan has several public opinion peaks, and brand monitoring needs to prepare ahead of time:

| Period | Public opinion characteristics | Monitoring focus |
|------|---------|------------|
| 2 weeks before Lunar New Year | Peak of consumer goods discussion | Gift reviews, price complaints |
| Around 228 (Feb 28 Peace Memorial Day) and Qingming (Tomb Sweeping Day) | Politically sensitive period | Any political stance by a brand will be amplified |
| Singles' Day (11.11), Black Friday | Peak of e-commerce discussion | Dense bursts of negative reviews on logistics and customer service |
| 3 months before elections | Politically sensitive overall | Avoid brands taking sides on any issue |
| Typhoon season (July-September) | Sensitive public mood around daily life | If the brand has a service outage, have a real-time statement ready |

---

## Crisis Detection: Patterns Specific to Taiwan

### Pattern 1: The PTT-to-ETtoday Chain

**Timeline** (typical case):
```
T+0h : A negative post appears on the PTT Gossiping board
T+2h : Push comments exceed 100
T+4h : A reporter at ETtoday or SET sees it and publishes a news story
T+6h : LINE TODAY sends a push notification, reaching 3-5 million users
T+8h : Secondary spread on Facebook fan pages and groups
T+24h : Other outlets follow with coverage
```

**Trigger condition**: The PR lead must be informed by T+2h to have a chance of preparing a statement before T+4h.

### Pattern 2: Dcard Sentiment Explosion (consumer brands)

The viral spread mechanism for negative Dcard posts differs from PTT:

```
Negative Dcard post → shared as a screenshot on IG Stories → reposted by accounts with large followings
→ Secondary spread in Facebook groups (such as the 「靠北XX」 "complaint" type of group)
→ Mainstream media cover it with an "netizens furious" angle
```

**Key monitoring point**: Besides Dcard itself, monitor the 「靠北」-type groups on FB (nearly every industry has a corresponding consumer complaint group).

### Pattern 3: KOL Ignition

A single negative review video from a Taiwanese YouTube tech KOL (such as JOEMAN, 陳寗, 3C 達人) can:
- Generate 200,000 to 1,000,000 views
- Drive follow-up discussion on PTT/Dcard
- Be cited by media as "the review community's reaction"

**Monitoring action**: Subscribe to new video notifications from major KOL channels; do not rely on keyword crawlers alone.

---

## Competitor Monitoring: Taiwan Execution Details

Per the IRON LAW in SKILL.md, competitor monitoring must have triggered actions. The specific trigger settings for the Taiwan context are below.

### Competitor Monitoring Trigger Table (Taiwan Edition)

| Trigger condition | Detection method | Triggered action |
|---------|---------|---------|
| A competitor has a post with 100+ push comments on the PTT Gossiping board | Daily manual scan | Notify the marketing lead within 24 hours and assess whether a response is needed |
| A competitor launches a new product (appearing in tech media) | Google Alerts: "{competitor} 新品" (new product) | Deliver a competitor analysis summary within 24 hours |
| A negative event breaks out for a competitor | OpView sentiment anomaly alert | Record the time point (it may become a market opportunity), and be careful not to take advantage of their misfortune |
| A competitor's KOL collaboration video goes live | Subscribe to the KOLs the competitor often works with | Assess whether we need the same KOL placement |

---

## Quantitative Report Template (Taiwan Edition)

For the Taiwan market, add the following fields on top of the standard report in SKILL.md:

```markdown
## 台灣平台分布 (Taiwan Platform Distribution)

| Platform | Mentions | Share | Sentiment score |
|------|-------|-----|---------|
| PTT | {N} | {%} | {-1~+1} |
| Dcard | {N} | {%} | {-1~+1} |
| Facebook | {N} | {%} | {-1~+1} |
| News media | {N} | {%} | {-1~+1} |
| YouTube | {N} | {%} | {-1~+1} |
| Other forums | {N} | {%} | — |

## PTT 細節 (PTT Details)
- Gossiping board post count: {N}; highest-push post: {title} ({push count} pushes)
- Stock board mentions: {N} (if a listed company)
- Post with the highest sentiment score this week: {title} ({score})
- Post with the lowest sentiment score this week: {title} ({score})

## 高影響力個人 (High-Influence Individuals)
| Account/channel | Platform | How mentioned | Followers/subscribers | Sentiment |
|---------|-----|---------|-----------|-----|
| {name} | {platform} | {summary} | {N} | +/0/- |
```

---

## Tool Selection Decision Tree

```
Is the Taiwan market important to the brand?
└─ Yes
   ├─ Monthly budget < NT$5,000?
   │   └─ Yes → Google Alerts + manual PTT/Dcard monitoring SOP
   │
   ├─ Monthly budget NT$5,000~30,000?
   │   └─ Yes → OpView (required) + Google Alerts
   │
   └─ Monthly budget > NT$30,000?
       └─ Yes → Meltwater/Talkwalker (news) + OpView (forums)
              + daily manual PTT scan (tools cannot fully replace it)

Does the brand belong to any of these categories?
├─ Gaming/ACG → must manually monitor Bahamut
├─ 3C/automotive → must manually monitor Mobile01
├─ Young consumer goods → Dcard first
└─ Other → PTT Gossiping board first
```
