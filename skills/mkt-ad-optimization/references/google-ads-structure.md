# Google Ads Account Structure

Account structure directly affects how efficiently the algorithm learns, how readable your reports are, and how granular your optimization actions can be. A structural mistake is often the root cause of "the ads don't work", rather than bidding or creative issues.

---

## Three-Layer Architecture

```
Account
└── Campaign (budget, goal, network, geography)
    └── Ad Group (theme, audience, bid)
        └── Ad (copy, creative, final URL)
                + Keywords / Audiences
```

Each layer controls only its own variables:

| Layer | What it controls | What not to do at this layer |
|------|---------|----------------|
| Campaign | Daily budget, bidding strategy, ad network, geography, device adjustments | Don't mix multiple business goals in one campaign |
| Ad Group | Keyword theme clusters, audiences, ad group bid cap | Don't put more than 20 keywords in one |
| Ad | Headlines, descriptions, final URL | Don't let the ad's promise diverge from the landing page |

---

## Choosing a Campaign Type

| Scenario | Campaign type | Notes |
|------|--------------|------|
| Users actively searching for a product/service | Search | Highest conversion intent in Taiwan |
| Visual products, remarketing | Display | Low CPC but weak intent |
| Video brand exposure | Video (YouTube) | Used for the top of the funnel |
| Fully automated, with enough conversion data | Performance Max | Needs 50+ conversions/month to be effective |
| Driving traffic to physical stores | Local | Requires a Google Business Profile |

> **Do not** mix Search and Display in the same campaign (the "Search Network with Display Select" option). Budget will flow to Display, and your reports won't show it clearly.

---

## Search Campaign Structure Principles

### SKAG vs STAG vs Theme Groups

There are three mainstream structures, each suited to different situations:

| Structure | Definition | Pros | Cons |
|------|------|------|------|
| **SKAG** (Single Keyword Ad Group) | Each ad group has only 1 keyword | Most precise bidding, QS is easy to optimize | Extremely high management overhead; smart bidding data gets fragmented |
| **STAG** (Single Theme Ad Group) | Each ad group has 5-15 semantically related keywords | Conversion data is concentrated; smart bidding performs better | Bid granularity is coarser |
| **Theme groups** | Grouped by product/service line, 15-20 keywords per group | Suits small and mid-sized accounts; data stays concentrated | Hard to optimize high-value keywords individually |

**Recommendation since 2024**: Use STAG. Google Smart Bidding needs enough ad-group-level conversion data, and SKAG's conversion signals are too sparse for the algorithm to learn effectively.

### Real Grouping Example (Gym Membership Acquisition)

```
Campaign: Search - 健身房招生 (Target CPA: NT$500)
│
├── Ad Group: 健身房 品牌詞
│   Keywords: [健身工廠], [world gym], [健身房 推薦]
│   Bid: +50% (brand intent)
│
├── Ad Group: 個人訓練
│   Keywords: [私人教練], [個人教練 費用], [PT 課程]
│   Bid: base
│
├── Ad Group: 地區 + 健身
│   Keywords: [信義區健身房], [台北 健身], [內湖 gym]
│   Bid: base (location modifier if needed)
│
└── Ad Group: 課程/方案
    Keywords: [健身月票], [健身房 費用], [gym 辦卡]
    Bid: -20% (higher funnel)
```

---

## Keyword Match Types

| Match type | Syntax | Trigger logic | When to use |
|---------|------|---------|---------|
| Broad match | `關鍵字` | Related searches (including synonyms and misspellings) | Paired with Smart Bidding to discover new search terms |
| Phrase match | `"關鍵字"` | Searches that contain this phrase | Balances coverage and control |
| Exact match | `[關鍵字]` | Searches that are nearly identical | High-value, high-cost keywords |

**Layered strategy in practice**:

```
High bid, exact match   [私人教練 台北]        → highest intent, no wasted budget
Mid bid, phrase match   "個人訓練"             → captures long-tail variants
Low bid, broad match    健身教練               → paired with Smart Bidding for discovery
```

Broad match + Target CPA/ROAS is Google's current officially recommended default combination, but **only if the account has enough conversion data** (30+ per month recommended). New accounts and new campaigns should start with phrase match.

---

## Negative Keywords

Negative keywords are the highest-ROI optimization action in a Search Campaign. Review the search terms report once a week.

### Account Level vs Campaign Level vs Ad Group Level

| Level | Purpose | Example |
|------|------|------|
| Account-level negative list | Terms you never want to trigger (saves setting them up in every campaign) | `免費`, `破解`, `二手` |
| Campaign level | Terms outside this campaign's theme | In the "個人訓練" campaign, add `健身器材 購買` as a negative |
| Ad Group level | Prevents ad groups from competing for each other's traffic | In the location-terms ad group, add brand terms as negatives (brand terms have their own dedicated ad group) |

### Negative Terms to Add Right Away (Common to Fitness/Service Businesses)

```
免費
試用
ptt
dcard
評價
缺點
薪水
徵才
職缺
工讀
```

### Preventing Ad Groups from Competing for Traffic (Cross-Group Negatives)

When one campaign has multiple ad groups, Google may assign the same search term to the "wrong" ad group. The fix:

```
Ad Group A: 個人訓練
  Negative: [健身月票], [辦卡]

Ad Group B: 健身月票
  Negative: [個人訓練], [私人教練]
```

This way each search term maps only to the semantically closest ad group.

---

## How Quality Score Relates to Account Structure

Quality Score (QS) is made up of three factors:

```
QS (1-10) = f(expected CTR, ad relevance, landing page experience)
```

Structure directly affects the "ad relevance" component: the more focused the keyword theme within an ad group, the easier it is for the ad copy to include the keywords, and the higher the QS.

**How QS affects bidding**:

```
Actual CPC = next-ranked bid / your QS × (next-ranked QS / your bid)
           ≈ competitor ad rank / your QS + NT$0.01
```

**Worked numbers**:

| Advertiser | Bid | QS | Ad Rank | Actual CPC |
|-------|------|----|---------|---------|
| You | NT$10 | 8 | 80 | ~NT$3.75 |
| Competitor A | NT$15 | 4 | 60 | ~NT$10.01 |
| Competitor B | NT$8 | 6 | 48 | — |

Your bid is 33% lower than Competitor A's, but because your QS is twice as high, your ad ranks higher and your CPC is lower.

**Structural ways to raise QS**:

1. Tighten ad group themes (each group contains only semantically related keywords)
2. Include the target keyword in the ad copy's headline fields
3. Match the landing page URL to the ad's theme (`/personal-training` should not point to the homepage)

---

## Responsive Search Ads (RSA) Structure

We recommend 1 RSA per ad group (Google has stopped allowing new Expanded Text Ads).

```
RSA structure:
  - Up to 15 headlines (each ≤ 30 characters)
  - Up to 4 descriptions (each ≤ 90 characters)
  - Google automatically tests combinations and serves the one with the highest CTR
```

**Using Pins**: If some copy must appear (brand name, legal disclaimer), use a Pin to fix it to a specific position. But too many Pins limit Google's ability to combine assets, so we recommend pinning no more than 2 headlines.

**Suggested allocation of the 15 headlines**:

| Type | Count | Example |
|------|------|------|
| Keyword insertion (contains the main keyword) | 3-4 | `台北個人訓練課程` |
| Benefit claims | 3-4 | `12週體態改造計畫` |
| Trust signals (Social Proof) | 2-3 | `已協助500位學員達標` |
| CTA | 2-3 | `免費體驗課 立即預約` |
| Differentiation | 2-3 | `教練皆有國際認證` |

---

## Campaign Budget Allocation Logic

### Principles for Allocating the Total Account Budget

Don't let all campaigns compete for the same budget pool. Allocate first by funnel position:

```
Suggested total budget allocation (e-commerce / service businesses):

Brand keyword campaign          10-15%  ← low CPA, protects the brand
High-intent search campaign     40-50%  ← core source of conversions
Competitor campaign             10-15%  ← optional, depends on competitive intensity
Remarketing campaign            15-20%  ← ROAS is usually highest
Display/YouTube                 10-15%  ← top of the funnel
```

### Order for Building a New Account

```
Week 1-2:   Brand-term campaign (low cost, fast conversions, quickly builds conversion data)
Week 2-4:   Core high-intent campaign (with manual CPC or Maximize Conversions)
Month 2:    Expand into remarketing (needs enough website traffic)
Month 2-3:  Switch to Smart Bidding (by now there is enough conversion data for the algorithm to learn)
Month 3+:   Competitor / Display / YouTube
```

---

## Smart Bidding Activation Thresholds

When data is insufficient, Smart Bidding performs worse than manual bidding.

| Bidding strategy | Recommended activation condition |
|---------|------------|
| Maximize Conversions | No specific threshold, but conversion tracking must be set up correctly |
| Target CPA | 30+ conversions per month in the same campaign (Google recommends 50+) |
| Target ROAS | 50+ conversions per month in the same campaign |
| Enhanced CPC | Can be used at any time, as a transition from manual to smart bidding |

**Learning Period**:

- After switching bidding strategy, there is a 7-14 day learning period
- CPA may rise 20-40% during the learning period, which is normal
- **Do not** adjust budgets or bid targets frequently during the learning period (changes of ±20% or more restart the learning period)
- To tell whether you've exited the learning period: check whether the Campaign status column shows "Learning"

---

## Common Structural Mistakes and Fixes

| Mistake | Symptom | Fix |
|------|------|---------|
| One campaign holds all keywords | Can't raise the budget for high-value keywords | Split campaigns by theme/funnel position |
| Ad Group has more than 20 keywords | Low QS, poor ad relevance | Regroup by semantics, 5-15 per group |
| Mixed Search + Display campaign | Muddy reports; budget gets drawn off by Display | Split into separate campaigns |
| Never added negative keywords | Lots of irrelevant clicks, high CPA | Review the search terms report weekly and add negatives regularly |
| New account goes straight to Target CPA | Algorithm has no data to learn from; CPA spirals out of control | Start with Maximize Conversions to build up data |
| All ads point to the homepage | Low QS, low CVR | Map each ad group to a landing page that matches its theme |
