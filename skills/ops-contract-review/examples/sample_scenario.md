# Example: SaaS Data Analytics Platform Contract Review

## Scenario

**User question:**

> Our company (a mid-sized Taiwanese e-commerce business with annual revenue of about NT$300 million) is evaluating a US SaaS data analytics platform, DataPulse Inc. They sent us a service agreement with an annual fee of USD $48,000 and a 3-year term. The sales manager says the terms are "industry standard" and we can sign as is. I scanned the contract into a PDF. Please look it over and tell me what to watch out for.

**Summary of key contract terms (provided by the user):**

- Term: starts 2026-05-01 and runs 3 years; renews automatically for another 3 years unless written notice is given at least 90 days before expiry
- Payment: prepaid annually; the first year's USD $48,000 is due within 15 days of signing; non-refundable
- Liability cap: DataPulse's maximum liability is "3 months of service fees" (= USD $12,000)
- Indemnification: the customer must indemnify DataPulse for all costs arising from the customer's "improper use," including attorneys' fees; DataPulse's liability to the customer excludes indirect damages and lost profits
- Intellectual property: DataPulse may use data uploaded by the customer to "improve the services and train models," under an irrevocable license
- Termination: the customer may terminate early only if DataPulse is unable to provide the service for 30 consecutive days; DataPulse may terminate unconditionally on 30 days' notice, with no refund
- Data return: after termination, the customer must export its own data within 30 days; after that, DataPulse may delete all data
- Governing law: California law; disputes are arbitrated in San Francisco
- Confidentiality: DataPulse may share the customer's aggregated anonymized data with third parties

---

## Analysis

### Risk Review by Section

**1. Parties and Authority** — 🟢 Low risk
The contracting party is clearly identified (DataPulse Inc. is a Delaware corporation). We recommend confirming the signatory's title to avoid a later claim of lack of authority.

**2. Scope and Deliverables** — 🟡 Medium risk
The SaaS terms do not define an SLA threshold for "unavailability (downtime)" and say only that DataPulse will use "commercially reasonable efforts" to keep the service running. If DataPulse is down for 10 hours every month, that would not amount to being unable to provide service for "30 consecutive days," and the customer could not terminate early. We recommend requiring a defined 99.5% monthly uptime SLA with a corresponding compensation (service credit) mechanism.

**3. Payment Terms** — 🔴 High risk
- Annual prepayment is non-refundable, so the total exposure over 3 years is USD $144,000 (about NT$4.7 million)
- If DataPulse goes out of business or stops service in month 13, the customer has no way to recover the second year's fee it has already paid
- **Recommendation**: Ask for semi-annual payments, or add a clause providing a pro rata refund for unperformed months if DataPulse terminates the service

**4. Term and Termination** — 🔴 High risk (most severe)
Two major traps:

| Issue | Risk |
|------|------|
| Auto-renewal: written notice required 90 days before expiry | If you forget to give notice, you are locked in for another 3 years, potentially paying for 6 years in total |
| Asymmetric termination rights | DataPulse can exit on 30 days' notice; the customer can hardly exit at all |

**Immediate action**: On the day of signing, set a calendar reminder for 2029-01-31 (90 days before expiry).

**5. Liability and Indemnification** — 🔴 High risk
- **Liability cap of USD $12,000**: DataPulse would pay at most 3 months of fees, while the customer's annual exposure is USD $48,000
- **Asymmetric indemnification**: The customer must indemnify DataPulse without a cap (including attorneys' fees); DataPulse's liability to the customer is capped and excludes indirect damages
- **Consequence**: If a DataPulse data breach leads to regulatory fines against the customer or claims by the customer's own users, DataPulse pays at most USD $12,000 and the customer absorbs the rest
- **Recommendation**: Raise the liability cap to at least one year of contract value (USD $48,000); make the indemnification obligations mutual

**6. Intellectual Property** — 🔴 High risk
An "irrevocable license for model training" is a classic high-risk clause:

- The customer's transaction data and user behavior data could be used to train models, and the knowledge derived from those models could benefit competitors
- "Irrevocable" means DataPulse keeps this license even after the contract ends
- **Recommendation**: Delete the "train models" purpose, or limit it to "solely for improving the functionality of the Services"; state expressly that the license ends on termination of the contract

**7. Confidentiality** — 🟡 Medium risk
The clause allowing sharing of "aggregated anonymized data" with third parties is vague:
- How small a sample still counts as "aggregated"? If a competitor is also a DataPulse customer, could it back out your business scale from the aggregated data?
- **Recommendation**: Add language that "aggregated data must not identify the customer in any way," and require that third parties be bound by the same confidentiality obligations

**8. Dispute Resolution** — 🟡 Medium risk
California law with arbitration in San Francisco:
- Arbitration costs are high (AAA commercial arbitration filing fees start at USD $3,000), which makes small claims such as USD $12,000 uneconomical
- Cross-border arbitration carries high administrative costs for a mid-sized Taiwanese company
- **Recommendation**: If the venue cannot be changed, confirm whether you could actually defend a case if the arbitration language is English; you can also ask for a clause allowing expedited document-only arbitration for disputes under USD $50,000

---

## Result

# Contract Review: SaaS Service Agreement with DataPulse Inc.

## Overview
- Type: SaaS software service (data analytics platform)
- Value: USD $48,000/year, USD $144,000 in total (3 years)
- Term: 3 years from 2026-05-01, with auto-renewal

## Risk Assessment

| Area | Risk | Issue | Recommendation |
|------|------|-------|---------------|
| Scope | 🟡 | No specific SLA figures or compensation mechanism | Require 99.5% monthly uptime + service credit |
| Payment | 🔴 | Annual prepayment, non-refundable; total 3-year exposure of about NT$4.7 million | Switch to semi-annual payments; add a pro rata refund clause |
| Termination | 🔴 | 90-day auto-renewal notice period; asymmetric termination rights | Shorten the renewal notice period to 30 days; seek mutual termination rights |
| Liability | 🔴 | Liability cap of only USD $12,000; asymmetric indemnification | Raise the cap to USD $48,000; make indemnification mutual |
| IP | 🔴 | Irrevocable model-training license | Delete or narrow the license scope; license ends on termination |
| Confidentiality | 🟡 | "Aggregated anonymized data" is vaguely defined | Add a clause preventing re-identification |

## Red Flags

1. **Irrevocable IP license (§ 8.2)**: Customer data is used for model training, and the license survives termination of the contract. This means your competitively sensitive data could be available to DataPulse permanently
2. **Liability cap of USD $12,000 vs. annual fee of USD $48,000**: DataPulse's maximum liability equals only 3 months of fees, which is badly out of proportion to the customer's overall business risk
3. **Non-refundable annual prepayment + DataPulse's right to terminate unilaterally on 30 days' notice**: In theory, DataPulse could collect the second year's fee and then lawfully terminate 30 days later with no refund

## Negotiation Priorities

1. **IP clause**: Delete the "train models" license scope and change it to "solely for improving the Services," and state expressly that the license terminates automatically when the contract ends
2. **Liability cap**: Raise it from USD $12,000 to USD $48,000 (one year of contract value), and require mutual indemnification obligations
3. **Payment and refunds**: Switch to semi-annual payments; add a clause that "if DataPulse terminates early, prepaid fees for unperformed months will be refunded pro rata"

## Overall Risk: 🔴

**Recommendation: Do not sign until the contract is revised.**

On three core points (IP license, liability structure, and termination rights), this contract is heavily skewed in DataPulse's favor. The sales manager's claim that it is "industry standard" reflects DataPulse's industry standard, not a neutral market position. Given that the total 3-year contract value exceeds NT$4.7 million and that the contract includes an irrevocable IP license, we recommend consulting a business attorney experienced in cross-border SaaS contracts before negotiating.
