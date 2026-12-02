# Example: SaaS HR Platform Evaluates Its Existing Business Model

## Scenario

**Company**: Workpio (Taiwan, founded 2022)  
**Product**: Cloud-based HR management SaaS; main features: attendance management, payroll calculation, e-signature approvals  
**Current state**:

- 320 customers, all small and mid-sized businesses (SMEs) in Taiwan with 50–500 employees
- ARR NT$18M, monthly churn 2.8% (industry average 1.5%)
- Main pricing: NT$299 per account per month, averaging 40 accounts per customer → NT$11,960 monthly revenue per customer
- Team of 15: 9 engineers, 3 sales, 3 customer support
- Monthly burn NT$2.1M, runway about 8 months

**The CEO's question**: "We can't keep our customers, and the high churn is about to kill us. I want to know what is wrong with our current business model, and whether we should pivot to a marketplace model (letting consultants and accountants take on work through the platform)."

---

## Analysis

### Step 1: Fill in the nine building blocks of the current business model

Write out the current state clearly first, then discuss the pivot.

| Building block | Current state |
|------|----------|
| **Customer Segments** | Taiwanese SMEs (50–500 employees), 1–3 HR staff, limited IT capability, make purchasing decisions on their own |
| **Value Propositions** | Replace Excel payroll sheets and attendance punch clocks; automatic payroll calculation compliant with the Labor Standards Act; electronic approvals reduce paperwork |
| **Channels** | Google Ads (40%), outbound sales calls (35%), word-of-mouth referrals (25%); 14-day free trial → paid conversion |
| **Customer Relationships** | Self-service documentation plus email tickets; no dedicated customer success; new customer onboarding relies entirely on YouTube tutorial videos |
| **Revenue Streams** | Monthly subscription of NT$299 per account; minimum of 20 accounts; one-time onboarding fee of NT$5,000 (often waived to close deals) |
| **Key Resources** | AWS cloud infrastructure; Labor Standards Act regulatory database; 9-person engineering team; customer attendance and payroll data |
| **Key Activities** | Product development and maintenance; syncing labor law updates; sales development; handling support tickets |
| **Key Partnerships** | AWS (IaaS); Ministry of Finance e-invoice integration; no other substantive partners |
| **Cost Structure** | Personnel NT$1.6M (76%); marketing NT$250K (12%); AWS NT$120K (6%); other NT$130K; total NT$2.1M/month |

---

### Step 2: Consistency check

| Link | Consistent? | Notes |
|------|--------|------|
| Value Prop ↔ Segments | ✓ | SMEs genuinely struggle with Excel payroll and punch clocks; an NPS of +42 confirms the value proposition fits |
| Channels ↔ Segments | ⚠️ | Google Ads can reach them, but HR buyers rely on peer recommendations, and word-of-mouth at only 25% is low |
| Revenue ↔ Cost | ✗ | Monthly revenue NT$1.5M against monthly burn of NT$2.1M, a **loss of NT$600K per month**, which is unsustainable |
| Customer Relationships ↔ Churn | ✗ | **The root of the 2.8% monthly churn is here**: no customer success and no onboarding support, so customers are left to fend for themselves |
| Key Activities ↔ Value Prop | ⚠️ | 60% of tickets are "hard to use" rather than "regulatory questions", which points to failed onboarding rather than product defects |

**Core diagnosis**: The problem is not the market or the product direction, but that **Customer Relationships is completely hollow**. Customers fail at onboarding → never feel the value → churn in months 3–6.

---

### Step 3: Highest-risk assumptions

| Building block | Assumption | Risk level |
|------|------|----------|
| Customer Relationships | "Customers will get started on their own by watching YouTube" | 🔴 Already refuted by the 2.8% churn rate |
| Revenue Streams | "Waiving the onboarding fee helps close more deals" | 🔴 Removes customers' incentive to onboard seriously |
| Key Partnerships | "Our own channels alone are enough" | 🟡 Without referrals from accountants and consultants, CAC stays high |
| Value Propositions | "Compliant calculation is the main value" | 🟢 Confirmed by customer surveys, low risk |

---

### Step 4: Evaluating the marketplace pivot (multi-sided platform comparison)

The CEO wants to add a "marketplace for consultants and accountants to take on work." Uber has two sides, drivers and riders; this marketplace would have two sides, businesses and consultants, and each needs its own BMC:

| Building block | Existing SaaS (business side) | New marketplace (consultant side) |
|------|-------------------|------------------|
| **Customer Segments** | SME HR teams | Independent payroll consultants, accounting firms |
| **Value Propositions** | Automation that saves time and ensures compliance | Consultants: a steady source of work; businesses: a one-stop "software + people" service |
| **Revenue Streams** | Monthly subscription | + matching commission of 8–15%; consultant-side monthly fee of NT$499 |
| **Key Activities** | Product development, regulatory updates | + consultant vetting, review system, dispute handling |
| **Cost Structure** | Mostly personnel | + building trust mechanisms (background checks, insurance, complaint handling) |

**The marketplace cold-start problem**: Few consultants → businesses don't come; few businesses → consultants don't stay. Reaching critical mass on both sides typically takes 12–18 months, and Workpio has only 8 months of runway left, so **the timing doesn't work**.

---

## Result

### Business Model Canvas: Workpio

| Building block | Description |
|------|------|
| **Customer Segments** | Taiwanese SMEs (50–500 employees), with HR staff driving purchasing |
| **Value Propositions** | Payroll calculation automatically compliant with the Labor Standards Act; replaces paper punch cards and Excel; e-signature approval workflow |
| **Channels** | Google Ads, sales calls, word-of-mouth referrals; 14-day trial conversion funnel |
| **Customer Relationships** | Purely self-service (documentation + YouTube + email tickets) — **the root problem** |
| **Revenue Streams** | NT$299/account/month, minimum 20 accounts; ARR NT$18M; onboarding fee often waived |
| **Key Resources** | Engineering team, Labor Standards Act database, customer payroll and attendance data |
| **Key Activities** | Product development, syncing regulatory updates, sales development, support tickets |
| **Key Partnerships** | AWS, Ministry of Finance e-invoice (thin partner ecosystem) |
| **Cost Structure** | Personnel 76%, marketing 12%, infrastructure 6%; monthly burn NT$2.1M |

### Consistency check

| Link | Consistent? | Notes |
|------|--------|------|
| Value Prop ↔ Segments | ✓ | Pain points align, confirmed by NPS +42 |
| Channels ↔ Segments | ⚠️ | Need to strengthen channel partners (accountant and consultant referrals) |
| Revenue ↔ Cost | ✗ | Monthly loss of NT$600K; need to raise ARPU or lower CAC |
| Customer Relationships ↔ Churn | ✗ | No customer success → 2.8% churn, an existential threat |

### Highest-risk assumptions

1. **Customer Relationships**: Assuming self-service onboarding works → the 2.8% churn has already refuted it; fix immediately
2. **Revenue Streams**: Onboarding fee waived → removes the incentive to onboard properly, effectively subsidizing customers who don't onboard seriously
3. **Key Partnerships**: No channel partners → high CAC and a thin source of word-of-mouth

### Recommendation: Stabilize first, pivot later

**Do not pivot to a marketplace now** (8 months of runway against a 12–18 month cold start; the timing doesn't fit).

Fix churn first (90-day plan):

| Action | Building block changed | Expected impact |
|------|----------|----------|
| Assign a customer success contact for the first 30 days, with phone onboarding | Customer Relationships | Churn drops to 1.5%, retaining ~NT$400K more per month |
| Reinstate the onboarding fee at NT$8,000 (includes 4 hours of go-live coaching) | Revenue Streams | Raises ARPU and ensures customers onboard seriously |
| Negotiate referral commissions with 3 payroll consulting firms (20% in the first year) | Key Partnerships | Lowers CAC and adds a word-of-mouth source |

Once churn is below 1.5% and runway has extended to 18 months, use the full BMC to evaluate the feasibility of a marketplace pivot.

---

That is the complete content of `sample_scenario.md`. Please confirm whether you want me to write this file directly to `ops-business-model-canvas/examples/sample_scenario.md`.
