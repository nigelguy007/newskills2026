以下是 `biz-bsc/examples/sample_scenario.md` 的內容：

```markdown
# Example: Building a Balanced Scorecard for a Taiwanese B2B SaaS Company

## Scenario

**Company:** Flowmix (a Taiwanese startup, B2B workflow automation SaaS)
**Size:** 45 people, ARR of about NT$28M, main customers are mid-sized manufacturers and logistics companies
**Asked by:** Co-founder and COO

> "We have a pile of KPIs right now, but it feels like every department is running its own race. Sales is chasing new-customer counts, Product is chasing feature release speed, and Support is chasing ticket close rate. At the end of the quarter everyone hits their numbers, but ARR hasn't grown and NRR is falling. I want to use a BSC to tie these metrics together, but I don't know where to start."

Additional background:
- Strategic direction: "Drive growth through product stickiness" (Product-Led Growth)
- Over the last 2 quarters NRR dropped from 108% to 97%, mainly because mid-sized customers convert at a low rate after the trial period
- The product has a high bug-report rate, the engineering team lacks data tooling, and redesigns are driven by gut feeling
- The employee satisfaction survey shows engineers feel they "don't know which features users are actually using"

---

## Analysis

### Step 1: Confirm the strategy statement

Based on the COO's description, the strategy statement is set as:

> **"Drive ARR growth through product-experience stickiness, with the core being to reduce trial-conversion churn."**

This is not a "cast a wide net for new customers" strategy. It is a "get existing and new customers to stay, use the product more deeply, and upsell them" strategy. The BSC should therefore center on the **Customer and Internal Process** perspectives, and the core investment in L&G is product analytics capability.

---

### Step 2: Define objectives for each perspective

#### Financial (lagging indicators)
The COO says ARR hasn't grown and NRR is falling. The financial objectives are locked on:
- Raise NRR (expansion from existing customers > churn)
- Raise ARR (healthy growth is only possible once NRR has stabilized)

#### Customer (leading indicators for Financial)
The direct cause of the NRR decline is low trial conversion. Customer-perspective objectives:
- Raise the trial-to-paid conversion rate
- Raise core-feature adoption depth (Feature Adoption)

#### Internal Process (leading indicators for customer experience)
Many product bugs, redesigns driven by gut feeling → process objectives:
- Shorten the bug-fix cycle
- Build a data-driven mechanism for prioritizing features

#### Learning & Growth (the foundation for all perspectives)
Engineers have no data tools and don't know which features users are using → capability objectives:
- Build product analytics capability (Amplitude)
- Introduce user-journey tracking

---

### Step 3: Strategy map (causal chain)

```
[L&G]      Engineering & product teams complete product analytics tool training
               ↓
[Internal]  Feature prioritization driven by user-behavior data; Bug P1 fix cycle shortened
               ↓
[Customer]  Core-feature adoption during trial rises; trial-to-paid conversion rises
               ↓
[Financial] NRR recovers to 108%+; ARR grows 30% YoY
```

**Logic check:**
- If engineers cannot see user behavior (an L&G gap), they cannot fix the right bugs or prioritize the right features (an Internal gap)
- If the feature experience is poor and bugs are many (an Internal gap), trial customers will not convert to paid (a Customer gap)
- If conversion is low and existing customers churn (a Customer gap), NRR and ARR will not grow (a Financial gap)

---

### Step 4: Fill in measures, targets, and initiatives for each objective

Note: every objective must have all three of **Measure + Target + Initiative**. None can be omitted.

---

## Result

# Balanced Scorecard: Flowmix

## Strategy Statement
Drive ARR growth through product-experience stickiness, with the core being to reduce churn of trial-period customers and raise feature adoption depth.

## Strategy Map

```
[L&G] Product analytics training → user-journey tracking goes live
    ↓
[Internal] Bug P1 fix cycle shortened → feature prioritization made data-driven
    ↓
[Customer] Core-feature adoption during trial rises → trial-to-paid conversion rises
    ↓
[Financial] NRR recovers → ARR grows 30% annually
```

## Scorecard

### Financial Perspective

| Objective | Measure | Target | Initiative |
|------|------|--------|---------|
| Increase customer expansion revenue | Net Revenue Retention (NRR) | ≥ 108% (by Q3 2026) | Customer success program + feature experience improvements |
| Increase annual recurring revenue | Annual Recurring Revenue (ARR) | NT$36M (end of 2026) | Conditional on NRR stabilizing first, then relaunch new-customer acquisition |

### Customer Perspective

| Objective | Measure | Target | Initiative |
|------|------|--------|---------|
| Raise trial-to-paid conversion | Trial-to-Paid Conversion Rate | From 31% to 48% (Q3 2026) | Automated check-ins on trial days 7/14/21 + onboarding flow optimization |
| Raise core-feature adoption depth | Core Feature Adoption Rate (share of accounts activating 3+ core features) | From 40% to 65% (Q3 2026) | In-app feature guidance + user-journey redesign |

### Internal Process Perspective

| Objective | Measure | Target | Initiative |
|------|------|--------|---------|
| Shorten the critical-bug fix cycle | P1 Bug Mean Time to Resolution (MTTR) | From 6 days to 2 days (Q2 2026) | Introduce bug triage SLA + on-call rotation |
| Data-driven feature prioritization | % of roadmap items backed by user-behavior data | From 15% to 80% (Q2 2026) | Institutionalize a biweekly product analytics review meeting |

### Learning & Growth Perspective

| Objective | Measure | Target | Initiative |
|------|------|--------|---------|
| Build product analytics capability | % of engineering + product staff who completed Amplitude training | 100% (end of Q1 2026) | 4-week internal bootcamp + 2 workshops with an external consultant |
| Build complete user-journey tracking | Key event (Events) instrumentation completion rate | 100% coverage of the 30 core events (end of Q1 2026) | Senior engineer leads the tracking plan, added to the sprint definition of done |

## Causal Chain Validation

**L&G → Internal:**
Only after the engineering and product teams complete Amplitude training and instrument the core events can they see where users drop off and which features go unadopted. Without this foundation, feature prioritization is based on gut feeling, and bug fixes have no visibility into their impact scope.

**Internal → Customer:**
Cutting P1 bug fixes from 6 days to 2 days directly reduces the share of trial customers who give up because of experience problems. Once feature prioritization is data-driven, the roadmap puts first the places where users actually get stuck, which is what lifts core-feature adoption.

**Customer → Financial:**
Trial-to-paid conversion rising from 31% to 48% directly adds new MRR. Core-feature adoption rising from 40% to 65% signals stronger customer stickiness and lower churn, which is the basis for NRR recovering from 97% to 108%+. The 30% ARR growth is the result of the whole causal chain connecting, not its starting point.

---

> **Recommended execution order:** Get L&G working first (Q1), then fix Internal (Q2); Customer metrics will only respond in Q2-Q3. Do not cut L&G investment because Financial metrics haven't moved in Q1. That is exactly how the causal chain is designed: lagging indicators are always the last to move.
```

請將上述內容寫入 `biz-bsc/examples/sample_scenario.md`。
