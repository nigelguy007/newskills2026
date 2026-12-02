# Example: SaaS Company ARR Growth Stall Diagnosis

## Scenario

**User question:**
"I'm the CEO of Futurepath (a Taiwanese B2B SaaS company that makes HR management software). Our ARR growth rate fell from 80% to 22% last year, and this month's MRR has barely grown at all. I know something is wrong, but I can't articulate it, and I don't know where to start fixing it. Help me sort it out."

**Background data (provided by the user):**
- ARR: NT$48M (end of 2025)
- Customers: 320 small and medium-sized businesses
- Average ACV: NT$150K
- Monthly churn rate: rose from 1.2% to 2.8% (over the past 6 months)
- New customer signings: dropped 40% in Q4 2025
- Main competitors: Workday (large enterprises), local startup HRex (entered the market in March 2024)

---

## Analysis

### Step 1 — Define the Problem

**Measurable problem statement:**
Futurepath's MRR growth has been close to stalled since 2025 Q3. New signings fell 40% and churn rose from 1.2% to 2.8%, bringing net new MRR to roughly 0. We need to find the root cause and propose a workable plan within 90 days.

---

### Step 2 — Issue Tree (MECE Decomposition)

```
ARR growth stall
├── A. New customer acquisition declining? (inflow)
│   ├── A1. Market demand itself shrinking?
│   │    └── Is the overall Taiwan SMB HR SaaS market slowing?
│   ├── A2. Problem in our acquisition funnel?
│   │    ├── A2a. Marketing funnel: lead volume declining?
│   │    └── A2b. Sales funnel: Lead→Close conversion rate declining?
│   └── A3. Competitors taking our prospects?
│        └── HRex, a new market entrant, undercutting on price?
└── B. Existing customer churn accelerating? (retention)
    ├── B1. Product problem: features lagging behind competitors?
    ├── B2. Service problem: customer success/support quality deteriorating?
    └── B3. Price problem: customers leaving due to cost cutting?
```

**MECE check:**
- Mutual exclusivity ✓ (inflow and retention do not overlap)
- Completeness ✓ (SMB SaaS ARR change = new customers × ACV − churned customers × ACV; all possible paths are covered)

---

### Step 3 — Prioritization (80/20)

| Branch | Priority | Rationale |
|--------|----------|-----------|
| B (rising churn) | 🔴 Highest | Churn rising from 1.2% to 2.8% means roughly NT$800K more MRR lost each month, a more direct impact than the decline in new signings |
| A3 (HRex competition) | 🟠 High | Timing matches (HRex entered in 2024 Q1, impact felt from Q3) |
| A2b (sales conversion) | 🟡 Medium | Lead volume unknown; a falling conversion rate may reflect a positioning problem |
| A1 (market shrinking) | 🟢 Low | Digital transformation in Taiwan is still growing, so market shrinkage is unlikely |

---

### Step 4 — Hypotheses

> **Main hypothesis:** The main cause of the ARR stall is that HRex, with its "free basic tier + low-priced upgrades" strategy, is eroding both Futurepath's new customer acquisition (A3) and existing customer retention (B), rather than any internal execution problem.

**Secondary hypothesis:** The customers churning are concentrated among small customers with ACV < NT$100K. These customers are the most price-sensitive, and are not leaving because of dissatisfaction with features.

---

### Step 5 — Gather Evidence

| Branch | Sub-hypothesis | Data | Conclusion |
|--------|----------------|------|------------|
| B — Churn cause | HRex is the main reason for churn | Exit survey: 68% of churned customers mentioned "switching to another system," and 52% of those named HRex | ✅ Confirmed |
| B — Churn distribution | Churn concentrated among small customers | Analysis: customers with < 50 employees have 4.1% churn; those with 50-200 employees have 1.4% | ✅ Confirmed |
| A3 — Competitive erosion | HRex is taking prospects | Sales CRM: in Q4, 23 lost deals recorded HRex as the reason, 58% of all lost deals | ✅ Confirmed |
| B1 — Product lag | Feature gap drives churn | Feature comparison: Futurepath is on par for attendance/payroll features; HRex has a better mobile app UI | ⚠️ Partial |
| B2 — Service quality | CS response time deteriorating | Ticket response time rose from 4hr → 11hr (CS team was not expanded as the customer base grew) | ⚠️ Secondary factor |
| B3 — Price alone | Customers cutting SaaS due to budget | Only 12% of churned customers mentioned "budget cuts" | ❌ Not the main cause |

**Hypothesis revision:** The main hypothesis is confirmed, and so is the secondary hypothesis. One additional finding: deteriorating CS service quality has accelerated the departure of small customers who were already wavering under competitive pressure.

---

### Step 6 — Synthesis

Three mutually reinforcing problems:
1. **HRex goes straight at Futurepath's sweet spot (SMBs under 50 employees) with low pricing + mobile UX**
2. **Small customers already have the lowest stickiness, and worsening CS service becomes the trigger for churn**
3. **Futurepath has no targeted "defensive product" or pricing strategy to respond to the new entrant**

---

## Result

# Structured Analysis: Futurepath ARR Growth Stall

## Problem Statement
Futurepath's net new monthly MRR has been close to zero since 2025 Q3: churn rate rose from 1.2% to 2.8% (mainly due to HRex competition), and new customer signings fell 40% in Q4. Without intervention, ARR will decline in 2026.

## Issue Tree
(See the full decomposition in Analysis Step 2)

## Hypothesis
HRex's free basic tier strategy is simultaneously eroding new customer acquisition and small existing customer retention; deteriorating CS service quality is an accelerator.

## Evidence
| Branch | Sub-hypothesis | Evidence | Conclusion |
|--------|----------------|----------|------------|
| Churn cause | HRex drives churn | 68% of churned customers mentioned switching systems; 52% named HRex | ✅ Confirmed |
| Churn distribution | Concentrated in small customers | < 50 employees churn 4.1% vs 50-200 employees 1.4% | ✅ Confirmed |
| Competitive erosion | HRex takes prospects | 58% of Q4 lost deals due to HRex | ✅ Confirmed |
| Service quality | CS response deteriorating | Ticket response 4hr → 11hr | ⚠️ Secondary cause |
| Price alone | Budget cuts | Only 12% of churned customers mentioned it | ❌ Rejected |

## Synthesis (Pyramid Structure)
**Recommendation:** Launch a free "Futurepath Lite" tier targeting companies with < 30 employees, and bring CS response time back under 4 hours within 60 days. These two actions can bring churn back below 1.5% within Q2 and rebuild the new customer funnel's defenses.

**Supporting Arguments:**
1. **Competitive defense takes priority over feature catch-up**: HRex's real weapon is "free entry," not features. If Futurepath spends 6 months catching up on the mobile app UI, HRex will have finished migrating customers. A free tier can intercept the competitor at the customer's decision point.
2. **Small customers (< 50 employees) are both the bleeding point and the upgrade engine**: This segment has 4.1% churn but accounts for 55% of new signings. Stabilizing this tier is what creates a Land & Expand upgrade path, the foundation of long-term ARR growth.
3. **CS is the stop-the-bleeding point that can be fixed immediately**: Hiring 2 additional CS specialists (cost NT$1.2M/year) can intercept roughly NT$2M of MRR lost each month to service dissatisfaction. The ROI is clear and requires no product development cycle.

## Next Steps
1. **Week 1-2**: Hire 2 additional CS staff, set a 60-day target: response time ≤ 4hr
2. **Week 2-4**: Design the boundaries of the "Futurepath Lite" plan (feature caps, upgrade triggers)
3. **Month 2**: Launch the Lite plan, and simultaneously re-engage the Q4 lost-deals pipeline
4. **Month 3**: Review churn data; if churn in the < 50 employee segment has not dropped below 2%, begin restructuring the pricing packages
