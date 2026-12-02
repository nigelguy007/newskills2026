# Example: Increasing the Annual Membership Upgrade Rate on an E-Commerce Platform

## Scenario

**Company**: "HaoMai" (好買網), a mid-sized Taiwanese e-commerce platform (B2C, focused on fresh groceries and daily necessities)

**Problem**: Product manager Lisa says:

> Our conversion rate from free members to annual members (NT$1,188/year) is only 4.2%, far below our competitors' 11%. We've tried discount coupons and EDM (email direct marketing), and neither worked well. Users say they "think it's fine, no rush to buy." The upgrade page already lists all the benefits, but people just don't click.

**Current upgrade page design**:
- Headline: "Upgrade to HaoMai PLUS and enjoy premium benefits"
- List: Free shipping / Birthday gift / Member discounts / Priority customer service
- Button: "Upgrade now NT$1,188/year"
- No default option, no trial, no social information

**Target behavior**: Get free members to click "Upgrade" and complete payment

---

## Analysis

### Step 1 — Locating the Decision Context

- **Decision-maker**: HaoMai free members (typically shop 1-3 times per month, average order NT$450)
- **Current behavior**: See the upgrade page, close it
- **Target behavior**: Complete the NT$1,188 annual fee payment
- **Key friction**: A one-time outlay of NT$1,188 feels like a "loss"; the benefits lie in the future and feel vague

---

### Step 2 — Bias Inventory

| Bias | How it shows up in this context | Strength |
|------|-------------------|------|
| **Loss aversion** | Paying NT$1,188 in one lump sum feels like "money going out" rather than "trading for benefits" | High |
| **Present bias** | Free shipping is only felt "on the next purchase," while NT$1,188 is charged "right now" | High |
| **Framing effect** | "Upgrade NT$1,188" is a cost frame; it should be changed to a gain frame or a loss frame | High |
| **Endowment effect** | Users have never "owned" PLUS benefits, so they have no sense of loss and no motivation to act | Medium |
| **Social proof** | The page has no information on "how many people are already PLUS members" | Medium |
| **Anchoring** | The first number on the page is NT$1,188, perceived as "expensive," with no frame of reference | Medium |

**Iron Law check**: These are not cases of "users being lazy"; they are predictable, systematic biases. Loss aversion plus present bias acting together are the main explanation for the 4.2% low conversion rate.

---

### Step 3 — Diagnosis of the Existing Choice Architecture

```
Problem 1: Cost framing
  "NT$1,188/year" is the largest font on the page → anchors on "what you pay"
  → Should change to "less than NT$3.3 per day" or "less than what you'd save on shipping"

Problem 2: No trial → the endowment effect cannot kick in
  Users have never "experienced" PLUS, so they cannot feel the fear of "losing" it
  → A trial period lets users "own" it first; leaving then becomes the loss

Problem 3: No reference point (anchoring error)
  The only number on the page is NT$1,188, so users cannot judge whether it is "worth it"
  → Add a personalized anchor: "You've paid NT$XXX in shipping over the past 3 months"

Problem 4: No social proof signal
  → Add "87,000+ PLUS members and counting"
```

---

### Step 4 — Nudge Design (EAST Framework)

#### Intervention Mix

| Intervention | EAST principle | Implementation | Estimated effect |
|---------|-----------|---------|---------|
| **30-day free trial (no auto-renewal by default; users must actively choose to upgrade)** | Easy + Endowment | Change the entry page to "Try PLUS free for 30 days"; send a reminder 3 days before the trial ends: "Your PLUS benefits end in 3 days" | Trial-to-paid conversion of about 25-40% (endowment effect) |
| **Personalized loss framing** | Attractive + Timely | After login, calculate dynamically: "You paid NT$780 in shipping over the past 90 days. PLUS costs only NT$1,188 for free shipping all year" | Triggers loss aversion, estimated CTR +30% |
| **Daily cost reframing** | Attractive | Change the headline to "NT$3.3 a day, never calculate shipping again" (removes the big-number effect) | Reduces present-bias resistance |
| **Social proof badge** | Social | "87,000 PLUS members in Taiwan, and 3 of your friends have joined" (if friend data is available) | Social proof is notably effective in Taiwan's collectivist culture |
| **Upgrade timing trigger** | Timely | At cart checkout, if shipping is ≥ NT$60, insert: "Shipping on this order is NT$60. It's free for PLUS members. Upgrade now and save it right back" | Best decision moment, lowest present bias |

---

### Step 5 — Test Plan

- **Control group**: Existing upgrade page (NT$1,188 front-and-center button, benefits list)
- **Treatment group A**: Personalized loss framing + daily cost reframing + social proof (no trial)
- **Treatment group B**: 30-day free trial entry (trial-to-paid flow)
- **Primary metric**: 90-day cumulative paid conversion rate (control baseline 4.2%)
- **Secondary metrics**: Trial start rate (group B), time spent on the upgrade page
- **Sample size**: ~4,800 free members per group to reach 80% power (α=0.05, MDE=2%)
- **Duration**: 45 days (to avoid seasonality effects)

---

## Result

```markdown
# Behavioral Analysis: HaoMai PLUS Membership Upgrade Rate

## Decision Context
- Decision-maker: HaoMai free members
- Choice: Whether to pay NT$1,188 to upgrade to an annual PLUS membership
- Current behavior: Leave after viewing the upgrade page, conversion rate 4.2%
- Desired behavior: Complete the annual payment, target conversion rate ≥ 9%

## Biases Identified
| Bias | How It Manifests | Impact |
|------|-----------------|--------|
| Loss aversion | Paying NT$1,188 in one lump sum feels like a loss, not an investment | H |
| Present bias | Free shipping is a future benefit, while payment is a present pain | H |
| Framing effect | The cost frame makes NT$1,188 look expensive | H |
| Endowment effect | Never owned PLUS, so no sense of loss and no motivation to act | M |
| Missing social proof | No signal of "how many people are already members" | M |
| Anchoring (wrong) | NT$1,188 is the only anchor, with no favorable comparison | M |

## Current Choice Architecture
The page makes NT$1,188 the visual focal point (cost anchoring), presents the benefits list as abstract advantages, and has no trial mechanism, no personalized data and no social proof signal. Loss aversion × present bias act together, so even a rational calculation ends in "I'll do it later."

## Proposed Nudges
| Nudge | EAST Principle | Expected Effect |
|-------|---------------|----------------|
| 30-day free trial (endowment effect trigger) | Easy | Estimated trial-to-paid rate of 25-40% |
| Personalized shipping-loss framing | Attractive + Timely | Upgrade page CTR estimated +25-35% |
| "NT$3.3 a day" reframing | Attractive | Reduces resistance to the big number |
| Real-time upgrade prompt at checkout | Timely | Intervenes at the point of lowest present bias |
| Social proof numbers | Social | Effective in Taiwan's collectivist culture |

## Testing Plan
- Control: Existing upgrade page (NT$1,188 button)
- Treatment A: Personalized loss framing + social proof (no trial)
- Treatment B: 30-day free trial entry
- Metric: 90-day cumulative paid conversion rate
- Sample size: ~4,800 per group (power 80%, α=0.05)
```

**Highest-leverage interventions, ranked** (if resources are limited, implement in this order):

1. **Real-time upgrade prompt at checkout** (Timely, low development cost, hits present bias at its weakest point)
2. **Personalized shipping-loss framing** (Attractive, requires backend calculation of each user's shipping history)
3. **30-day free trial** (strongest, but requires designing the exit flow so users don't feel tricked)

> **Ethical boundary check**: These nudges help users make decisions that serve their own interests (if quarterly shipping costs exceed NT$297, the annual fee pays for itself). The personalized data only presents the user's own spending records and is not manipulative. It meets the test: "If users knew this nudge existed, would they thank you?" ✓
