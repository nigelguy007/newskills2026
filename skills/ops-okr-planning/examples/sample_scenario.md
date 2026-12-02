Create the file directly:

```markdown
# Example: Taiwan HR SaaS — Q2 2026 OKR Planning

## Scenario

CloudHR is a Taiwanese B2B HR SaaS startup that provides payroll and HR management systems for small and mid-sized businesses. It has 45 employees and is in the late stage after its Series A.

The CEO comes with this problem:

> "In Q1 we signed 38 new customers, but we lost 14, and our NPS is only 22. Sales and Product each do their own thing. The board wants us to shift our focus to retention in Q2, but I don't know how to turn that into a goal everyone can understand. We used KPIs before, and every department had its own metrics, and nobody cared about anyone else's."

Existing KPIs (for reference only, not to be carried over directly):
- Sales: number of new contracts signed per month
- Product: feature release frequency
- Customer Support: average ticket response time

---

## Analysis

### Step 1 — Identify the strategic shift and set the company-level direction

The CEO's problem is fundamentally a direction problem, not a tooling problem. The shift from "acquisition first" to "retention first" has to be established at the company level first, and then each team translates it into its own OKRs.

**Company Q2 strategic focus**: Improve retention and expansion revenue from existing customers so that each customer's LTV grows.

---

### Step 2 — Set the company OKRs

**O1: Make CloudHR the HR system that Taiwanese SMB owners can't bear to replace**

| KR | Baseline (end of Q1) | Target (end of Q2) | Type |
|----|------------------|----------------|------|
| KR1: Monthly churn rate | 4.2% | ≤ 2.0% | lagging |
| KR2: NPS | 22 | 40 | lagging |
| KR3: Net Revenue Retention (NRR) | 88% | 100% | lagging |
| KR4: Share of new customers who complete the onboarding flow | 41% | 75% | **leading** |

KR4 is a leading indicator: onboarding completion typically leads retention at 90 days, which gives the team a way to course-correct mid-quarter instead of discovering the churn only at the end of Q2.

**O2: Give the whole company a shared view of which customers are at risk**

| KR | Baseline | Target |
|----|----------|--------|
| KR1: Customer Health Score dashboard goes live and is reviewed weekly with the whole company | None | Live by Q2W4 |
| KR2: Proactive outreach coverage of high-risk customers (Health Score < 50) | 0% | 100% (at least once a month) |
| KR3: Establish a baseline for CSM forecast accuracy | No record | Established by end of Q2, to be optimized in Q3 |

---

### Step 3 — Team OKR cascade

Once the company OKRs are set, each team translates the company goals into its own contribution within its own domain, rather than copying and pasting them.

#### Product team (supports company O1, O2)

**O1: Let new customers experience CloudHR's core value within 7 days**

| KR | Baseline | Target |
|----|----------|--------|
| KR1: New-customer time-to-first-value (completing the first payroll run) | Average 11 days | ≤ 5 days |
| KR2: Onboarding wizard completion rate | 41% | 75% |
| KR3: Number of tickets customers open on their own during onboarding | 6.3 per customer | ≤ 3 per customer |

**O2: Provide a customer health tool that everyone in the company can query on their own**

| KR | Target |
|----|--------|
| KR1: Health Score model defined and accepted by CS | Q2W3 |
| KR2: Dashboard integrated into internal tools, so CS and Sales can both query it on their own | Q2W5 |

#### Sales team (supports company O1)

**O1: Make our customers' success our best sales tool**

| KR | Baseline | Target |
|----|----------|--------|
| KR1: ARR generated from existing customers upgrading plans (upsell) | NT$0 | NT$800,000 |
| KR2: New contracts signed through customer referrals | 2 per quarter | 8 per quarter |
| KR3: Save rate for high-risk customers | No record | Establish a baseline |

> Sales deliberately has no new-contract target in Q2. If Sales also chases new customers, they will prioritize new signings and neglect upsell and retention, which runs against the company's strategic shift.

---

### Step 4 — Pitfall check

| Pitfall | CloudHR's specific situation | How it is handled |
|------|-------------------|---------|
| OKRs turn into a to-do list | "Launch the Health Score dashboard" is a task, not a KR | Change it to: after the dashboard goes live, outreach coverage of high-risk customers reaches 100% |
| Goals aren't ambitious enough | Is NPS 22→40 enough of a stretch? | The average NPS for Taiwanese B2B SaaS is roughly 28–32, so 40 is a significant stretch |
| OKRs tied to compensation | The old KPI system came with a Sales bonus | State explicitly: Q2 OKR scoring is separate from bonuses and is not linked to them |
| Writing team OKRs first and backfilling company OKRs | Departments used to work in silos | This time, company O1/O2 are confirmed first, and each team then proposes its contribution plan |

---

## Result

```markdown
# OKR Plan: CloudHR — Q2 2026 (2026-04-01 ～ 2026-06-30)

## Company Objectives

### O1: Make CloudHR the HR system that Taiwanese SMB owners can't bear to replace
- KR1: Monthly churn rate — 4.2% → ≤ 2.0%
- KR2: NPS — 22 → 40
- KR3: Net Revenue Retention — 88% → 100%
- KR4: New-customer onboarding completion rate — 41% → 75% (leading indicator)

### O2: Give the whole company a shared view of which customers are at risk
- KR1: Customer Health Score dashboard live by Q2W4, reviewed weekly with the whole company
- KR2: Proactive outreach coverage of high-risk customers — 0% → 100% (at least once a month)
- KR3: Establish a baseline for CSM forecast accuracy (basis for Q3 optimization)

## Team OKRs

### Product Team

#### O1: Let new customers experience CloudHR's core value within 7 days (supports company O1)
- KR1: time-to-first-value — 11 days → ≤ 5 days
- KR2: Onboarding wizard completion rate — 41% → 75%
- KR3: Support tickets during onboarding — 6.3 → ≤ 3 per customer

#### O2: Provide a customer health tool that everyone in the company can query on their own (supports company O2)
- KR1: Health Score model defined and accepted by CS — Q2W3
- KR2: Dashboard integration complete, self-service for CS + Sales — Q2W5

### Sales Team

#### O1: Make our customers' success our best sales tool (supports company O1)
- KR1: Existing-customer upsell ARR — NT$0 → NT$800,000
- KR2: New contracts signed through customer referrals — 2 → 8 per quarter
- KR3: Baseline for high-risk customer save rate (established by end of Q2)

## Check-in Template (every Friday)

| KR | Target | Current (W6) | Confidence | Blocker |
|----|--------|-------------|-----------|---------|
| Monthly churn rate | ≤ 2.0% | 3.1% | 🟡 | 3 high-risk customers awaiting interviews |
| NPS | 40 | 28 | 🟡 | Survey goes out in Q2W8 |
| Onboarding completion rate | 75% | 52% | 🟢 | — |
| Upsell ARR | NT$800K | NT$180K | 🔴 | Health Score dashboard not yet live |

🟢 On plan ／ 🟡 Slightly behind, can catch up ／ 🔴 Needs intervention
```

**Expected Q2 scoring**

- **0.7–0.8**: Ideal. The goals have enough stretch, and execution is strong.
- **0.9–1.0**: Review whether next quarter's goals are ambitious enough.
- **< 0.5**: Hold a retrospective to separate execution problems from goal-setting problems.
```

This is the complete example content. Next, create the file directly:

```

OK, I'll create the file directly without further explanation:
