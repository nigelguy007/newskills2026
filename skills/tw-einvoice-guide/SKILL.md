---
name: tw-einvoice-guide
description: 'Explains Taiwan electronic invoices (電子發票): MOF platform integration, B2B versus B2C formats, carrier types such as mobile barcodes and donation codes, void and reissue, and bimonthly tax reconciliation. Use when setting up e-invoicing, asking how a carrier barcode works, or integrating with 財政部.'
metadata:
  category: WP-05 Taiwan Startups (台灣創業)
  tags:
  - taiwan
  - e-invoice
  - tax-compliance
  - integration
license: MIT
---

## When to use

- Setting up electronic invoices for a Taiwan B2C shop or POS
- Choosing a carrier type such as a mobile barcode or donation code
- Integrating with the 財政部 platform or a value-added service center API

# Taiwan E-Invoice System (電子發票)

## Framework

```
IRON LAW: E-Invoice Is Mandatory for Most B2C Businesses

Since 2019, businesses using 統一發票 must issue electronic invoices
through the 財政部電子發票整合服務平台. Paper invoices are being phased
out. Non-compliance triggers penalties and may affect 營業稅 filing.
```

### System Architecture

```
Your System (POS/ERP/E-commerce)
    ↓ API / Turnkey
財政部電子發票整合服務平台 (einvoice.nat.gov.tw)
    ↓
Consumer (via 載具: 手機條碼 / 自然人憑證 / App)
    ↓
國稅局 (tax reconciliation)
```

### Integration Methods

| Method | How It Works | Best For | Complexity |
|--------|-------------|----------|-----------|
| **Turnkey** | Install MOF-provided software, batch upload invoices | Traditional businesses, low volume | Medium |
| **API (value-added service center, 加值服務中心)** | Connect via a value-added service center API (e.g., ECPay (綠界), NewebPay (藍新)) | E-commerce, SaaS, high volume | Low-Medium |
| **Direct API** | Connect directly to MOF platform | Large enterprises with IT team | High |
| **POS integration** | POS vendor handles e-invoice natively | Retail, F&B | Low (vendor does it) |

### B2B vs B2C Invoice Differences

| Aspect | B2B (business to business, 營業人對營業人) | B2C (business to consumer, 營業人對消費者) |
|--------|-------------------|-------------------|
| Buyer info | Buyer's 統編 required | No 統編 (consumer) |
| Format | Triplicate (三聯式) | Duplicate (二聯式) |
| Tax display | Tax amount shown separately | Tax included in price |
| Carrier | N/A | 手機條碼, 自然人憑證, or membership carrier |
| Prize eligibility | No | Yes (prize drawing, 中獎機制) |

### Carrier Types (載具)

| Carrier | Code Format | Use Case |
|---------|-----------|----------|
| Mobile barcode (手機條碼) | /XXXXXXX (slash + 7 chars) | Most common consumer carrier |
| Citizen Digital Certificate (自然人憑證) | 2 letters + 14 digits | Government ID-linked |
| Membership carrier (會員載具) | Defined by business | Loyalty program integration |
| Donation code (捐贈碼) | 3-7 digits | Donate invoice to charity |

### Implementation Steps

**Phase 1: Registration**
1. Register on the MOF E-Invoice Integrated Service Platform (財政部電子發票整合服務平台)
2. Apply for a value-added service center (加值服務中心) AppID (if using API method)
3. Set up certificate and authentication

**Phase 2: Development/Integration**
4. Choose integration method (Turnkey vs API vs POS)
5. Implement invoice issuance: create, void, void-and-reissue
6. Implement carrier scanning (手機條碼 barcode)
7. Handle donation codes (捐贈碼)

**Phase 3: Testing**
8. Test in sandbox environment
9. Issue test invoices, verify on MOF platform
10. Test void/reissue flows

**Phase 4: Go-Live**
11. Switch to production environment
12. Monitor daily: match issued invoices vs MOF records
13. Bimonthly: reconcile with business tax (營業稅) filing (Form 401)

### Common API Flows

**Issue Invoice:**
```
POST /invoice → { seller_id, buyer_id (optional), items[], amount, tax, carrier_type, carrier_id }
→ Response: { invoice_number, invoice_date, random_code }
```

**Void Invoice:**
```
POST /invoice/void → { invoice_number, invoice_date, void_reason }
```

**Query Invoice:**
```
GET /invoice/{number} → { status, items, amount, carrier }
```

## Output Format

```markdown
# E-Invoice Implementation Plan: {Business}

## Current State
- Business type: B2B / B2C / Both
- Current invoicing: Paper / Partial e-invoice / None
- Transaction volume: {N}/month

## Integration Method
- Method: {Turnkey / API / POS integration}
- Provider: {加值中心 name, if applicable}
- Rationale: {why this method}

## Implementation Checklist
- [ ] MOF platform registration
- [ ] AppID obtained
- [ ] Integration developed
- [ ] Sandbox testing passed
- [ ] Carrier scanning implemented
- [ ] Donation code support
- [ ] Production go-live
- [ ] Reconciliation process documented

## Timeline
| Phase | Duration | Milestone |
|-------|----------|-----------|
| Registration | 1-2 weeks | AppID obtained |
| Development | 2-4 weeks | Integration complete |
| Testing | 1-2 weeks | Sandbox verified |
| Go-live | 1 day | First production invoice |
```

## Gotchas

- **Invoice number format is assigned by MOF**: You don't generate invoice numbers. The MOF assigns number ranges (invoice track, 字軌) that you request in advance. Run out of numbers = can't issue invoices. Request well ahead of time.
- **Void window is limited**: Invoices can be voided within the same bimonthly period. After the period closes, voiding requires a more complex process (allowance, 折讓).
- **Mobile barcode (手機條碼) scanning**: The barcode is a slash + 7 characters. Many POS scanners need configuration to read this format correctly. Test with real mobile barcodes.
- **Prize drawing (中獎)**: B2C e-invoices are automatically entered into the government lottery (uniform invoice prize redemption, 統一發票兌獎). Your system must support winner notification if the invoice was stored in a membership carrier.
- **Reconciliation is critical**: The MOF platform is the source of truth. If your system's invoice records don't match the platform, your business tax (營業稅) filing will have discrepancies. Reconcile daily.

## References

- For value-added service center (加值服務中心) API documentation, see `references/einvoice-api.md`
- For business tax (營業稅) filing reconciliation, see the tw-tax-basics skill

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
