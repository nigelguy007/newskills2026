# Dashboard Wireframe Templates

A dashboard wireframe determines what the user sees at first glance. Below are four real layouts, tiered by audience. Each includes the grid structure, the component list, and a concrete example of how to fill in the metrics.

---

## Template 1 — Executive Dashboard

**When to use**: C-suite, weekly/monthly board reports. Answers "Are we still on track?" within 5 seconds.

### Grid Structure (12 columns × 4 rows)

```
┌──────────────────────────────────────────────────────────────────────┐
│  ROW 1 (height: 1.5x)                                                │
│  [Scorecard: North Star]  [Scorecard: Revenue]  [Scorecard: Churn]   │
│  Cols 1–4                 Cols 5–8              Cols 9–12            │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 2 (height: 2.5x)                                                │
│  [Line Chart: North Star 12-month trend]    [Bar: L1 KPI attainment] │
│  Cols 1–7                                   Cols 8–12                │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 3 (height: 2x)                                                  │
│  [Bullet Chart: 4 OKRs vs target]           [Alert summary table]    │
│  Cols 1–7                                   Cols 8–12                │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 4 (height: 1x)                                                  │
│  [Last updated]  [Data source label]  [Link to full report]         │
└──────────────────────────────────────────────────────────────────────┘
```

### Component Specs

| Position | Component Type | Metric | Comparison Baseline | Format |
|------|---------|------|---------|------|
| R1C1–4 | Scorecard | North Star (e.g. MAU) | MoM % change | `1.2M ▲ 8%` |
| R1C5–8 | Scorecard | MRR / Revenue | MoM + vs Budget | `$4.2M ▲ 3% / 97% of target` |
| R1C9–12 | Scorecard | Churn Rate | MoM change | `2.1% ▼ 0.3pp` (red/green) |
| R2C1–7 | Line Chart | North Star monthly trend | Prior-year same-period comparison line | Two lines, Y-axis starts at 0 |
| R2C8–12 | Horizontal Bar | L1 KPI attainment | 100% target line | Colors: ≥90% green, 70–90% yellow, <70% red |
| R3C1–7 | Bullet Chart × 4 | OKR progress | Target value + stretch target | One row per OKR |
| R3C8–12 | Plain text table | Top 3 alerts this period | — | Red border, with jump links |

### Example Fill (SaaS Product)

```
North Star: MAU = 1,248,000  ▲ 8.3% MoM
Revenue:    MRR = $4,210,000 ▲ 3.1% MoM | 97% of $4.34M budget
Churn:      2.1%             ▼ 0.3pp MoM  ← green (improvement)

Trend line: shows MAU for the past 13 months, with the Q4 promotion period marked

OKR Bullet:
  Acquisition  ████████░░  82% of target
  Retention    ██████████  101% of target
  Revenue      ████████░░  97% of target
  NPS          ████░░░░░░  64% of target ← yellow warning
```

---

## Template 2 — Operational Dashboard

**When to use**: Daily monitoring by team leads. Answers "Which part needs attention today / this week?"

### Grid Structure (12 columns × 5 rows)

```
┌──────────────────────────────────────────────────────────────────────┐
│  ROW 1: Global filters                                               │
│  [Date range]  [Product line]  [Region]  [Team]  [Channel]           │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 2: Core KPI Scorecards (6)                                      │
│  [Orders] [GMV] [CAC] [Conv%] [AOV] [Return Rate]                    │
│  Each 2 columns wide                                                 │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 3 (height: 3x)                                                  │
│  [Line: daily orders + 7-day MA]    [Funnel: funnel conversion rate] │
│  Cols 1–6                           Cols 7–12                        │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 4 (height: 3x)                                                  │
│  [Stacked Bar: GMV by channel]  [Heatmap: order density, hour × weekday] │
│  Cols 1–6                       Cols 7–12                            │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 5 (height: 2x)                                                  │
│  [Table: Top 20 SKU / Campaign, sortable]                            │
│  Cols 1–12                                                           │
└──────────────────────────────────────────────────────────────────────┘
```

### Funnel Component Specs

The funnel is the component most often filled in wrong at the operational tier. Every step must show:

1. **Absolute number** (people at this step)
2. **Conversion rate from the previous step** (step-to-step rate)
3. **Cumulative conversion rate from the top** (overall rate)

```
Visitors      100,000  (100%)
  ↓  62%
Add to cart    62,000  ( 62% overall)
  ↓  71%
Checkout       44,020  ( 44% overall)
  ↓  84%
Payment done   36,977  ( 37% overall)  ← overall conversion rate
```

If you show only step-to-step without overall, managers will misjudge how healthy the funnel is.

### Heatmap Fill

Columns = Monday through Sunday (7 columns), rows = hours (0–23, 24 rows).

- Color scale: lowest order volume → white, highest → dark blue (or brand color)
- Show absolute numbers rather than percentages (managers need to know the magnitude)
- Add a "weekly total" row as the marginal summary

---

## Template 3 — Diagnostic Dashboard

**When to use**: Used by analysts and engineers to dig into root causes. Answers "Why did this metric drop?"

### Grid Structure (12 columns × 6 rows)

```
┌──────────────────────────────────────────────────────────────────────┐
│  ROW 1: Global filters (finer granularity)                           │
│  [Date+time] [User Segment] [Device] [Version] [Cohort] [A/B Group]  │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 2: Problem-locating Scorecards                                  │
│  [Metric X current]  [Metric X 7 days ago]  [Delta]  [% Change]  [Z-Score] │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 3 (height: 3x)                                                  │
│  [Line: hourly trend, zoomable]    [Bar: comparison by segment, same period] │
│  Cols 1–7                          Cols 8–12                         │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 4 (height: 3x)                                                  │
│  [Scatter: related metrics X vs Y]    [Histogram: distribution shift comparison] │
│  Cols 1–6                             Cols 7–12                      │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 5 (height: 2x)                                                  │
│  [Cohort Retention Grid]                                             │
│  Cols 1–12                                                           │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 6 (height: 2x)                                                  │
│  [Raw data table: sortable, exportable to CSV]                       │
│  Cols 1–12                                                           │
└──────────────────────────────────────────────────────────────────────┘
```

### Cohort Retention Grid Format

```
Cohort  | Wk0  | Wk1  | Wk2  | Wk3  | Wk4  | Wk8  | Wk12
--------|------|------|------|------|------|------|------
2026-01 | 100% | 42%  | 31%  | 26%  | 23%  | 18%  | 15%
2026-02 | 100% | 45%  | 33%  | 28%  | 25%  | —    | —
2026-03 | 100% | 48%  | 35%  | —    | —    | —    | —
```

- Cell color shade corresponds to retention rate (darker = higher)
- Leave incomplete cells blank, **do not fill in 0** (0 and "not yet matured" are completely different signals)
- Show each cohort's initial size (sample size), and flag small cohorts with a warning

### Z-Score Anomaly Detection Formula

Diagnostic-tier Scorecards should show a Z-Score to help quickly judge whether a metric drop is a statistical anomaly:

```
Z = (X_today - μ_baseline) / σ_baseline

μ_baseline = mean of the same weekday over the past 28 days (controls for seasonality)
σ_baseline = standard deviation of the same weekday over the past 28 days

Rules:
  |Z| < 1.5  → normal fluctuation (gray)
  1.5 ≤ |Z| < 2.5 → watch closely (yellow)
  |Z| ≥ 2.5  → anomaly, trigger alert (red)
```

Example calculation:

```
Today's order volume: 8,200
Mean of the past 28 days' Wednesdays (μ): 9,100
Std dev of the past 28 days' Wednesdays (σ): 350

Z = (8,200 - 9,100) / 350 = -2.57  → red anomaly
```

---

## Template 4 — Real-Time Monitoring Dashboard

**When to use**: Engineers and customer-support on-call. Answers "Is anything wrong with the system right now?" (typical Grafana usage)

### Grid Structure

```
┌──────────────────────────────────────────────────────────────────────┐
│  ROW 1: Overall health status (red/yellow/green indicators)          │
│  [API Status] [DB Status] [Queue Status] [CDN Status] [Payment GW]   │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 2 (height: 2.5x): Traffic and error rate                        │
│  [Line: RPS live]    [Line: Error Rate %]    [Big Number: P99 latency] │
│  Cols 1–4            Cols 5–8                Cols 9–12               │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 3 (height: 2.5x): Resource utilization                          │
│  [Gauge: CPU %]  [Gauge: Memory %]  [Line: DB Query Time]            │
│  Cols 1–3        Cols 4–6           Cols 7–12                        │
├──────────────────────────────────────────────────────────────────────┤
│  ROW 4: Alert log (latest 20 entries)                                │
│  [Time] [Severity] [Service] [Message] [Ack]                         │
└──────────────────────────────────────────────────────────────────────┘
```

### SLO Health Indicator Logic

Real-time monitoring indicators must be based on the SLO (Service Level Objective), not fixed thresholds:

```
SLO: API P99 latency < 200ms, availability ≥ 99.9% over a rolling 30-day window

Indicator calculation (refreshed every 1 minute):
  Green:  past 5 minutes Error Rate < 0.1% AND P99 < 200ms
  Yellow: past 5 minutes Error Rate 0.1–1% OR P99 200–500ms
  Red:    past 5 minutes Error Rate > 1% OR P99 > 500ms
```

Do not let an indicator trigger PagerDuty directly: yellow only notifies Slack, and red pages on-call only after it persists for more than 5 minutes.

---

## Rules Shared Across Templates

### Standardizing the Time Range

All charts on the same page **must use the same default time range**, otherwise managers will make incorrect comparisons using numbers from different periods.

| Tier | Default Time Range | Quick-Switch Options |
|------|------------|------------|
| Executive | Current month MTD | Last month, this quarter, this year |
| Operational | Last 7 days | Yesterday, last 30 days, custom |
| Diagnostic | Last 24 hours | Last 7 days, custom down to the minute |
| Real-Time | Last 1 hour | Last 15 minutes, last 6 hours |

### Scorecard Display Format

```
Format: [number] [direction arrow] [change] [comparison note]

Examples:
  $4.2M  ▲ 8.3%  vs last month
  1,248K ▼ 2.1%  vs last week
  99.7%  → +0.0pp vs SLA target

Number formatting rules:
  < 1,000       → show the full number: 842
  1,000–9,999   → add thousands separator: 4,210
  10K–999K      → abbreviate: 142K
  ≥ 1M          → abbreviate to one decimal place: 1.2M
  Percentages   → keep one decimal place: 12.3%
  Currency      → follow business convention, usually $4.2M or $4,210,000
```

### Color Semantics (Must Be Consistent)

Within one dashboard system, color meanings must be uniform. Do not use red to mean "target" in one chart and "warning" in another.

| Color | Meaning | Use Cases |
|------|------|------|
| Green | On target / improving | KPI ≥ target, metric moving in the good direction |
| Red | Off target / deteriorating | KPI < target, system anomaly |
| Yellow/Orange | Needs attention | Near a threshold, data delay |
| Blue | Neutral information | Trend lines, comparison baselines |
| Gray | Invalid / historical | Incomplete cohort cells, disabled channels |

---

## Common Layout Mistakes

| Wrong Approach | Right Approach | Why |
|---------|---------|------|
| Putting 30 KPIs on one page | Split into 3 audience pages per the IRON LAW | One page serves one audience |
| Scorecard shows only a number, with no comparison baseline | Always add "vs prior period" or "vs target" | A bare number can't tell you whether it's good or bad |
| Y-axis doesn't start at 0 on any chart | Trend charts start at 0; local comparisons may truncate but must flag it | A truncated Y-axis exaggerates the magnitude of change |
| Pie chart with 8 slices | Use a Horizontal Bar Chart instead | The eye can't compare similar angles |
| Funnel shows only step-to-step conversion rates | Also show the overall cumulative conversion rate | Avoids misjudging how serious a mid-funnel problem is |
| Incomplete cohort cells filled with 0 | Leave blank or label "In Progress" | 0 is real data; a blank cell means "not yet matured" |
| Data source and update time not shown | Always show "Last updated: ..." at the bottom of the dashboard | Stale data is more dangerous than no data |
