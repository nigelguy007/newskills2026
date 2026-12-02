# Example: Customer Journey Optimization for a SaaS Subscription Platform

## Scenario

**Company background:** CloudForm is a Taiwan-based B2B SaaS company offering expense reporting and invoice management tools for small and medium-sized businesses. The plan costs NT$990 per month, and it currently has 3,200 paying users.

**The product manager, Vivian, asks:**
> "Our Trial → Paid conversion rate is only 8%, while the industry average is 20-25%. I know we're losing a lot of people somewhere, but I'm not sure where. Can you lay out the whole flow so we can take a look?"

Vivian provided the following data:
- New Trial users per month: about 500
- Trial period: 14 days
- Trial → Paid conversion: 8% (about 40 people)
- 3-month retention after becoming a paying customer: 72%
- NPS: +18 (low)
- Most common support email subjects: "Invoice format is wrong", "PDF export failed", "I don't know how to add employee accounts"

---

## Analysis

### Step 1: Define the Persona

**Persona: Annie, 45, finance manager at a family-owned business**
- Handles the accounting for a manufacturing or trading company with 10-50 employees
- Goal: Reduce manual expense reporting work at month-end and make the accountant's monthly close go more smoothly
- Pain points: Unfamiliar with SaaS, worried that adoption will be a hassle and that data could get lost
- Habits: Google search, asking peers for recommendations, discussing in Line groups

> ⚠️ Note: CloudForm also has an IT-procurement Persona (the CFO of a tech startup) whose journey is completely different. This map applies only to Annie.

---

### Step 2: Touchpoints, Actions, Emotions, Pain Points, and Opportunities at Each Stage

**Data sources:** Hotjar session replays × 50 sessions, analysis of 3 months of support email tickets, and the Trial exit survey (n=180).

| Stage | Touchpoints | Actions | Emotion | Pain Points | Opportunities |
|-------|------|------|------|------|------|
| **Awareness** | Google search for "e-invoice management system"; peer recommendations in Line groups | Clicks the top three search results; screenshots them and sends them to her boss | 😊 Hopeful | SEO ranking is 4th, with competitors in positions 1-3; ad copy mentioning "API integration" scares Annie off | Change ad copy to "No IT needed, live in 10 minutes"; optimize the Line sharing copy |
| **Consideration** | Website homepage; features page; pricing page; YouTube | Reads the feature comparison table; looks for clues on "is this right for a company like mine?" | 😐 Hesitant | The features page is full of technical jargon; the pricing page has no guidance on "which plan fits how many employees"; no Chinese-language tutorial videos | Add an interactive quiz "Find the plan that fits you"; add social proof to the pricing page, "The most popular plan for companies with 5-50 people" |
| **Decision** | Trial sign-up page; credit card binding flow | Fills in the form; hesitates over whether to link a card | 😤 Stuck | Trial requires linking a credit card first (**the biggest friction point**): 62% of exit survey responses flag "not ready to link a card yet"; the page doesn't say "no charge during the trial" | Switch to a no-credit-card Trial; add a prominent note on the card page: "No charge before the 14 days are up, cancel anytime" |
| **Usage (Trial)** | Onboarding email; product UI; invoice creation flow | Tries creating the first invoice; tries adding employee accounts; exports a PDF | 😤 → 😐 | After one email on D+0, there is no guidance for 6 days; the "add employee" entry point is buried three levels deep in settings; PDF export has a compatibility bug in Chrome | Design behavior-triggered emails for D+1/D+3/D+7; move the "add employee" shortcut to the homepage; fix the PDF bug first |
| **Usage (after paying)** | Monthly close report; accountant sharing link; support mailbox | Runs the monthly close at month-end; sends it to the external accountant | 😊 Smooth | Almost nobody knows about the accountant "read-only sharing link" feature (the 2nd most frequent support ticket); the monthly close report format doesn't match the accounting firm's Excel | Push a "Monthly Close Checklist" notification at D-3 before month-end; improve feature discovery |
| **Advocacy** | Line groups; Google reviews; word of mouth among peers | (Mostly silent) | 😐 Neutral | NPS is +18, the experience is "okay" rather than "great"; there is no referral incentive; the referral mechanism is hidden on a deep page | Launch "Refer a company, get one month free"; automatically trigger a referral invitation within 24 hours for users who score NPS 9-10 |

---

### Step 3: Identify the Moments of Truth

1. **Trial credit card binding (Decision stage)**
   - 62% of drop-off is concentrated here (exit survey data)
   - Competitors KIPO and EZflow both already offer no-card Trials
   - Removing this friction is the single highest-ROI change

2. **Sending the first invoice by D+3 (early Trial Usage)**
   - Hotjar data: among users who completed their first invoice by D+3, the Trial → Paid conversion rate is 31%; among those who didn't, it is only 2%
   - This is the **Activation Moment**, and the whole Onboarding should be built around the goal of "getting Annie to send her first invoice by D+3"

3. **The first month-end close completed smoothly (Usage after paying)**
   - The churn behind the 72% 3-month retention is concentrated at the end of the first month
   - The monthly close is the "moment the product's value is delivered". If it doesn't go smoothly, the customer churns right away

---

### Step 4: Prioritize Improvements

| Priority | Stage | Improvement | Expected Impact | Difficulty |
|--------|-------|----------|----------|----------|
| P1 | Decision | Remove the Trial credit card requirement | Trial starts estimated +40% (based on competitor reference) | Medium (engineering + billing process) |
| P2 | Usage Trial | Fix the PDF export Chrome bug | Reduces related tickets by 30%; directly affects Activation | Low (known bug, engineering estimates 2 weeks) |
| P3 | Usage Trial | D+1/D+3/D+7 behavior-triggered Onboarding Emails (goal: get users to send their first invoice) | Activation Rate estimated +15pp | Low (marketing automation, live in 2 weeks) |
| P4 | Usage (paid) | D-3 month-end "Monthly Close Checklist" push + accountant sharing link feature discovery | 3-month retention goal 72% → 80% | Low (in-app notification + email) |
| P5 | Advocacy | Referral program + automatic invitation for high NPS scores | Lower organic customer acquisition cost | Medium |

---

## Result

```markdown
# Customer Journey Map: CloudForm — B2B Expense Reporting SaaS

## Persona
- Name: Annie
- Profile: 45, finance manager at a manufacturing/trading company, in charge of accounting for a 10-50 person company
- Goal: Reduce manual expense reporting at month-end and make the monthly close go more smoothly

## Journey Map

| Stage | Touchpoints | Actions | Emotion | Pain Points | Opportunities |
|-------|------------|---------|---------|-------------|---------------|
| Awareness | Google search, Line group recommendations | Clicks search results, screenshots to boss | 😊 Hopeful | Ad copy contains technical jargon, ranked 4th | Change copy to "Live in 10 minutes, no IT needed" |
| Consideration | Website, pricing page, YouTube | Reads feature table, looks for a suitable plan | 😐 Hesitant | No guidance on "which plan fits how many employees" | Interactive quiz to guide plan selection |
| Decision | Trial sign-up, credit card binding | Fills in form, hesitates over linking a card | 😤 Stuck | Card required up front (62% drop off here) | Switch to a no-card Trial (P1) |
| Usage Trial | Onboarding email, product UI | Creates first invoice, adds employees, exports PDF | 😤 → 😐 | No guidance D+1~D+6; PDF Chrome bug | Behavior-triggered email sequence; fix bug (P2/P3) |
| Usage (paid) | Monthly close report, sharing link, support | Runs month-end close, sends to accountant | 😊 Smooth | Doesn't know about the sharing link; close format doesn't match Excel | D-3 Monthly Close Checklist push (P4) |
| Advocacy | Line groups, Google reviews | (Mostly silent) | 😐 Neutral | No referral incentive, NPS only +18 | Referral program + automatic NPS trigger (P5) |

## Moments of Truth
1. **Trial credit card binding** — 62% drop off here, the single biggest barrier to starting a Trial
2. **Sending the first invoice by D+3** — Activation Moment: 31% conversion for those who complete it, only 2% for those who don't
3. **First month-end close completed smoothly** — The moment the product's value is delivered, determining Month 1 retention

## Priority Improvements
1. Decision → Remove the Trial credit card requirement — Impact: High, Effort: Medium
2. Usage Trial → Fix the PDF Chrome compatibility bug — Impact: High, Effort: Low
3. Usage Trial → D+1/D+3/D+7 behavior-triggered Onboarding Emails — Impact: High, Effort: Low
4. Usage (paid) → D-3 month-end Monthly Close Checklist + feature discovery improvements — Impact: Medium, Effort: Low
5. Advocacy → Launch the referral program — Impact: Medium, Effort: Medium
```

**Conclusions for Vivian:**

The 8% Trial → Paid problem breaks down into three layers:

| Layer | Problem | Solution | Priority |
|------|------|------|--------|
| **Can't get in** | Credit card friction, low Trial start rate | No-card Trial | P1 |
| **Can't come alive** | Activation not completed by D+3 | Behavioral emails + bug fix | P2/P3 |
| **Stuck at the first month-end close** | Churn at month-end | Monthly Close Checklist | P4 |

P1 + P2 + P3 together take about 6 weeks of effort, and are expected to raise the Trial → Paid conversion rate from 8% to **15-18%**, equivalent to 35-50 additional paying users per month (roughly NT$34,000-49,000 in added monthly revenue).
```
