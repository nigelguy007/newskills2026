# Example: E-Commerce Order Analytics Pipeline

## Scenario

**Company**: Kova Commerce, a mid-sized Taiwanese e-commerce company with about 150,000 orders per month  
**Asker**: Daniel, a backend engineer who has been asked by the data team to provide a daily order report

> "Right now our data analyst has to run SQL by hand every morning to pull order data from the MySQL production DB, then paste it into Google Sheets to build the report. Every time we worry about taking down the prod DB, and the numbers often don't match. I want to build an automated pipeline for them that sends the data to BigQuery so they can look at reports directly in Looker Studio. We have the MySQL orders DB, a Shopify storefront, and Stripe payment records."

**Key constraints**:
- Engineering headcount: 1 person (Daniel, part-time)
- Budget: low (does not want to pay for Fivetran $$$)
- Freshness requirement: daily report; the data analyst needs to see the previous day's data by 9am every day
- Volume: the orders table has about 5 million rows, with ~5,000 new rows per day

---

## Analysis

### Step 1: Confirm Sources & Destinations

| Source | Type | Challenge |
|--------|------|-----------|
| MySQL `orders` DB (GCP Cloud SQL) | Database | Cannot hit the prod DB; needs incremental extraction |
| Shopify (products, inventory) | REST API | Rate limit of 2 req/s; needs pagination |
| Stripe (payment status) | REST API + Webhooks | Asynchronous status updates; needs reconciliation |

Destination: BigQuery `kova_dw` dataset  
Serve: Looker Studio dashboard

### Step 2: Confirm Freshness Requirements

- Report requirement: Daily, analyst looks at the data at 9:00 AM
- SLA: BigQuery data ready by **08:30 AM**
- Therefore: schedule the pipeline at **02:00 AM**, leaving a 6.5-hour buffer

→ **Real-time is not needed**; a daily batch is enough, which greatly reduces complexity.

### Step 3: Choose the Architecture

**ETL vs ELT decision**:
- BigQuery is already in place → choose **ELT**
- Load the raw data into BigQuery staging first, then transform it with dbt SQL
- Daniel is maintaining this alone, and dbt has a lower learning curve than Airflow

**Orchestration decision**:
- Only 3 sources and simple scheduling → **no Airflow**
- Choose **Prefect Cloud (free tier)** + dbt Cloud (free tier)
- Shopify / Stripe → after evaluation, choose **Airbyte Cloud** (the free tier supports both connectors, avoiding building custom API scrapers)
- MySQL → Cloud SQL → BigQuery uses **BigQuery Data Transfer Service** (natively supported, zero maintenance)

### Step 4: Design Quality Checks

| Stage | Check | Threshold | Alert |
|-------|-------|-----------|-------|
| Extract (MySQL) | Row count vs yesterday | ±30% (weekends fluctuate a lot) | Slack `#data-alerts` |
| Extract (MySQL) | `order_id` null | 0 nulls allowed | Slack |
| Extract (Shopify) | Schema validation | Required fields `product_id`, `sku` are present | Slack |
| Load (BigQuery staging) | Freshness | `_extracted_at` < 6 hr ago | Slack |
| Transform (dbt) | Uniqueness | `orders.order_id` has no duplicates | dbt test |
| Transform (dbt) | Referential integrity | `order_items.product_id` exists in `products` | dbt test |
| Transform (dbt) | Range check | `order_amount` between 1 and 500,000 TWD | dbt test |

**Idempotency design**:
- MySQL uses `WHERE updated_at >= DATE_SUB(CURDATE(), INTERVAL 1 DAY)` for incremental extraction
- BigQuery load uses `MERGE` (upsert), partitioned by `order_date`
- If the previous day is re-run, the result is the same

---

## Result

```markdown
# Data Pipeline Design: Kova Commerce Order Analytics

## Sources & Destinations
| Source | Type | Destination | Freshness | Volume |
|--------|------|-----------|-----------|--------|
| MySQL orders (Cloud SQL) | Database | BQ `staging.orders` | Daily | ~5,000 rows/day |
| Shopify products/inventory | REST API | BQ `staging.shopify_products` | Daily | ~200 rows/day |
| Stripe payments | REST API | BQ `staging.stripe_payments` | Daily | ~5,000 rows/day |

## Architecture
- Pattern: **ELT**
- Extract/Load: BigQuery Data Transfer (MySQL) + Airbyte Cloud (Shopify, Stripe)
- Transform: **dbt Cloud** (SQL in BigQuery)
- Orchestration: **Prefect Cloud** (trigger dbt after extract completes)
- Quality: dbt tests + Prefect quality check tasks → Slack alerts

## Pipeline Diagram
```
MySQL (Cloud SQL) ──[BQ Data Transfer]──┐
Shopify API       ──[Airbyte Cloud]─────┼──→ BQ staging → [dbt transform] → BQ mart → Looker Studio
Stripe API        ──[Airbyte Cloud]─────┘
                                         ↑
                         [Prefect: quality checks + orchestration]
                         [dbt tests: uniqueness, refs, ranges]
                         [Slack alerts on failure]
```

## Quality Checks
| Stage | Check | Threshold | Alert |
|-------|-------|-----------|-------|
| Extract | Row count delta | ±30% vs 7-day avg | Slack `#data-alerts` |
| Extract | `order_id` null count | = 0 | Slack |
| Load | Freshness (`_extracted_at`) | < 6 hours | Slack |
| Transform | `orders.order_id` unique | dbt unique test | dbt Cloud alert |
| Transform | `order_amount` range | 1–500,000 TWD | dbt range test |
| Transform | `order_items.product_id` ref | exists in products | dbt ref test |

## Schedule
| Pipeline | Frequency | Start Time | SLA |
|----------|-----------|-----------|-----|
| MySQL extract | Daily | 02:00 AM | Staging ready by 03:00 AM |
| Airbyte sync (Shopify + Stripe) | Daily | 02:00 AM | Staging ready by 04:00 AM |
| dbt transform | Daily | 04:30 AM | Triggered after staging complete |
| Looker Studio data | Daily | — | Available by **08:30 AM** ✓ |
```

### Tool List and Estimated Monthly Cost

| Tool | Purpose | Cost |
|------|---------|------|
| BigQuery Data Transfer | MySQL → BQ | Free |
| Airbyte Cloud | Shopify + Stripe → BQ | Free tier |
| dbt Cloud | SQL transform + tests | Free tier (1 developer) |
| Prefect Cloud | Orchestration | Free tier |
| BigQuery storage + query | Storage and querying | ~$5–15/month |

**Total**: < $15/month, vs Fivetran at ~$500+/month

### First-Week Action List

1. **Day 1**: Set up BigQuery Data Transfer to sync the `orders` table from Cloud SQL to `staging.orders`
2. **Day 2**: Set up Airbyte Cloud, connect Shopify + Stripe, and verify the data appears in BQ staging
3. **Day 3–4**: Write the dbt models: `mart.dim_products`, `mart.fact_orders`, `mart.fact_payments`; add dbt tests
4. **Day 5**: Set up the Prefect flow, chaining dbt run + quality checks → Slack notifications
5. **Day 6**: Build a basic report in Looker Studio and have the analyst sign off on it
6. **Day 7**: Monitor the first week of runs and confirm the data is ready before 8:30 every day

### Gotcha Reminders (for this case)

- **MySQL incremental**: Use `updated_at` rather than `created_at`. Refunds and status updates change `updated_at`, so looking only at `created_at` would miss them
- **Stripe is asynchronous**: A Stripe payment's status may not settle until 24 hours after payment, so the report needs to make clear to the analyst that "yesterday's payment count" is not the same as "yesterday's successfully collected payments"
- **Backfill**: Airbyte supports historical sync; if MySQL needs to be re-run, just adjust the `start_time` parameter of the BQ Data Transfer, and no duplicates will be produced (protected by MERGE)

---

Skipped: no checks beyond the translation itself; Chinese-market terms needed no glosses. Risk: none known, though I kept the closing `---` as the end of the file since the source had no trailing section.
