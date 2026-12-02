# 範例：SaaS 專案管理工具用戶留存下滑調查

## Scenario

**公司**: Taskflow — 一款面向中小企業的 SaaS 專案管理工具，月費制
**問題**: 產品 VP 注意到過去兩季整體月留存率從 72% 降到 67%，懷疑是新用戶品質下滑，但行銷團隊說獲客來源沒變。

> "我們的整體留存在掉，但行銷說 channel mix 沒變。能幫我拆開看看到底哪裡出問題嗎？我需要一張留存表。"

可用資料：PostgreSQL，有 `users` 表（signup_date、plan_type）和 `events` 表（user_id、event_type、event_date）。核心動作定義為 `project_created` 或 `task_assigned`（產品的 core value delivery）。

---

I need to stop and correct myself: that output began copying the source text instead of translating it. Here is the proper English translation of the complete file.

# Example: Retention Decline Investigation for a SaaS Project Management Tool

## Scenario

**Company**: Taskflow — a subscription-based (monthly billing) SaaS project management tool for small and medium-sized businesses
**Problem**: The VP of Product noticed that overall monthly retention fell from 72% to 67% over the past two quarters. They suspect the quality of new users has declined, but the marketing team says the acquisition sources haven't changed.

> "Our overall retention is dropping, but marketing says the channel mix hasn't changed. Can you break it down and find out where the problem actually is? I need a retention table."

Available data: PostgreSQL, with a `users` table (signup_date, plan_type) and an `events` table (user_id, event_type, event_date). The core action is defined as `project_created` or `task_assigned` (the product's core value delivery).

---

## Analysis

### Phase 1: Define Cohort and Activity

- **Cohort**: Based on `signup_month` (acquisition cohort)
- **Active**: At least one `project_created` or `task_assigned` event in the month (pure logins excluded)
- **Time granularity**: Month (suited to subscription SaaS products)
- **Analysis scope**: 7 monthly cohorts, 2024-07 to 2025-01

> Note: Pure login events are deliberately excluded. Taskflow's core value is collaboration, not browsing.

### Phase 2: Build the Retention Matrix

Run the raw retention matrix from PostgreSQL:

```sql
WITH cohorts AS (
  SELECT
    user_id,
    DATE_TRUNC('month', signup_date) AS cohort_month
  FROM users
),
activity AS (
  SELECT DISTINCT
    user_id,
    DATE_TRUNC('month', event_date) AS active_month
  FROM events
  WHERE event_type IN ('project_created', 'task_assigned')
),
retention AS (
  SELECT
    c.cohort_month,
    DATEDIFF('month', c.cohort_month, a.active_month) AS period,
    COUNT(DISTINCT a.user_id) AS active_users
  FROM cohorts c
  JOIN activity a ON c.user_id = a.user_id
  GROUP BY 1, 2
),
cohort_sizes AS (
  SELECT cohort_month, COUNT(*) AS cohort_size FROM cohorts GROUP BY 1
)
SELECT
  r.cohort_month,
  r.period,
  ROUND(100.0 * r.active_users / cs.cohort_size, 1) AS retention_pct
FROM retention r
JOIN cohort_sizes cs ON r.cohort_month = cs.cohort_month
ORDER BY 1, 2;
```

### Phase 3: Identify Patterns

## Retention Matrix

| Cohort | Size | M0 | M1 | M2 | M3 | M4 | M5 | M6 |
|--------|------|-----|-----|-----|-----|-----|-----|-----|
| 2024-07 | 1,240 | 100% | 74% | 62% | 58% | 55% | 54% | 53% |
| 2024-08 | 1,180 | 100% | 73% | 61% | 57% | 54% | 53% | — |
| 2024-09 | 1,310 | 100% | 72% | 60% | 55% | 53% | — | — |
| 2024-10 | 1,420 | 100% | 68% | 54% | 49% | — | — | — |
| 2024-11 | 1,650 | 100% | 63% | 50% | — | — | — | — |
| 2024-12 | 1,890 | 100% | 58% | — | — | — | — | — |
| 2025-01 | 2,100 | 100% | — | — | — | — | — | — |

> Heatmap observation: The cells get noticeably darker from 2024-10 onward, with M1 retention falling from 72-74% to 58-68%.

**Three key findings:**

1. **Shape of the retention curve (positive)**: The 2024-07 to 2024-09 cohorts flatten out after M4 (53-55%), indicating a stable core user base. The product itself has no fundamental problem.

2. **Worsening cohort trend (alarm)**: M1 retention declines steadily from 74% for the Jul cohort to 58% for the Dec cohort, a gap of 16pp. This is a systemic problem, not random fluctuation.

3. **Key cliff point**: M0 → M1 is the largest drop-off, and the deterioration is concentrated in cohorts starting from 2024-10.

### Phase 4: Link to Action

**Locating the problem**: What changed in 2024-10?

Cross-checking the product change log:
- **2024-09-15**: New onboarding wizard launched (original 5 steps condensed into 2)
- **2024-10-01**: Marketing increased Google Ads budget by 40%, bringing in more long-tail SMB keyword traffic

Two hypotheses:
- **Hypothesis A**: The new onboarding is oversimplified, so users never truly complete setup and give up within the first month
- **Hypothesis B**: Users from the new traffic sources have lower intent and are inherently less likely to be retained

Cross-validation: split the 2024-10 cohort by the `onboarding_completed` event:

| Subgroup | Users | M1 Retention |
|------|--------|---------|
| Completed new onboarding | 680 | 74% |
| Did not complete onboarding | 740 | 44% |

> **Conclusion**: Hypothesis A holds. The new onboarding completion rate fell from 78% to 48% (because steps were cut, users left before creating their first project). Users who completed onboarding have M1 retention comparable to the older cohorts.

### Phase 5: LTV Estimate

With ARPU = $45/month, compare the 12-month LTV of the Jul cohort vs. the Dec cohort:

| Period | Jul Cohort Retention | Dec Cohort Retention (projected) |
|------|------------|-----------------|
| M1 | 74% | 58% |
| M3 | 58% | 42% (est.) |
| M6 | 53% | 36% (est.) |
| M12 | 50% (est.) | 33% (est.) |

- **Jul cohort LTV (12M) ≈ $45 × (1+0.74+0.62+0.58+0.55+0.54+0.53×6) ≈ $252**
- **Dec cohort LTV (12M) ≈ $45 × (1+0.58+0.50+0.42+0.36+0.33×8) ≈ $196**

Each user in the Dec cohort has an LTV about **$56 (-22%)** lower than the Jul cohort. Across the Dec cohort's 1,890 users, the expected LTV loss is approximately **$105,840**.

---

## Result

# Cohort Analysis: Taskflow User Retention Investigation

## Cohort Definition
- Cohort: user signup_month (acquisition cohort)
- Activity: at least one `project_created` or `task_assigned` in the month (pure logins excluded)
- Period: Monthly

## Retention Matrix
(See the Phase 3 table above)

## Key Findings
1. **Healthy retention curve shape**: Older cohorts (Jul-Sep) flatten at 53-55% after M4; the product core has no problem
2. **Systematic deterioration in new cohorts**: M1 retention fell from 74% to 58%, starting with the 2024-10 cohort
3. **Key cliff point**: M0 → M1, traceable to the decline in onboarding completion (78% → 48%)

## Cohort Comparison
| Metric | Jul 2024 Cohort | Dec 2024 Cohort | Delta |
|--------|-------------|-------------|-------|
| M1 retention | 74% | 58% | −16pp |
| M3 retention | 58% | 42% (projected) | −16pp |
| 12M LTV | $252 | $196 | −22% |

## Recommendations
1. **Immediately**: Revert or fix the onboarding wizard — make sure users complete "create the first project" before Day 7, which is the leading indicator for retention
2. **This week**: Send a re-engagement email, with a walkthrough video, to users in cohorts from 2024-10 onward who have not completed onboarding
3. **Next quarter**: A/B test variants of the new onboarding, using M1 retention (rather than onboarding completion rate) as the primary metric to avoid false positives
4. **Monitoring**: Build a weekly cohort retention dashboard, using M1 retention as the early-warning indicator (rather than waiting for the overall retention figure to react)
