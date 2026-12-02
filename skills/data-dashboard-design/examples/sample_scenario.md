# Example: SaaS Startup — CEO Dashboard Redesign for an E-commerce SaaS

## Scenario

**Company**: Cartify (B2B e-commerce SaaS, monthly subscription, 200 SMB customers)
**Asker**: Head of Data, Amy Chen

> Our current Looker dashboard has 47 charts, and every weekly meeting the executives say they "can't find the key points."
> The CEO only wants to know whether the company is growing, but he has to flip through several pages to see MRR.
> The CS team also keeps saying the reports run very slowly. Can you redesign it for us?

**Current pain points**:
- 1 dashboard serves three audiences: CEO, CS, and engineering
- 47 charts, with no hierarchy and no ordering logic
- Load time > 30 seconds (the underlying query runs a full JOIN)
- No last-updated timestamp

---

## Analysis

### Step 1: Split the audiences, One Dashboard One Audience

Right now a single dashboard serves everyone → this violates the Iron Law. Split it into three:

| Dashboard | Audience | Core question | Refresh frequency |
|-----------|----------|---------------|-------------------|
| **Growth Overview** | CEO, board | Are we growing? Are we healthy? | Weekly |
| **CS Operations** | CS Lead, customer success | Which customers are at risk of churning? | Daily |
| **System Health** | Engineering, SRE | Are services stable? Is the ETL running normally? | Real-time |

This round focuses on: **the CEO's Growth Overview**

---

### Step 2: Build the KPI Hierarchy

Cartify's North Star: **Net MRR Growth** (net new subscription revenue per month)

```
              [Net MRR Growth]
             /                \
    [New MRR]              [Churned MRR]
    /        \              /           \
[New Logos] [Expansion]  [Churn Rate] [Contraction MRR]
    |
[Trial → Paid CVR]
```

**L1 KPIs (snapshot for this month)**
- Net MRR Growth: +$18,400 (target +$20,000)
- Churn Rate: 2.1% (warning threshold 3%)
- Net Revenue Retention (NRR): 108%

**L2 Driving Metrics**
- New Logos: 14 (11 last month)
- Trial → Paid CVR: 22% (industry average ~18%)
- Expansion MRR: +$4,200 (contribution from upsell)
- Churned MRR: -$6,800 (3 customers did not renew)

---

### Step 3: Choose the right chart types

| Metric | Chart used | Reason |
|--------|------------|--------|
| Net MRR Growth this month | **Scorecard + vs target** | Grasped in one second, no chart reading needed |
| MRR 12-month trend | **Line chart** (stacked: New/Expansion/Churned) | Shows trend and composition at the same time |
| Churn Rate | **Gauge** (red warning >3%) | Instantly shows whether the threshold is exceeded |
| NRR | **Bullet chart** (vs 100% baseline) | Intuitively shows whether growth is expansion-led |
| New Logos by industry | **Horizontal bar chart** | Industry names are long, so horizontal bars are easier to read |
| Trial CVR funnel | **Funnel chart** (Trial → Active → Paid) | Shows where customers drop off |

**Pie chart not chosen**: New Logos spans 6 industry categories with small angular differences, so a horizontal bar chart is used instead.

---

### Step 4: Layout (Above the Fold principle)

```
┌─────────────────┬──────────────────┬──────────────┐
│  Net MRR Growth │   Churn Rate     │     NRR      │
│  +$18,400       │   2.1% 🟢        │   108%       │
│  (target $20,000)│  Gauge          │   Bullet     │
├─────────────────┴──────────────────┴──────────────┤
│         MRR Trend (12 months) Line Chart           │
│         New ■  Expansion ■  Churned ■             │
├───────────────────┬────────────────────────────────┤
│ New Logos         │ Trial → Paid Funnel            │
│ by Industry       │ 450 Trial → 310 Active → 99   │
│ Horizontal Bar    │ Paid (CVR 22%)                 │
└───────────────────┴────────────────────────────────┘
  Last updated: 2024-03-11 06:00 UTC  (ETL: ✅ Normal)
```

**7 components in total**, within the 5–8 limit for an executive-level dashboard.

---

### Step 5: Addressing the performance problem

Root cause of the slow queries CS complained about: all charts share one view built on a 47-table JOIN.

Recommendations:
- Precompute the MRR metrics into a `daily_mrr_snapshot` materialized table (run daily at 05:00 UTC)
- The CEO dashboard queries only the snapshot and never touches the raw event tables
- Expected load time: 30s → < 3s

---

## Result

```markdown
# Dashboard Specification: Growth Overview — Cartify

## Purpose & Audience
- Audience: CEO, Co-founders, board observers
- Key question: Is MRR growing healthily? Is churn under control?
- Refresh: Updated daily in the early morning (ETL 05:00 UTC), ready before the weekly meeting

## KPI Hierarchy
- North Star: Net MRR Growth (monthly)
- L1 KPIs: Churn Rate, Net Revenue Retention (NRR), New Logos
- L2 Driving Metrics: Trial→Paid CVR, Expansion MRR, Churned MRR by reason

## Layout
| Position | Component | Chart Type | Metric |
|----------|-----------|-----------|--------|
| Top-left | North Star | Scorecard + vs target | Net MRR Growth $18,400 / $20,000 |
| Top-mid | Health signal | Gauge | Churn Rate 2.1% (warning 3%) |
| Top-right | Expansion signal | Bullet chart | NRR 108% vs 100% |
| Mid-full | Trend | Stacked line | MRR 12-month: New/Expansion/Churned |
| Bottom-left | Acquisition mix | Horizontal bar | New Logos by industry |
| Bottom-right | Conversion | Funnel | Trial → Active → Paid |
| Footer | Data freshness | Text | Last updated + ETL status |

## Filters
- Date range (default: current month vs previous month)
- Customer size (SMB / Mid-market)

## Alerts
| Metric | Threshold | Alert To |
|--------|-----------|---------|
| Churn Rate | > 3% | CEO, CS Lead (Slack #alerts-growth) |
| Net MRR Growth | < $15,000 (mid-month forecast) | CEO, CFO |
| ETL failure | Still not updated at 06:30 | Data Engineer on-call |
```

**Migration recommendations**:
1. Mark the existing 47-chart dashboard as `[DEPRECATED - 2024-04-01]`, giving CS and engineering a 2-week preparation period for their own new dashboards
2. Rebuild the CEO version first with the existing Looker tooling, with no need to switch tools
3. After 3 months, decide whether to migrate to Metabase based on usage frequency (lower cost, similar query speed)

---
Skipped: nothing; the file is translated in full. Risk: the "Taiwan-style" header title "SaaS 新創電商 SaaS" was duplicated in the original, so I rendered it as "SaaS Startup — … E-commerce SaaS", which reads slightly differently from the source.
