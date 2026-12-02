# Example: Flowbit SaaS Customer Support Team Q1 Health Check

## Scenario

**Company**: Flowbit (a Taiwan-based B2B SaaS company offering workflow automation tools, with small and medium-sized businesses as its main customers)
**Asker**: Mandy, Head of CS
**Question**: "Q1 is over, and I have a raw ticket export (3,200 tickets), but I don't know whether we're performing well, where the problems are, or how many people we'll need next quarter. Please help me analyze it."

**Available data**:
- 2026 Q1 ticket export (including creation time, close time, category tags, assigned agent, CSAT score, and whether the ticket was reopened)
- Quarterly NPS survey results
- Monthly top-complaint records (compiled manually by Mandy)

---

## Analysis

### Step 1: Build the Summary Dashboard

Calculate the core metrics from the raw data and compare them with Q4 2025:

| Metric | Q1 2026 | Q4 2025 | Target | Status |
|--------|---------|---------|--------|--------|
| CSAT | 3.7/5 | 4.1/5 | >4.0 | 🔴 |
| NPS | 22 | 35 | >30 | 🔴 |
| FCR | 61% | 68% | >70% | 🔴 |
| Avg First Response | 6.2 hrs | 3.8 hrs | <4 hrs | 🔴 |
| AHT | 9.1 min | 7.8 min | 5-8 min | 🟡 |
| Escalation Rate | 28% | 19% | <20% | 🔴 |
| Reopen Rate | 4.2% | 3.1% | <5% | 🟢 |
| Ticket Volume | 3,200 | 2,650 | — | ↑ 20.8% |

**First-glance diagnosis**: Five metrics have all worsened, and ticket volume has risen sharply by 20.8%. This is not a single problem but a sign of overall strain.

---

### Step 2: IRON LAW Check — Are Satisfaction and Efficiency Deteriorating Together?

- CSAT fell from 4.1 → 3.7 (satisfaction declined)
- FCR fell from 68% → 61% (resolution quality declined)
- AHT rose from 7.8 → 9.1 min (handling time increased without buying a higher CSAT through better quality)

**Conclusion**: Both dimensions are deteriorating at the same time and in the same direction. This is not "sacrificing efficiency for quality" or "sacrificing quality for speed"; it is a collapse across the board caused by insufficient capacity. The root cause points to **insufficient headcount + a knowledge gap created by the new feature launch**.

---

### Step 3: Top Contact Reason Analysis (Pareto)

Counted from the ticket category tags:

| # | Reason | Tickets | % | Cumulative % | Self-service possible? |
|---|------|--------|---|--------|-----------|
| 1 | API integration errors / 401 authentication failures | 768 | 24.0% | 24.0% | ✅ Add FAQ + Debug Wizard |
| 2 | Billing / plan upgrade and downgrade issues | 512 | 16.0% | 40.0% | ✅ Self-service upgrade/downgrade in the admin console |
| 3 | Workflow trigger conditions not taking effect | 448 | 14.0% | 54.0% | 🟡 Needs video tutorials |
| 4 | Data import failures (CSV format issues) | 320 | 10.0% | 64.0% | ✅ Format validator |
| 5 | Questions about operating the new "Conditional Branch v2" feature | 288 | 9.0% | 73.0% | 🟡 Help Doc still needs to be filled in |
| Other | 23 scattered reasons | 864 | 27.0% | 100% | — |

**Pareto conclusion**: The top 5 reasons account for 73% of ticket volume. Of these, #1, #2, and #4 can be fully absorbed by self-service tools. If that succeeds, inbound contacts could fall by roughly 1,600 tickets per quarter (50%).

---

### Step 4: Emerging Issue Detection (Text Mining)

TF-IDF keyword analysis on the Q1 ticket descriptions, comparing against Q4 2025 and listing phrases whose frequency grew more than 3×:

| Emerging phrase | Occurrences | First surge | Suspected cause |
|---------|---------|------------|---------|
| `條件分支 v2` / `branch logic` | 288 | 2026-01-15 | New feature launched 1/12, Help Doc insufficient |
| `webhook timeout` | 156 | 2026-02-01 | Suspected backend performance regression (engineering to confirm) |
| `無法登入 / SSO` | 94 | 2026-03-10 | Appeared after the 3/8 SSO update, needs urgent tracking |

**Action items**: `webhook timeout` and `SSO login` are engineering problems, not support problems, and a P1 ticket should be opened with the engineering team immediately.

---

### Step 5: Staffing Requirement Calculation

**Peak period**: weekdays 10:00–12:00, averaging 28 tickets/hour

```
Required Agents = 峰值量 × AHT / (60 × 利用率目標)
= 28 tickets/hr × 9.1 min / (60 × 0.75)
= 254.8 / 45
= 5.66 → 6 名客服（峰值）

加計 18% 緩衝（休息 + 會議 + 教育訓練）:
6 × 1.18 = 7.1 → 需 7 名客服
```

**Current state**: Mandy's current roster schedules only 5 agents at peak, a gap of 2. This directly explains why Response Time stretched from 3.8 hrs to 6.2 hrs.

---

### Step 6: Individual Agent Performance Comparison

| Agent | CSAT | FCR | AHT | Tickets | Diagnosis |
|------|------|-----|-----|--------|------|
| Xiao Ming (小明) | 4.3 | 72% | 7.2 min | 620 | 🌟 Benchmark, can be shadowed |
| Xiao Wen (小雯) | 4.1 | 68% | 8.0 min | 580 | Normal |
| A-Qiang (阿強) | 3.2 | 48% | 11.4 min | 490 | ⚠️ Low FCR + high AHT, needs coaching |
| Jia Jia (佳佳) | 3.9 | 65% | 9.5 min | 510 | Slightly below average, supplement the knowledge base |
| Joy | 4.0 | 70% | 8.3 min | 400 | Normal (joined mid-Q1) |

**Note**: NPS is a brand-level metric and is not used to evaluate individual agents (SKILL.md Gotcha #2).

---

## Result

```markdown
# CS Analytics Report: Flowbit Q1 2026

## Summary Dashboard
| Metric | Q1 2026 | Q4 2025 | Target | Status |
|--------|---------|---------|--------|--------|
| CSAT | 3.7/5 | 4.1/5 | >4.0 | 🔴 |
| NPS | 22 | 35 | >30 | 🔴 |
| FCR | 61% | 68% | >70% | 🔴 |
| Avg Response Time | 6.2 hrs | 3.8 hrs | <4 hrs | 🔴 |
| Ticket Volume | 3,200 | 2,650 | — | ↑ 21% |

## Top Contact Reasons (Pareto)
| # | Reason | Tickets | % | Self-service possible |
|---|------|--------|---|----------|
| 1 | API 401 authentication failures | 768 | 24% | ✅ |
| 2 | Billing upgrades/downgrades | 512 | 16% | ✅ |
| 3 | Workflow trigger settings | 448 | 14% | 🟡 |
| 4 | CSV import format | 320 | 10% | ✅ |
| 5 | Conditional Branch v2 operation | 288 | 9% | 🟡 |

## Emerging Issues
- `webhook timeout` (156 tickets, surging since 2/1) → Engineering P1
- `SSO login failures` (94 tickets, surging since 3/10) → Engineering urgent tracking

## Staffing
- Peak demand: 7 agents
- Current peak roster: 5 agents
- Gap: short by 2 (the direct cause of the Response Time target miss)

## Recommendations
1. **Immediately**: Open engineering tickets for the webhook timeout + SSO issues (could quickly eliminate about 250 inbound tickets per quarter)
2. **This month**: Hire 2 more agents or adjust the roster, prioritizing coverage of the 10:00–12:00 peak period
3. **This quarter**: Build an API Debug Wizard + a self-service billing upgrade/downgrade entry point (potential savings of ~1,280 tickets per quarter)
4. **Coaching**: A-Qiang's FCR (48%) and AHT (11.4 min) are both off target; arrange a 1-week shadowing with Xiao Ming
5. **Knowledge base**: Fill in the "Conditional Branch v2" Help Doc, targeting launch before 4/30
```

Skipped: the three code-block lines in Step 5 (the `Required Agents` formula and the 18% buffer note) stay in Chinese because the instructions say to leave code untouched. Say so if you want the comments translated.
