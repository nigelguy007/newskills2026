# Example: Introducing E-Invoicing to a SaaS Subscription Platform

## Scenario

**Company**: Muguang Tech Co., Ltd. (沐光科技股份有限公司), Taipei
**Product**: A hybrid B2B + B2C subscription SaaS (marketing automation tool)
**Current state**:
- About 800 invoices issued per month: 650 B2C individual subscribers and 150 B2B business customers
- Still using paper uniform invoices (統一發票), issued manually by accounting
- The new CTO requires a full switch to e-invoicing by Q2 2026
- An engineer asks: "We're a SaaS platform. How do we issue invoices automatically when a subscription renews? Are B2B and B2C flows very different? How do we handle carriers (載具)?"

---

## Analysis

### Step 1: Confirm the business type and invoice format

| Customer type | Share | Invoice format | Tax ID (統編) required? |
|---------------|-------|----------------|------------------------|
| B2C individual subscribers | 650/month | Two-part e-invoice (二聯式電子發票) | No |
| B2B business subscribers | 150/month | Three-part e-invoice (三聯式電子發票) | Yes (buyer's Tax ID is mandatory) |

Muguang is a **hybrid** business, so both formats must be supported. For a subscription model, the trigger is automatic invoicing after each successful charge.

---

### Step 2: Choose an integration method

At 800 invoices per month, the volume is mid-range, and the requirement is full automation (issue the invoice right after the charge). Turnkey (batch upload) is ruled out because it does not suit real-time issuance.

| Option | Assessment |
|--------|------------|
| Turnkey | ✗ No real-time API trigger; manual batch uploads do not fit the subscription flow |
| Direct MOF API | ✗ Requires a large IT team to maintain certificates and rotate keys; too heavy for a 3-person engineering team |
| **Value-added service center API (ECPay 綠界)** | ✓ Full SDK, sandbox environment, real-time issuance, supports mixed B2B/B2C |

**Decision: integrate through the ECPay (綠界) value-added service center API.**

---

### Step 3: B2C carrier design

For the 650 B2C invoices per month, carrier information must be collected during checkout:

```
New fields on the checkout page:
  [ ] No carrier needed (platform keeps the invoice; eligible for the lottery)
  [x] Mobile barcode  →  enter /XXXXXXX (7 characters)
  [ ] Citizen Digital Certificate → enter 2 letters + 14 digits
  [ ] Donate invoice   → enter donation code (3-7 digits)
```

**Note**: The mobile barcode needs real-time format validation on the frontend (slash + 7 alphanumeric characters). It should also call the Ministry of Finance barcode verification API to confirm validity, so that a wrong carrier does not cause invoice issuance to fail.

---

### Step 4: B2B invoicing flow

For the 150 B2B invoices per month, the Tax ID is mandatory:

```
Business account settings page:
  Company Tax ID (統一編號): [________]  ← stored in account data
  Invoice title:             [________]  ← defaults to company name
  Invoice delivery email:    [________]
```

Charge succeeds → automatically fill in the Tax ID + company name → issue a three-part e-invoice → send the PDF to the designated email. B2B invoices **do not enter the lottery** and need no carrier field.

---

### Step 5: Invoice track application and number management

Muguang issues 800 invoices per month, so it must have 1,600 numbers on hand for each two-month period:

- Apply to the Ministry of Finance for invoice track ranges; applying for 3,000 at a time is recommended (to leave a buffer)
- Set up a **low-balance alert** in the system: automatically send a Slack notification when fewer than 200 numbers remain
- An invoice track is 2 letters + 8 digits, assigned by the MOF, and **cannot be generated on your own**

---

### Step 6: Void and allowance scenarios

Common refund scenarios for a subscription SaaS:

| Scenario | Handling | Time limit |
|----------|----------|------------|
| Subscription canceled within the current period (refund) | Void the original invoice (void) + reissue or not | Within the same two-month period |
| Cross-period refund (refunding a prior period's charge) | Issue an allowance (折讓單); cannot void directly | After the period has ended |
| Wrong amount entered | Void + reissue (void-and-reissue) | Within the same two-month period |

**The cross-period refund is the most common pitfall**: many engineers call the void API directly, but once the two-month deadline has passed, the platform rejects the void and the allowance process must be used instead.

---

### Step 7: Reconciliation process design

```
Daily schedule (2:00 AM):
  1. Pull the list of invoices issued that day from the ECPay API
  2. Compare against orders already invoiced in the local database
  3. If there are discrepancies → write to discrepancy_log and trigger an alert
  4. Output a daily reconciliation report for finance

Every two months (before filing):
  1. Export bimonthly invoice totals: sales amount and tax amount
  2. Match against the fields of Form 401 (401表格)
  3. Confirm that voided invoices are reflected on the MOF platform
```

---

## Result

# E-Invoice Implementation Plan: 沐光科技股份有限公司

## Current State
- Business type: B2B + B2C Both
- Current invoicing: Paper (uniform invoices issued manually)
- Transaction volume: 800 invoices/month (B2C 650, B2B 150)

## Integration Method
- Method: API (value-added service center)
- Provider: 綠界科技 ECPay
- Rationale: A subscription model needs real-time invoicing; at 800 invoices/month, maintaining the certificate infrastructure required for Direct API is not worthwhile; ECPay has a full SDK supporting mixed B2B/B2C invoicing

## Implementation Checklist
- [ ] Register on the MOF platform (Ministry of Finance E-Invoice Integrated Service Platform)
- [ ] Apply for an ECPay AppID and complete merchant review
- [ ] Add carrier selection fields to the checkout page (mobile barcode / Citizen Digital Certificate / donation code)
- [ ] Mobile barcode format validation + integration with the MOF barcode verification API
- [ ] Add Tax ID / invoice title fields to the B2B account settings page
- [ ] Subscription charge webhook → automatically trigger the invoicing API
- [ ] Apply for invoice tracks and set a low-balance alert (below 200)
- [ ] Implement the allowance flow (cross-period refunds)
- [ ] Sandbox testing: B2C issuance, B2B issuance, void, allowance
- [ ] Launch the daily reconciliation schedule
- [ ] Production go-live
- [ ] Document the bimonthly Form 401 filing reconciliation process

## Timeline
| Phase | Duration | Milestone |
|-------|----------|-----------|
| Registration | 1-2 weeks | ECPay AppID issued |
| Development | 3 weeks | Full B2B/B2C issuance, void, and allowance flows implemented |
| Testing | 1-2 weeks | Sandbox: mobile barcode / Tax ID / donation code scenarios all pass |
| Go-live | 1 day | First live e-invoice issued |
| Steady-state | Ongoing | Daily reconciliation, bimonthly filing |

I kept the source's opening line ("Based on SKILL.md, I'll write the example document directly") and the outer ```markdown fence out of the translation. The file has no frontmatter, so I added none. Two terms I rendered from context: 載具 as "carrier" and 折讓單 as "allowance". Otherwise I left the structure and fence count as they were.
