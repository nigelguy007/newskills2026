# Meta Ads Creative Guidelines

## Creative Formats & Specs

| Format | Placement | Recommended Size | Aspect Ratio | Max File Size | Notes |
|--------|-----------|-----------------|--------------|---------------|-------|
| Single Image | Feed, Stories, Reels | 1080×1080 / 1080×1920 | 1:1 / 9:16 | 30 MB | JPG or PNG |
| Single Video | Feed | 1080×1080 | 1:1 | 4 GB | MP4, 15s–3min |
| Stories Video | Stories | 1080×1920 | 9:16 | 4 GB | MP4, ≤15s for full-screen |
| Reels | Reels | 1080×1920 | 9:16 | 4 GB | MP4, ≤60s |
| Carousel | Feed | 1080×1080 per card | 1:1 | 30 MB per card | 2–10 cards |
| Collection | Feed | Cover: 1200×628 | 1.91:1 | — | Requires catalog |

**Safe zone rule**: Keep text and key visuals in the center 80% of the frame. Stories and Reels crop top/bottom on some devices — anything within 250px of edges may be hidden.

---

## The 3-Second Hook Rule

Meta research shows users decide whether to stay or scroll away in under 3 seconds. The first 3 seconds of an ad must deliver:

1. **Visual impact**: motion, high-contrast color, or a human face (eye contact works especially well)
2. **A spark of the problem**: name the audience's pain point or desire in the captions or voiceover
3. **Brand recognition**: the logo or product appears within 3 seconds (don't save it for the end of the video)

**What not to do**: Don't put a logo animation or brand intro in the first 3 seconds. That is old-school brand-advertising thinking — on Meta it amounts to wasted budget.

---

## Text Overlay Rules

Meta has removed the hard "20% text rule", but the algorithm still penalizes images with too much text.

**Practical principles**:
- Text in an image ≤ 20% of the image area (judged visually)
- Ad copy (Primary Text): the first 125 characters matter most; anything beyond that only shows after tapping "more"
- Headline: within 27 characters, anything longer is truncated
- Description: 27 characters, shown only on some placements

```
Recommended Primary Text structure:
[Pain point / situation] (1 sentence) → [Solution / product] (1 sentence) → [Social proof / number] (1 sentence) → [CTA] (1 sentence)

Example:
85% of office workers in Taiwan suffer from neck and shoulder pain.
The WorkFit ergonomic chair uses an adaptive lumbar support system, so long hours of sitting are no longer torture.
12,000+ users have already said goodbye to neck and shoulder problems.
👉 Free trial sit for a limited time → [Learn More]
```

---

## Creative Type Decision Tree

```
What is your goal?
│
├─ Direct conversion (purchase / form fill)
│   ├─ Visual product (apparel / food / home goods) → Carousel or Collection
│   ├─ Product needs a feature demo → Video (show the usage flow, 15-30 seconds)
│   └─ Service / B2B → Single Image + strong copy
│
├─ Retargeting (visited the website / added to cart)
│   ├─ E-commerce → Dynamic Product Ads (DPA, automatically pulls items from the cart)
│   └─ Services → Carousel (show different plans / reviews)
│
└─ Brand awareness
    ├─ Ample budget → Reels/Video (a complete story)
    └─ Limited budget → Single Image (strong visual, high frequency)
```

---

## Video Creative Structure Framework (15-30 seconds)

| Time Segment | Content | Purpose |
|---------|------|------|
| 0-3s | Visual hook + pain point | Stop the scroll |
| 3-8s | Solution demo (product in use) | Build interest |
| 8-20s | Social proof (numbers / reviews) or points of differentiation | Remove doubts |
| 20-30s | Clear CTA + offer | Drive action |

**Captions are essential**: Meta plays video muted by default, and 85% of users don't turn the sound on. No captions = losing 85% of your audience.

**Don't open with a fade-in**: Cut straight into the action. A fade-in does nothing in a muted, static Feed.

---

## Carousel Best Practices

Carousel suits two strategies:

### Strategy A: Continuous Story (boosts completion rate)
Each card sets up the next one, pushing users to swipe right:
```
Card 1: "Do you know how much time you lose every day?" (problem)
Card 2: "The average worker wastes 2.3 hours a day on inefficient tasks" (number)
Card 3: "The reason is this..." (analysis)
Card 4: "TaskFlow solves it" (solution)
Card 5: "Limited-time plan →" (CTA)
```

### Strategy B: Product Showcase (e-commerce)
Each card is a separate product, and the last card shows the brand page or an offer:
- Put the best-selling / highest-ROAS products on the first 2 cards
- Give each card its own Landing Page URL
- Use a consistent headline format: `{Product name} — NT${price}`

---

## A/B Test Execution Standards

**Single-variable principle**: Test only one element at a time. If you change the image and the copy together, you won't know which one made the difference.

### Testing Priority (ordered by impact)

1. **Visual Hook** (the image / the first 3 seconds of video) — biggest impact, test this first
2. **Offer** (promotion / CTA) — affects conversion rate
3. **Primary Text structure** (pain point first vs. solution first)
4. **Headline**

### Statistical Significance Thresholds

Don't pick winners by gut feeling. Use the following rules:

```
Minimum sample (per variant):
- Impression test (CTR): 2,000 impressions each
- Click test (CVR): 200 clicks each
- Conversion test (CPA): 50 conversions each

Confidence level: declare a winner only at ≥ 95% (p < 0.05)
```

**Practical calculation**:

If group A has CTR = 2.1% (n=5,000) and group B has CTR = 2.8% (n=5,000)

The gap = 0.7%, relative lift = 33%

Verify with a Chi-square test or an [online A/B calculator](計算工具). Don't rely on "it feels like a big difference."

---

## Creative Fatigue Diagnosis and Handling

**Fatigue signals** (check weekly):

| Metric Change | Assessment |
|---------|------|
| CTR down > 30% (vs. prior 7-day average) | Fatigue warning |
| Frequency > 3.5 (cold audience) | Fatigue confirmed |
| CPM rising and CTR falling at the same time | Severe fatigue, swap creative immediately |
| CPA up > 20% with budget unchanged | Rule out creative fatigue first, then look for other causes |

**Rule-of-thumb fatigue cycles**:
- Cold audience (acquisition): 2-4 weeks
- Retargeting (warm audience): 1-2 weeks (high contact frequency)
- Reels / short-form video: 7-14 days (the algorithm distributes fast, so creative burns out fast)

**Response process**:
```
Fatigue signal detected
│
├─ High Frequency but CTR still OK → Broaden the audience (increase audience size)
├─ CTR falling but CVR stable → Swap the image/video, keep the copy
├─ CVR falling but CTR stable → Swap the copy/Offer, keep the visual
└─ Everything falling → A brand-new creative set, with new angles / appeals
```

Don't just "reuse the old creative and tweak the colors." The algorithm recognizes similar creatives and applies the same distribution limits.

---

## Creative Strategy Adjustments After iOS ATT

After iOS 14.5, Meta's attribution window got shorter and some conversions can no longer be tracked. This directly affects:

- **Shrinking retargeting audiences**: Custom Audiences (website visitors) have dropped 30-60% in size
- **Slower algorithm learning**: Conversion data is incomplete, so the learning phase for Target CPA/ROAS takes longer

**Creative-level responses**:

1. **Increase the share of Broad-audience creative**: Strategies that depend on precise retargeting no longer work → use high-quality Broad creative and let the algorithm find people itself
2. **Strengthen trust signals within the ad**: With retargeting audiences shrinking, cold audiences see more of your ads → add social proof to the creative, such as review counts, media coverage, and certifications
3. **Prioritize video**: Video views can be tracked within the Meta platform (without relying on the iOS pixel), making it a reliable way to build warm audiences

---

## Dynamic Creative Optimization (DCO)

Meta's DCO feature automatically combines multiple creative elements and finds the best-performing combination.

**When it fits**:
- You have several creative directions and aren't sure which is best
- Audience size > 500,000 (if it's too small, each combination won't get enough traffic)
- Monthly budget > NT$30,000 (so the algorithm has enough data)

**DCO setup recommendations**:
```
Number of assets to upload:
- Images/videos: 3-5 (different visual directions, not small variations of the same image)
- Primary Text: 2-3 versions
- Headline: 2-3 versions
- CTA button: 1-2

Avoid:
- Uploading 10+ assets (each combination gets too little traffic)
- Using different angles of the same product for all images (not different enough to test)
```

---

## Special Creative Considerations for the Taiwan Market

**Language**: Mainly Traditional Chinese, but younger audiences (18-34) respond to English keywords mixed in (to keep it cool). Avoid Simplified Chinese characters; Taiwanese users are sensitive to them.

**Visual preferences**:
- The Taiwan market responds strongly to promotional appeals like "high value for money (高CP值)", "limited time", and "free shipping"
- B2B / high-ticket products: use a professional, clean style; overly playful design lowers trust
- Food / lifestyle: authenticity works better than over-retouched images (amateur feel > ad feel)

**LINE integration**: Taiwanese users are used to the LINE ecosystem. If an ad's Landing Page can send people to a LINE Official Account instead of a form, it often gets a higher inquiry conversion rate. In Meta ad creative you can say "Add us on LINE to inquire" directly.

**Holiday and festival scheduling**:
| Occasion | Prep Lead Time | Creative Adjustments |
|------|---------|---------|
| Double 11 (雙11) (11/11) | Launch new creative 2 weeks ahead | Countdown timer, biggest discounts |
| Mother's Day (母親節) (2nd Sunday of May) | 1.5 weeks ahead | Lead with emotional appeals |
| Before Lunar New Year (農曆年) | Start 3 weeks before the holiday | Gift-giving, stocking-up appeals |
| Back-to-school season (開學季) (late August) | 1 week ahead | Students / parents audiences |
