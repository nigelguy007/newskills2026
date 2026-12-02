# Example: Stripe Subscription Billing Integration

## Scenario

**Company background**: PocketPay is a B2B SaaS startup in Taipei offering a monthly-subscription expense management platform for small and medium-sized businesses. Jason, the backend engineer, is responsible for integrating the Stripe API to handle subscription charges. Two weeks before launch, he ran into the following problems in the staging environment:

1. Creating a subscription occasionally returns `401 Unauthorized`, even though the API key is confirmed to be correct
2. During testing, a Stripe Webhook fired the same event twice, causing two invoices to be created
3. When listing all customer subscriptions, he only got the first 100 records, out of 340 customers in total

Jason asks: "How do I fix these problems? And how should I plan the overall integration architecture?"

---

## Analysis

### Step 1: Read the documentation first and confirm the root cause

**Problem 1 — 401 Unauthorized**

Stripe has two sets of API keys:
- `sk_test_...`: valid only in Test mode
- `sk_live_...`: valid only in Live mode

Jason's staging environment mixed a live key with a test endpoint (or the reverse). Stripe's auth is a **Bearer Token**, placed in the `Authorization: Bearer sk_test_xxx` header.

Root cause: the environment variable `STRIPE_SECRET_KEY` was overwritten with a live key in the CI/CD pipeline, while staging's base URL still pointed to test mode.

**Fix**: The key and the mode must match. Staging always uses keys starting with `sk_test_`, explicitly marked with a `STRIPE_ENV=test` environment variable, and the CI pipeline keeps staging and production secrets separate.

---

**Problem 2 — Webhook fires twice, creating duplicate invoices**

Stripe Webhooks guarantee "at-least-once" delivery. When the network is unstable, the same event is re-sent. Jason's handler creates an invoice every time it receives `invoice.payment_succeeded`, with no deduplication mechanism.

Root cause: this violates the Gotcha "Webhook reliability — handlers must be idempotent".

**Fix**: Create a `processed_stripe_events` table in the database, using `stripe_event_id` (`evt_xxx`) as the unique key:

```python
def handle_invoice_payment_succeeded(event):
    event_id = event["id"]  # e.g. "evt_1Nz9Kx2eZvKYlo2C..."
    
    # First check whether it has already been processed
    if ProcessedEvent.exists(event_id):
        return  # Duplicate event, ignore it
    
    with db.transaction():
        create_invoice(event["data"]["object"])
        ProcessedEvent.create(event_id)
```

---

**Problem 3 — Only the first 100 records returned**

Stripe returns at most 100 records per request by default (`limit=100`); anything beyond that requires pagination. The response includes `has_more: true` and the last record's `last_id`, which you pass in the `starting_after` parameter to keep fetching.

Root cause: this violates the Gotcha "Pagination — only fetching the first page".

**Fix**:

```python
def list_all_subscriptions():
    subscriptions = []
    last_id = None
    
    while True:
        params = {"limit": 100}
        if last_id:
            params["starting_after"] = last_id
        
        page = stripe.Subscription.list(**params)
        subscriptions.extend(page["data"])
        
        if not page["has_more"]:
            break
        last_id = page["data"][-1]["id"]
    
    return subscriptions  # All 340 records
```

---

### Step 2: Lay out the complete integration architecture

Stripe endpoints used by PocketPay:

| Endpoint | Method | Purpose |
|----------|--------|---------|
| `/v1/customers` | POST | Create a new customer |
| `/v1/subscriptions` | POST | Create a subscription |
| `/v1/subscriptions/{id}` | PATCH | Upgrade or downgrade a plan |
| `/v1/subscriptions` | GET | List all subscriptions (pagination required) |
| `/v1/webhook_endpoints` | — | Receive `invoice.payment_succeeded`, `customer.subscription.deleted` |

Rate limit: Stripe's default is **100 req/s** (live mode); test mode is lower. PocketPay's month-end batch reconciliation may hit it, so a token bucket should be added to throttle requests.

---

### Step 3: Error-handling matrix

| Error | Stripe response | Our handling |
|-------|-----------------|--------------|
| 401 | `invalid_api_key` | Stop, alert the engineer, do not retry |
| 402 | `card_declined` | Notify the customer, do not retry |
| 429 | `rate_limit` | Read the `Retry-After` header, wait, then retry, at most 5 times |
| 500/503 | Stripe service error | Exponential backoff: 2s → 4s → 8s, at most 3 times |
| Webhook signature verification failure | — | Return 400, log the IP, do not process the payload |

Webhooks must be verified with `stripe.Webhook.construct_event()` to validate the signature and prevent forged requests.

---

## Result

```markdown
# API Integration Plan: Stripe Subscriptions

## API Overview
- Base URL: https://api.stripe.com/v1
- Auth: Bearer Token（sk_test_* for staging, sk_live_* for production）
- Rate limit: 100 req/s (live mode)
- Documentation: https://stripe.com/docs/api

## Endpoints Used
| Endpoint | Method | Purpose | Auth |
|----------|--------|---------|------|
| /customers | POST | Create customer | Bearer |
| /subscriptions | POST | Create subscription | Bearer |
| /subscriptions/{id} | PATCH | Upgrade/downgrade plan | Bearer |
| /subscriptions | GET | List all subscriptions (paginated) | Bearer |

## Error Handling
| Error | Response | Our Action |
|-------|----------|-----------|
| 401 invalid_api_key | Unauthorized | Stop immediately, alert engineer |
| 402 card_declined | Payment failed | Notify customer of payment failure, do not retry |
| 429 rate_limit | Too Many Requests | Wait Retry-After seconds, retry at most 5 times |
| 503 Service Unavailable | Stripe outage | Exponential backoff, retry at most 3 times |

## Key Design Decisions
- Webhook handler deduplicates with a `processed_stripe_events` table (idempotency key = evt_id)
- Subscription listing uses cursor-based pagination (starting_after)
- All API keys are stored in AWS Secrets Manager, never in source code
- The staging environment is locked to the sk_test_ prefix only, and CI uses a different secret group

## Implementation Timeline
| Phase | Task | Duration |
|-------|------|----------|
| 1 | Auth setup + basic calls to create customers / subscriptions | 2 days |
| 2 | Webhook handler + idempotency deduplication | 2 days |
| 3 | Paginated listing + error handling + retry logic | 2 days |
| 4 | End-to-end testing in staging + monitoring alert setup | 1 day |
```
