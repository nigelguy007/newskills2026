# Retention SQL Query Templates

SQL is the most direct tool for building a Retention Matrix. This document provides reusable query templates, written mainly in PostgreSQL syntax, with notes on BigQuery differences.

---

## Prerequisite: Event Table Structure

All queries assume you have an event table with the following schema:

```sql
-- Event table (activity log)
CREATE TABLE events (
    user_id     BIGINT,
    event_type  VARCHAR(64),   -- 'signup', 'purchase', 'login', etc.
    created_at  TIMESTAMP
);
```

If your database uses a SaaS subscription model (with a subscription table), see the last section.

---

## Step 1: Define the Cohort (get each user's cohort date)

The most common cohort definition is "date of the first event," usually at monthly granularity:

```sql
-- cohort_month = the month in which the user first performed the specified event
CREATE TEMP TABLE user_cohorts AS
SELECT
    user_id,
    DATE_TRUNC('month', MIN(created_at))::DATE AS cohort_month
FROM events
WHERE event_type = 'signup'   -- replace with your cohort starting event
GROUP BY user_id;
```

> **Note**: `event_type = 'signup'` is the cohort starting point, not the definition of "active." These two definitions must be kept separate.

---

## Step 2: Define the Active Event (whether each user is active in each month)

```sql
-- For each user in each month, whether a "core value" event occurred
CREATE TEMP TABLE user_activity AS
SELECT DISTINCT
    user_id,
    DATE_TRUNC('month', created_at)::DATE AS activity_month
FROM events
WHERE event_type IN ('purchase', 'create_document', 'send_message')
  -- replace with your product's "core value actions"; do not use login
;
```

---

## Step 3: Calculate the Period Offset of Each Cohort in Each Month

```sql
-- For each user, calculate the number of months between each activity and cohort_month
CREATE TEMP TABLE cohort_activity AS
SELECT
    c.user_id,
    c.cohort_month,
    a.activity_month,
    -- month difference = period offset (M0, M1, M2...)
    (DATE_PART('year', a.activity_month) - DATE_PART('year', c.cohort_month)) * 12
    + DATE_PART('month', a.activity_month) - DATE_PART('month', c.cohort_month)
    AS period_offset
FROM user_cohorts c
JOIN user_activity a USING (user_id)
WHERE a.activity_month >= c.cohort_month;   -- a user cannot be active before their cohort
```

---

## Step 4: Build the Retention Matrix

```sql
-- Final Retention Matrix: retention rate for each cohort × period_offset
WITH cohort_sizes AS (
    SELECT
        cohort_month,
        COUNT(DISTINCT user_id) AS cohort_size
    FROM user_cohorts
    GROUP BY cohort_month
),
retention_counts AS (
    SELECT
        cohort_month,
        period_offset,
        COUNT(DISTINCT user_id) AS retained_users
    FROM cohort_activity
    GROUP BY cohort_month, period_offset
)
SELECT
    r.cohort_month,
    r.period_offset,
    s.cohort_size,
    r.retained_users,
    ROUND(r.retained_users * 100.0 / s.cohort_size, 1) AS retention_pct
FROM retention_counts r
JOIN cohort_sizes s USING (cohort_month)
ORDER BY r.cohort_month, r.period_offset;
```

**Example output:**

| cohort_month | period_offset | cohort_size | retained_users | retention_pct |
|---|---|---|---|---|
| 2024-01-01 | 0 | 1200 | 1200 | 100.0 |
| 2024-01-01 | 1 | 1200 | 780 | 65.0 |
| 2024-01-01 | 2 | 1200 | 576 | 48.0 |
| 2024-02-01 | 0 | 950 | 950 | 100.0 |
| 2024-02-01 | 1 | 950 | 570 | 60.0 |

---

## Step 5: Convert to a Wide Table (Pivot) for Easier Visualization

Standard SQL has no native PIVOT, so simulate it with conditional aggregation:

```sql
-- PostgreSQL: manual pivot (shows up to M0–M6)
SELECT
    cohort_month,
    cohort_size,
    ROUND(MAX(CASE WHEN period_offset = 0 THEN retention_pct END), 1) AS m0,
    ROUND(MAX(CASE WHEN period_offset = 1 THEN retention_pct END), 1) AS m1,
    ROUND(MAX(CASE WHEN period_offset = 2 THEN retention_pct END), 1) AS m2,
    ROUND(MAX(CASE WHEN period_offset = 3 THEN retention_pct END), 1) AS m3,
    ROUND(MAX(CASE WHEN period_offset = 4 THEN retention_pct END), 1) AS m4,
    ROUND(MAX(CASE WHEN period_offset = 5 THEN retention_pct END), 1) AS m5,
    ROUND(MAX(CASE WHEN period_offset = 6 THEN retention_pct END), 1) AS m6
FROM (
    -- paste the Step 4 query here, or create it as a VIEW
    SELECT
        r.cohort_month,
        r.period_offset,
        s.cohort_size,
        r.retained_users,
        r.retained_users * 100.0 / s.cohort_size AS retention_pct
    FROM retention_counts r
    JOIN cohort_sizes s USING (cohort_month)
) t
GROUP BY cohort_month, cohort_size
ORDER BY cohort_month;
```

**BigQuery difference**: BigQuery supports native `PIVOT`, but the pivoted columns must be static; a dynamic pivot still requires CASE WHEN or `EXECUTE IMMEDIATE`.

---

## Common Variants

### Variant A: N-day Retention (daily granularity, suited to apps / games)

```sql
-- Use day difference instead of month difference
CREATE TEMP TABLE user_cohorts_daily AS
SELECT
    user_id,
    MIN(created_at)::DATE AS cohort_day
FROM events
WHERE event_type = 'signup'
GROUP BY user_id;

CREATE TEMP TABLE cohort_activity_daily AS
SELECT
    c.user_id,
    c.cohort_day,
    a.activity_day,
    (a.activity_day - c.cohort_day) AS day_offset
FROM user_cohorts_daily c
JOIN (
    SELECT DISTINCT user_id, created_at::DATE AS activity_day
    FROM events
    WHERE event_type = 'open_app'
) a USING (user_id)
WHERE a.activity_day >= c.cohort_day;

-- Query D1 / D7 / D30 Retention
SELECT
    cohort_day,
    COUNT(DISTINCT user_id)                                        AS cohort_size,
    COUNT(DISTINCT CASE WHEN day_offset = 1 THEN user_id END) * 100.0
        / COUNT(DISTINCT user_id)                                  AS d1_retention,
    COUNT(DISTINCT CASE WHEN day_offset = 7 THEN user_id END) * 100.0
        / COUNT(DISTINCT user_id)                                  AS d7_retention,
    COUNT(DISTINCT CASE WHEN day_offset = 30 THEN user_id END) * 100.0
        / COUNT(DISTINCT user_id)                                  AS d30_retention
FROM user_cohorts_daily c
LEFT JOIN cohort_activity_daily a USING (user_id, cohort_day)
GROUP BY cohort_day
ORDER BY cohort_day;
```

> `LEFT JOIN` ensures that even if no users are active on a given day, the cohort row still appears (retention = 0).

### Variant B: Bounded Retention (counts as retained if active at any point within the first N days)

```sql
-- Within the first 7 days (Day 0–6), a single appearance counts as retained
SELECT
    cohort_day,
    COUNT(DISTINCT user_id)                                        AS cohort_size,
    COUNT(DISTINCT CASE WHEN day_offset BETWEEN 1 AND 7
                        THEN user_id END) * 100.0
        / COUNT(DISTINCT user_id)                                  AS d7_bounded_retention
FROM user_cohorts_daily c
LEFT JOIN cohort_activity_daily a USING (user_id, cohort_day)
GROUP BY cohort_day;
```

### Variant C: Revenue Cohort (monthly ARPU for each cohort)

```sql
-- Use the orders table instead of events to calculate MRR per cohort
WITH user_cohorts AS (
    SELECT user_id, DATE_TRUNC('month', first_order_date)::DATE AS cohort_month
    FROM customers
),
monthly_revenue AS (
    SELECT
        user_id,
        DATE_TRUNC('month', order_date)::DATE AS revenue_month,
        SUM(amount) AS revenue
    FROM orders
    GROUP BY user_id, revenue_month
),
cohort_revenue AS (
    SELECT
        c.cohort_month,
        (DATE_PART('year', r.revenue_month) - DATE_PART('year', c.cohort_month)) * 12
            + DATE_PART('month', r.revenue_month) - DATE_PART('month', c.cohort_month)
            AS period_offset,
        COUNT(DISTINCT c.user_id)  AS cohort_size,
        SUM(r.revenue)             AS total_revenue
    FROM user_cohorts c
    JOIN monthly_revenue r USING (user_id)
    WHERE r.revenue_month >= c.cohort_month
    GROUP BY c.cohort_month, period_offset
)
SELECT
    cohort_month,
    period_offset,
    cohort_size,
    ROUND(total_revenue / cohort_size, 2) AS arpu
FROM cohort_revenue
ORDER BY cohort_month, period_offset;
```

---

## Subscription Model (Subscription Table)

If the database has a subscription table, change the definition of active to "subscription is still within its validity period":

```sql
-- subscriptions table: user_id, start_date, end_date (NULL = still active)
CREATE TEMP TABLE user_cohorts AS
SELECT
    user_id,
    DATE_TRUNC('month', MIN(start_date))::DATE AS cohort_month
FROM subscriptions
GROUP BY user_id;

-- Use generate_series to expand every future month for each cohort
WITH months AS (
    SELECT generate_series(
        '2024-01-01'::DATE,
        '2025-12-01'::DATE,
        INTERVAL '1 month'
    )::DATE AS month
),
cohort_x_month AS (
    SELECT c.user_id, c.cohort_month, m.month AS check_month
    FROM user_cohorts c
    CROSS JOIN months m
    WHERE m.month >= c.cohort_month
),
active_check AS (
    SELECT
        cm.user_id,
        cm.cohort_month,
        cm.check_month,
        CASE WHEN EXISTS (
            SELECT 1 FROM subscriptions s
            WHERE s.user_id = cm.user_id
              AND s.start_date <= cm.check_month
              AND (s.end_date IS NULL OR s.end_date >= cm.check_month + INTERVAL '1 month' - INTERVAL '1 day')
        ) THEN 1 ELSE 0 END AS is_active
    FROM cohort_x_month cm
)
SELECT
    cohort_month,
    (DATE_PART('year', check_month) - DATE_PART('year', cohort_month)) * 12
        + DATE_PART('month', check_month) - DATE_PART('month', cohort_month)
        AS period_offset,
    ROUND(AVG(is_active) * 100, 1) AS retention_pct
FROM active_check
GROUP BY cohort_month, period_offset
ORDER BY cohort_month, period_offset;
```

---

## Common Mistakes and Fixes

| Mistake | Symptom | Fix |
|------|------|------|
| M0 retention < 100% | cohort_month and activity are defined with different events | Make sure the cohort starting event ⊆ the active events; or set M0 directly equal to cohort_size |
| Users counted more than once | `COUNT(user_id)` instead of `COUNT(DISTINCT user_id)` | Always use `COUNT(DISTINCT user_id)` |
| Retention for the most recent cohorts looks low | Data has not fully arrived yet (truncation bias) | Flag cohorts with "incomplete data" in the UI or report; a common practice is to show only cohorts that are at least 3 months old |
| Cohorts inconsistent across time zones | `created_at` is truncated without first converting to a single time zone | `DATE_TRUNC('month', created_at AT TIME ZONE 'Asia/Taipei')` |
| Denominator includes new users from the current month | Survivorship bias — new users at M0 = 100% pull up the average | Always compute per cohort; do not compute an average retention across cohorts |

---

## BigQuery Version Differences

```sql
-- BigQuery: DATE_DIFF replaces the manual month calculation
DATE_DIFF(activity_month, cohort_month, MONTH) AS period_offset

-- BigQuery: DATE_TRUNC syntax is the same, but type casting differs
DATE_TRUNC(created_at, MONTH) AS cohort_month   -- no need for ::DATE

-- BigQuery: generate_series is replaced by UNNEST + GENERATE_ARRAY
UNNEST(GENERATE_DATE_ARRAY('2024-01-01', '2025-12-01', INTERVAL 1 MONTH)) AS month
```
