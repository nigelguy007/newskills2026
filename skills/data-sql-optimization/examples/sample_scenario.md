# Example: E-commerce Order Dashboard Query Optimized from 28 Seconds to 180ms

## Scenario

**Company**: Shophere (a mid-sized Taiwanese e-commerce platform with 800,000 monthly active users)

**Problem description**:
> "Our back-office order report page takes 28 seconds to open every time. The operations team uses this page to look up the last 30 days of orders, filtered by status, buyer and amount. The DB is PostgreSQL 14, and the orders table has about 12 million rows. Please help me optimize it."

**Original query**:
```sql
SELECT 
  o.id,
  o.created_at,
  o.status,
  o.total_amount,
  u.name AS buyer_name,
  u.email AS buyer_email,
  COUNT(oi.id) AS item_count,
  SUM(oi.quantity) AS total_qty
FROM orders o
LEFT JOIN users u ON u.id = o.user_id
LEFT JOIN order_items oi ON oi.order_id = o.id
WHERE 
  YEAR(o.created_at) = 2024 
  AND MONTH(o.created_at) >= 10
  AND o.status IN ('paid', 'shipped', 'completed')
GROUP BY o.id, o.created_at, o.status, o.total_amount, u.name, u.email
ORDER BY o.created_at DESC;
```

---

## Analysis

### Step 1: EXPLAIN ANALYZE output (excerpt)

```
Sort  (cost=2847291.44..2850181.44 rows=1156000 width=148)
      (actual time=27843.221..28012.344 rows=423817 loops=1)
  Sort Key: o.created_at DESC
  Sort Method: external merge  Disk: 68432kB
  ->  Hash Join  (cost=284721.00..1923847.22 rows=1156000 width=148)
        (actual time=4821.332..26433.119 rows=423817 loops=1)
      Hash Cond: (oi.order_id = o.id)
      ->  Seq Scan on order_items oi  
            (cost=0.00..421832.00 rows=8436640 width=24)
            (actual time=0.021..3241.882 rows=8436640 loops=1)
      ->  Hash  (cost=248932.00..248932.00 rows=1156000 width=124)
            (actual time=4713.442..4713.443 rows=423817 loops=1)
          ->  Hash Join  (cost=84321.00..248932.00 rows=1156000 width=124)
              ->  Seq Scan on orders o
                    (cost=0.00..142832.00 rows=1156000 width=72)
                    (actual time=0.034..2841.221 rows=1156000 loops=1)
                    Filter: ((status IN ('paid','shipped','completed'))
                             AND (YEAR(created_at) = 2024)
                             AND (MONTH(created_at) >= 10))
                    Rows Removed by Filter: 11044183
              ->  Seq Scan on users u ...
```

### Step 2: Identify the bottlenecks

| Problem | Details |
|------|------|
| **Full table scan on orders** | Wrapping `YEAR(created_at)` in a function prevents the index from being used; 12 million rows are scanned and 11.04 million of them are filtered out |
| **Full table scan on order_items** | There is no index on `order_id`, so all 8.43 million rows are scanned |
| **On-disk sort** | The result set of 420,000 rows plus the GROUP BY exceeds available memory and spills to disk (68MB) |
| **The SELECT \* concept** | Although columns are specified explicitly, the JOIN on users reads the entire user row when only name/email are used |

### Step 3: Fixes

**Fix 1 — Remove the function wrapper on the date column**

```sql
-- Original (cannot use the index)
WHERE YEAR(o.created_at) = 2024 AND MONTH(o.created_at) >= 10

-- Rewritten as a range condition (can use the index)
WHERE o.created_at >= '2024-10-01' AND o.created_at < '2025-01-01'
```

**Fix 2 — Create a composite index (orders)**

```sql
-- Most common filter: status + created_at (status has low cardinality but filters first)
CREATE INDEX idx_orders_status_created 
ON orders (status, created_at DESC)
WHERE status IN ('paid', 'shipped', 'completed');  -- Partial index

-- Execution time: ~800ms (index build, one-time cost)
```

**Fix 3 — Create an index on order_items.order_id**

```sql
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
-- An FK usually gets an index automatically, but not in this environment
```

**Fix 4 — Rewrite the query to remove the GROUP BY bloat**

```sql
SELECT 
  o.id,
  o.created_at,
  o.status,
  o.total_amount,
  u.name   AS buyer_name,
  u.email  AS buyer_email,
  oi.item_count,
  oi.total_qty
FROM orders o
JOIN users u ON u.id = o.user_id
JOIN (
  SELECT order_id, COUNT(*) AS item_count, SUM(quantity) AS total_qty
  FROM order_items
  GROUP BY order_id
) oi ON oi.order_id = o.id
WHERE 
  o.created_at >= '2024-10-01' 
  AND o.created_at < '2025-01-01'
  AND o.status IN ('paid', 'shipped', 'completed')
ORDER BY o.created_at DESC
LIMIT 500 OFFSET 0;
```

> Added `LIMIT 500`: the original query fetched 420,000 rows at once while the frontend only shows 50 rows per page. This was a Missing Pagination problem.

### Step 4: Verify with EXPLAIN ANALYZE

```
Limit  (cost=1243.82..1488.34 rows=500 width=148)
       (actual time=178.443..180.221 rows=500 loops=1)
  ->  Sort  (cost=1243.82..2487.64 rows=497528 width=148)
            (actual time=178.221..178.883 rows=500 loops=1)
      Sort Method: top-N heapsort  Memory: 198kB
      ->  Hash Join  (cost=83421.00..124832.00 rows=423817 width=148)
            (actual time=24.332..142.119 rows=423817 loops=1)
          ->  Index Scan using idx_orders_status_created on orders o
                (actual time=0.043..84.221 rows=423817 loops=1)
                Index Cond: (status IN ('paid','shipped','completed')
                             AND created_at >= '2024-10-01'
                             AND created_at < '2025-01-01')
          ->  HashAggregate on order_items subquery
                (actual time=18.441..19.332 rows=423817 loops=1)
                  ->  Index Scan using idx_order_items_order_id
```

---

## Result

```markdown
# Query Optimization: Shophere Order Report Dashboard

## Slow Query
```sql
SELECT o.id, o.created_at, o.status, o.total_amount,
       u.name, u.email, COUNT(oi.id), SUM(oi.quantity)
FROM orders o
LEFT JOIN users u ON u.id = o.user_id
LEFT JOIN order_items oi ON oi.order_id = o.id
WHERE YEAR(o.created_at) = 2024 AND MONTH(o.created_at) >= 10
  AND o.status IN ('paid', 'shipped', 'completed')
GROUP BY o.id, ...
ORDER BY o.created_at DESC;
```
- Execution time: 28,012ms
- Rows scanned: orders 12,000,000 / order_items 8,436,640 (full table scans)
- Problem: The `YEAR()`/`MONTH()` function wrappers disable the index; order_items lacks an FK index; no pagination, so 420,000 rows are fetched at once

## Fix Applied
1. Changed the date conditions to range comparisons (removed the function wrappers)
2. Created the `idx_orders_status_created` partial composite index
3. Created the `idx_order_items_order_id` index
4. Added `LIMIT 500 OFFSET 0` to the query (to match frontend pagination)
5. Moved the order_items aggregation into a subquery, so the GROUP BY no longer expands across all orders + users columns

## Result
- Execution time: 28,012ms → 180ms (**99.4% improvement**)
- Rows scanned: 20,436,640 → 423,817 (orders index scan) + related order_items
- On-disk sort eliminated (Top-N heapsort, 198kB of memory)
- Write cost impact: two new indexes add slight overhead to INSERT/UPDATE; they can be built during off-peak hours
```
