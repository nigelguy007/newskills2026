```markdown
# Example: Privacy Compliance Assessment for a Taiwan SaaS Startup Before Expanding into the EU Market

## Scenario

**Company:** Medinote Inc. (美帝諾科技)
**Product:** A clinic management SaaS for medical institutions, with online appointment booking, medical record management, and billing
**Background:**
The company currently serves 320 clinics in Taiwan, with roughly 850,000 active patient records per month. In Q3 2026 it plans to enter the Dutch and German healthcare markets, with a goal of signing 50 European clinic customers. The CTO messages Legal:

> "We're planning to launch in Europe and need to know what GDPR requires of us. All our data is currently stored in AWS ap-northeast-1 (Tokyo). Can European customers' data stay there? Also, our marketing team wants to send a promotional EDM (email direct mail) to the entire historical patient list. Is that OK?"

## Analysis

### Step 1 — Confirm the Scope of Applicable Law

**Taiwan PDPA:** Already applies. The 850,000 patient records are "medical records and healthcare" sensitive personal data, which is subject to the stricter rules of PDPA Article 6 and, in principle, requires **written consent**.

**GDPR:** Applies as soon as the company serves Dutch or German clinics and their patients, regardless of where the servers are. Health data is a **Special Category of Data** under GDPR Article 9; an ordinary legal basis is not enough, and the additional conditions in Art. 9(2) must be met.

> **Iron Law triggered:** The CTO asks "Can it stay in Tokyo?" → Establish the legal basis first, then discuss where the data is stored.

---

### Step 2 — Data Inventory

| Data Category | Specific Fields | Current Legal Basis (PDPA) | Current Legal Basis (GDPR) | Retention Period |
|---------|---------|---------------------|---------------------|---------|
| Patient identity | Name, date of birth, national ID number, phone number | Written consent (at appointment booking) | Not established | No clear policy |
| Medical records | Diagnosis codes, prescriptions, allergy history | Written consent (at appointment booking) | Not established | No clear policy |
| Billing data | National health insurance card number, last four digits of credit card, fee details | Written consent (at appointment booking) | Not established | No clear policy |
| Marketing list | Name, email, visit frequency | **No clear basis** | Not established | Retained permanently |
| System logs | IP, session token, usage time | Not assessed | Not established | 90-day rolling |

**Key finding:** The marketing list has no legal basis; at European launch, every category will lack a GDPR basis.

---

### Step 3 — Cross-Border Data Transfer Assessment

**Current state:** Data is stored in AWS ap-northeast-1 (Tokyo, Japan). Japan has received a GDPR **Adequacy Decision**, so the current architecture is **temporarily workable** for European customers, but:

- If data later moves to ap-southeast-1 (Singapore) or ap-east-1 (Hong Kong) → it must be reassessed, as neither has an EU adequacy decision
- **Taiwan PDPA cross-border:** Taiwan is not currently recognized by the EU as providing adequate protection. If European clinics' data is sent back to the Taiwan head office for processing (e.g., customer support, R&D), the company must apply to the competent authority of the destination country or confirm equivalent protection

**Recommendation:** Store European customer data in AWS eu-west-1 (Ireland, within the EU) → this eliminates the cross-border transfer problem and is the cleanest option.

---

### Step 4 — Direct Answers to the Three Questions

**Q1: Can European customers' data be stored in Tokyo?**
For now, yes (Japan has an adequacy decision), but we strongly recommend moving to eu-west-1, for these reasons:
1. Adequacy decisions can be revoked (there is historical precedent)
2. If other Asian nodes are needed later, the architecture becomes messy
3. GDPR technical safeguards (encryption at rest, access logging) are easier to certify for audit in an EU region

**Q2: Can we send a promotional EDM to the historical patient list?**
**No.** This is a double violation:
- **PDPA:** The purpose of collecting patient data was "medical treatment" (a specific purpose). Using it for marketing exceeds that purpose and violates the purpose limitation principle of PDPA §5. Patients never consented to marketing use.
- **GDPR (if European customers are included):** Using health data for direct marketing cannot rely on any Art. 9 exception and is plainly unlawful.
- **Additional risk:** Taiwan's draft Spam Prevention Act (《垃圾訊息防制法》) and existing consumer protection rules both require explicit consent for electronic marketing.

---

### Step 5 — Compliance Gap Summary

| Requirement | Status | Gap Description | Priority |
|---------|------|---------|--------|
| Legal basis (GDPR) | ✗ | All data categories lack a GDPR legal basis; health data needs an Art. 9(2) exception | H |
| Consent mechanism (GDPR) | ✗ | No GDPR-standard consent form; the existing Chinese-language consent form does not meet the "freely given, specific, informed" requirement | H |
| Data subject rights | ✗ | No DSAR (Data Subject Access Request) process; the system cannot export personal data in one click | H |
| Breach notification procedure | ✗ | No 72-hour notification SOP; no list of notification recipients (EU SA + Taiwan PPC) | H |
| Cross-border transfer | △ | The Tokyo node is workable for now, but the basis must be documented in writing; moving to an EU region is recommended | M |
| Deletion policy | ✗ | No retention periods defined; some data is kept permanently | M |
| Marketing list | ✗ | No legal basis; stop using it immediately | H |
| DPO appointment | ✗ | Large-scale processing of special category health data makes DPO appointment mandatory under GDPR Art. 37 | H |

---

## Result

# Privacy Compliance Assessment: Medinote Inc.

## Data Inventory

| Data Category | Specific Fields | Legal Basis | Purpose | Retention Period |
|---------|---------|---------|------|---------|
| Patient identity | Name, date of birth, national ID number, phone number | PDPA: written consent; GDPR: **to be established**, Art. 9(2)(h) medical purposes | Treatment management | Recommended 7 years (medical regulation requirement) |
| Medical records | Diagnosis, prescriptions, allergy history | PDPA: written consent; GDPR: **to be established** | Treatment records | Recommended 7 years |
| Billing data | Health insurance number, fee details | PDPA: written consent; GDPR: **to be established** | Billing and settlement | Recommended 5 years (tax) |
| Marketing list | Name, email | **No lawful basis** | Marketing (unlawful) | Stop using immediately and delete |

## Compliance Gaps

| Requirement | Status | Gap | Priority |
|---------|------|------|--------|
| GDPR legal basis | ✗ | All categories lack an Art. 6 + Art. 9(2) basis | H |
| Consent mechanism | ✗ | Existing consent form does not meet the GDPR standard | H |
| DPO appointment | ✗ | Mandatory for large-scale processing of health data | H |
| Data subject rights process | ✗ | No DSAR handling procedure or system support | H |
| Marketing list lawfulness | ✗ | No basis; stop immediately | H |
| Breach notification SOP | ✗ | No 72-hour notification process | H |
| Data retention policy | ✗ | No deletion schedule | M |
| Cross-border transfer documentation | △ | Tokyo is acceptable for now; recommend moving to eu-west-1 and adding documentation | M |

## Remediation Plan

1. **Immediate (must be done before launch)** — Appoint or outsource a DPO; draft a GDPR-compliant consent form (distinguishing ordinary data from special category health data) — Priority: H — Timeline: 4 weeks
2. **Before launch** — Build a DSAR response process (target: respond within 30 days); implement "data export" and "delete account" features — Priority: H — Timeline: 6 weeks
3. **Before launch** — Define a data retention policy (medical records 7 years, billing 5 years, logs 90 days); set up automatic deletion schedules — Priority: M — Timeline: 6 weeks
4. **Immediate** — Stop using the historical patient list for marketing; assess whether a notification to the PDPA competent authority (the Personal Data Protection Commission) is required — Priority: H — Timeline: 1 week
5. **Medium term** — Migrate European customer data to AWS eu-west-1; update the data flow diagram and ROPA (Records of Processing Activities) — Priority: M — Timeline: 12 weeks
6. **Medium term** — Establish a data breach notification SOP, including 72-hour EU SA notification, Taiwan competent authority notification, and customer notification templates — Priority: H — Timeline: 4 weeks

> **Disclaimer:** The above is educational guidance and does not constitute legal advice. A formal compliance review should be commissioned from a data protection lawyer or consultant qualified in both GDPR and Taiwan's PDPA.
```
