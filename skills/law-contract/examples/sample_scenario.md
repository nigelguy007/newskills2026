I have no tool available to write files directly, so here is the full content of `law-contract/examples/sample_scenario.md`. Please save it as is:

---

```markdown
# Example: SaaS Subscription Contract Review — Taiwanese Startup vs. U.S. Data Platform Vendor

## Scenario

**User situation:**
TechFlow Inc. (a Taiwanese startup, Unified Business No. (統編) 83921047, 45 employees) is evaluating the enterprise data analytics platform from U.S.-based DataNexus Corp. The annual fee is USD 48,000 (USD 4,000 billed monthly) on a 2-year term. The DataNexus sales rep sent over a 12-page "Standard Enterprise Agreement v3.2" and wants it signed and returned by this Friday.

The user asks: "Is there anything I should watch out for in this contract? The sales rep says it's a standard contract, so it should be fine, right?"

---

## Analysis

### Step 1 — Identify the Parties

- **Party A (Customer)**: TechFlow Inc. — the contract says `TechFlow Inc., a Taiwan corporation`, but the registered name of the company in Taiwan is "科流股份有限公司" (Keliu Co., Ltd.). The English name TechFlow Inc. may not be the registered name, so the contracting entity needs to be confirmed.
- **Party B (Vendor)**: DataNexus Corp., a Delaware corporation.
- **Signatory**: Confirm that TechFlow's signatory is authorized (requires a board resolution or authorization under the articles of incorporation).

**Risk**: If TechFlow Inc. is not the officially registered name, the validity of the contract may be open to question.

---

### Step 2 — Understand the Transaction

TechFlow pays USD 48,000/year and receives:
- A license to use the DataNexus platform (up to 20 accounts)
- Standard technical support (weekdays 9-5, 24-hour response SLO)
- A data storage cap of 500 GB

DataNexus provides: platform access, maintenance, and security compliance (SOC 2 Type II).

---

### Step 3 — Check the Four Elements

| Element | Status | Notes |
|------|------|------|
| **Offer** | ✅ | Clear scope of services, price, and term |
| **Acceptance** | ✅ | Acceptance upon signature by both parties |
| **Consideration** | ✅ | TechFlow pays ↔ DataNexus provides services |
| **Legality** | ✅ | Lawful SaaS service; the cross-border transaction complies with regulations |

All four elements are present; the contract is formally valid.

---

### Step 4 — Clause-by-Clause Review

| Clause | Present? | Assessment | Risk Level |
|------|---------|------|---------|
| Scope | Y | Cap of 20 accounts and 500 GB is clear; but "API access" is not included, so any later API need would cost extra | 🟡 |
| Payment | Y | Prepaid at the start of each month; 1.5%/month interest charged after 15 days overdue; no mechanism to suspend payment during a dispute | 🟡 |
| Term & Termination | Y | **2-year auto-renewal; written notice of non-renewal required 90 days before expiry**; no termination-for-convenience clause | 🔴 |
| Liability | Y | DataNexus's liability cap is "fees paid in the past 3 months" ≈ USD 12,000; TechFlow's liability to indemnify is **uncapped** | 🔴 |
| Indemnity | Y | TechFlow must indemnify DataNexus for all claims arising from "TechFlow's use of data"; one-way | 🔴 |
| IP Ownership | Y | Data uploaded by TechFlow belongs to TechFlow; but "Aggregated & Anonymized Data" may be used by DataNexus for product improvement | 🟡 |
| Confidentiality | Y | 5-year confidentiality period; but the "Necessary for business operations" exception is overly broad | 🟡 |
| Non-compete | N | None; normal, since customer-side contracts usually don't include this clause | 🟢 |
| SLA | Y | 99.5% uptime SLO; breach only earns a refund of a share of that month's fees (max 10%); no termination right | 🟡 |
| Dispute Resolution | Y | **Delaware courts have jurisdiction and Delaware state law applies**; TechFlow would have to litigate in the U.S. | 🔴 |
| Force Majeure | Y | Standard clause, covering pandemics and government action; reasonable | 🟢 |

---

### Step 5 — Red Flag Summary

1. **Auto-renewal + 90-day notice period** (Section 4.2): The contract expires on 2027-04-30, so notice of non-renewal must be sent no later than **2027-01-30**. Missing it automatically locks the company in for another 2 years.
2. **Uncapped liability for TechFlow** (Section 9.3): The vendor's liability is capped at USD 12,000, while the customer's is unlimited. If a TechFlow employee uploads data containing third-party intellectual property, DataNexus can claim all of its losses from TechFlow.
3. **One-way indemnification clause** (Section 10.1): Only TechFlow must indemnify DataNexus; there is no reciprocal indemnity (e.g., for TechFlow's losses caused by a security incident on the DataNexus platform).
4. **Delaware jurisdiction** (Section 14): Litigating in the U.S. is extremely costly for a Taiwanese company, effectively giving up legal recourse.
5. **Anonymized data use** (Section 7.4): TechFlow's usage data may contain commercially sensitive information (such as customer analytics patterns), which DataNexus could use to train competing features.

---

## Result

# Contract Review: DataNexus Enterprise Agreement v3.2

## Parties
- Party A: TechFlow Inc. (confirm whether the English name is the officially registered name)
- Party B: DataNexus Corp. (Delaware)

## Deal Summary
TechFlow obtains a 2-year license to the DataNexus data analytics platform (20 accounts, 500 GB) for USD 48,000/year.

## Clause Review
| Clause | Present? | Assessment | Risk Level |
|--------|---------|-----------|-----------|
| Scope | Y | API access not included; overage fees undefined | 🟡 |
| Payment | Y | Late interest rate of 1.5%/month is high; no dispute suspension mechanism | 🟡 |
| Termination | Y | Auto-renewal + 90-day notice period; mark the calendar immediately | 🔴 |
| Liability | Y | Vendor cap USD 12,000; customer uncapped | 🔴 |
| IP | Y | Anonymized data use clause is broad | 🟡 |
| Non-compete | N | Normal; no concern | 🟢 |

## Red Flags
1. **Section 4.2**: Auto-renewal + 90-day notice period → mark **2027-01-30** on the calendar right away as the last notice date
2. **Section 9.3**: Uncapped liability for TechFlow → request a reciprocal cap (suggested: total contract value, USD 96,000)
3. **Section 10.1**: One-way indemnification → request a change to "mutual indemnification"
4. **Section 14**: Delaware jurisdiction → negotiate for arbitration in a third location agreed by both parties (e.g., SIAC in Singapore) or Taiwanese courts
5. **Section 7.4**: Confirm whether the data TechFlow uploads contains customers' personal data; if so, confirm that DataNexus complies with Taiwan's Personal Data Protection Act (PDPA) and the GDPR (if there are EU customers)

## Recommendations
1. **Must negotiate**: Section 9.3, add a reciprocal liability cap; Section 10.1, change to mutual indemnification; Section 14, change to SIAC arbitration
2. **Recommended to negotiate**: Section 4.2, shorten the notice period to 30 days; Section 7.4, add an explicit restriction that data may "not be used to train competing AI models"
3. **Act immediately**: Confirm TechFlow's legal English name; confirm the signatory's authorization documents; mark 2027-01-30 on the calendar as the non-renewal notice deadline
4. **Legal consultation**: This analysis is an educational assessment; before signing, have a lawyer experienced in cross-border SaaS contracts review Sections 9, 10, and 14

> ⚠️ A "standard contract" means it favors the vendor, not that it is fair to the customer. All three 🔴 clauses above are negotiable.
```

---

Design notes:

- **Scenario**: A Taiwanese startup buying a U.S. SaaS product is one of the most common real-world situations
- **Concrete figures**: USD 48,000/year, 90-day notice period, USD 12,000 liability cap, 2027-01-30 deadline
- **Four 🔴 risks**: These correspond to the risk types explicitly named in SKILL.md (auto-renewal, one-way indemnification, unlimited liability, offshore jurisdiction)
- **Taiwan-specific touches**: Adds the Personal Data Protection Act (PDPA), the legal-name issue, and SIAC arbitration as an alternative
- **Matches the Output Format**: Fully reproduces the table and paragraph structure of SKILL.md
