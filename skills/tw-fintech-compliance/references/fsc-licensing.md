# FSC Licensing Application Guide

Specific guidance on the licensing process of the Financial Supervisory Commission (金融監督管理委員會, FSC). This document focuses on **application procedures, document checklists, capital requirements, and common reasons for rejection**. It does not repeat the architecture overview in SKILL.md.

---

## Core Principle: LICENSING FIRST

```
IRON LAW: Operating without a license is a criminal offense.
Article 44 of the Act Governing Electronic Payment Institutions:
imprisonment of up to 3 years or detention,
and a fine of up to NT$10 million may also be imposed.
```

---

## License Type Quick Reference

| License Type | Governing Law | Minimum Paid-in Capital | Responsible Unit | Standard Review Timeline |
|---------|---------|------------|--------|------------|
| Electronic payment institution license | Act Governing Electronic Payment Institutions | NT$500 million | FSC Banking Bureau | 12–18 months |
| Third-party payment service provider registration | Regulations Governing Third-Party Payment Service Providers | NT$5 million | FSC Banking Bureau | 1–3 months |
| VASP registration | Regulations Governing Virtual Asset Service Providers | Not specified (in practice, NT$10 million or more is recommended) | FSC Securities and Futures Bureau | Under review (since 2024) |
| Investment advisory license | Securities Investment Trust and Consulting Act | NT$20 million | FSC Securities and Futures Bureau | 6–12 months |
| Crowdfunding platform (equity-based) | Regulations Governing the Establishment of Securities Firms | NT$100 million | FSC Securities and Futures Bureau | 9–12 months |

---

## Electronic Payment Institution License: Full Application Process

### Step 0: Pre-Application (3–6 months)

Before formal filing, the FSC Banking Bureau offers **pre-filing consultation**.

```
Consultation method:
1. Submit a written consultation request to the Banking Bureau's Division 3
2. Items to explain:
   a. The scope of the electronic payment services you plan to offer
   b. An overview of the business process (fund flow diagram)
   c. Shareholder structure and source of capital contributions
3. The consultation result is not binding, but it can confirm:
   - Whether you fall within the definition of electronic payment
   - Whether you need an electronic payment license or only a third-party payment registration
   - Key supervisory focus areas
```

**Decision point: Does your app need "stored value"?**

```
Can users pre-deposit an amount in your system and spend or transfer it later?
├── YES → Electronic payment institution license (NT$500M capital, 12-18 months)
└── NO  → Third-party payment registration (NT$5M capital, 1-3 months)

Definition of "stored value" (Article 3 of the Act Governing Electronic Payment Institutions):
Data with monetary value that is stored and transferred on electronic devices,
for consumers to use for payment or transfers.
```

### Step 1: Preparation Application (approval to prepare establishment, approx. 3–6 months)

**Required documents:**

```
A. Basic company documents
   □ Promoter roster (including residence, occupation, and shareholding percentage)
   □ Declarations from promoters and directors of no adverse credit record
   □ Draft articles of incorporation
   □ Minutes of shareholders' meeting (if already established)

B. Business plan (the most critical document)
   □ Description of service scope and business model
   □ Fund flow diagram (including clearing and settlement structure)
   □ Risk management mechanisms
   □ Consumer protection measures
   □ Information system security plan
   □ Three-year financial projections (including income projections and cash flow statement)

C. Capital planning
   □ Proof of shareholders' capacity to contribute capital (financial statements or proof of financial means for the past three years)
   □ Declaration of lawful source of funds
   □ Timeline for reaching paid-in capital of NT$500 million
```

**Common deficiencies in business plans (the most frequent reasons the FSC returns applications):**

```
❌ Unclear fund flow diagram
   → Must show: consumer → your system → merchant/payee,
     with the clearing time and the account-holding institution at each node

❌ Risk management is merely formal
   → Must specify: transaction monitoring thresholds, STR (suspicious transaction report) trigger conditions,
     and cybersecurity incident response procedures (including the deadline for notifying the FSC)

❌ Overly optimistic financial projections
   → Must rest on reasonable assumptions; the FSC will compare against industry data

❌ Insufficient consumer protection measures
   → Must explain: dispute handling process, trust arrangement for reserve funds (or bank guarantee)
```

### Step 2: Formal Establishment Registration (1–2 months)

After approval to prepare establishment:

```
1. Complete corporate registration (Department of Commerce, Ministry of Economic Affairs)
2. Pay in the full NT$500 million of paid-in capital
3. Obtain a bank capital verification report
4. Complete the drafting of internal AML/CFT rules
5. Complete the information system build-out (including DR (disaster recovery) backup)
```

### Step 3: Formal License Application (approval of license, approx. 6–12 months)

**Additional documents (on top of the preparation-stage documents):**

```
□ Company registration certificate
□ Roster of directors and supervisors, and declarations of eligibility
□ Fit-and-proper information for responsible persons (education, work experience, no criminal record)
□ Information system security review report (penetration testing must be outsourced)
□ AML/CFT compliance procedures manual (including KYC/CDD operating rules)
□ Consumer protection implementation measures
□ Reserve fund management measures (trust agreement or safeguarding mechanism)
□ Outsourcing management measures (if applicable)
```

**Reserve fund safeguarding mechanism (choose one):**

```
Option A: Trust
└── Sign a trust agreement with a trust company
└── Reserve funds are placed entirely in trust with the trustee bank
└── Cost: trust administration fee of approx. 0.02–0.05% p.a.

Option B: Bank guarantee
└── The bank issues a letter of guarantee
└── Reserve funds are held in a segregated account at the bank
└── Cost: as agreed with the bank

FSC position: Option A (trust) is more readily accepted and carries a lower risk of rejection.
```

### Step 4: Ongoing Obligations After Commencing Operations

```
Periodic reporting:
├── Monthly report: by the 15th of the following month, business statistics
├── Quarterly report: by the end of the first month of the following quarter, financial statements
└── Annual report: by April 30 of the following year, audit report

Changes requiring prior application:
├── Material business changes (adding service items) → prior application required
├── Changes to directors/supervisors → approval required
└── Capital adjustments → application and approval required
```

---

## Third-Party Payment Service Registration: Full Process

### Confirming Eligibility

```
Third-party payment = payment collection and disbursement agency service, and:
✓ Does not hold consumer funds for more than T+2 business days
✓ No stored-value function
✓ Does not offer P2P transfers
✓ Per-transaction limit: NT$30,000 (individual) / NT$100,000 (business)
```

### Registration Document Checklist

```
□ Company registration documents
□ Proof of identity of the representative
□ Business description (service scope, fund flow)
□ Description of the customer fund segregation mechanism (segregated account plan)
□ Consumer complaint handling procedures
□ AML declaration (simplified version)
□ Description of basic information security measures
```

### Third-Party Payment vs. Electronic Payment: Decision Tree

```
Does your service involve any of the following?
│
├── Users can store value (pre-deposit amounts)?        → Electronic payment license
├── Users can make P2P transfers?                       → Electronic payment license
├── Single transaction exceeds NT$30,000 (individual)?  → Electronic payment license
└── None of the above                                   → Third-party payment registration

Note: If you "upgrade" from third-party payment to electronic payment functionality,
      you must first obtain an electronic payment license before launching the new features.
```

---

## VASP Registration (2024+ Rules)

### Registration Conditions

In 2024 the FSC issued the "Regulations Governing Virtual Asset Service Providers," requiring the following operators to register:

```
VASP services requiring registration:
├── Virtual asset exchanges (order matching)
├── Virtual asset custody services
├── Virtual asset transfer services (other than for personal use)
└── Virtual asset derivatives trading (an additional futures license may be required)

Exemptions (interim provisions):
├── Pure technology service providers (do not directly hold customer assets)
└── Offshore VASPs (but they are prohibited from actively marketing to Taiwan users)
```

### Core VASP Registration Documents

```
A. AML/CFT-specific documents (the top priority)
   □ Anti-money laundering and counter-terrorist financing operating rules
   □ Customer due diligence (CDD) procedures
   □ Travel Rule compliance plan for virtual asset transfers
       (per FATF Recommendation 16)
   □ Description of the transaction monitoring system (on-chain analytics tools)
   □ STR filing procedures

B. Custody of customer assets
   □ Mechanism for segregating customer assets from company assets
   □ Cold wallet / hot wallet management policy
   □ Private key management procedures (multi-signature required)

C. Technical security
   □ Smart contract security audit report (if applicable)
   □ Penetration test report
   □ Business continuity plan (BCP)
```

### Travel Rule Compliance Requirements

VASPs must comply with the FATF Travel Rule (Taiwan has incorporated it into its AML regulatory framework):

```
Trigger: a single virtual asset transfer ≥ USD 1,000 (or equivalent)

The sending VASP must transmit:
├── Originator: name, account number, address (or national ID number, or date and place of birth)
└── Beneficiary: name, account number

Compliance methods (choose one):
├── Join a Travel Rule network such as TRUST or Sygna Bridge
├── Use the OpenVASP protocol
└── Bilateral agreement (suitable between large institutions)

⚠️ If the counterparty is not a registered VASP (Unhosted Wallet):
   enhanced due diligence (EDD) must be performed
```

---

## Regulatory Sandbox Application (Financial Technology Innovation Experimentation)

### When It Applies

```
The sandbox is not a shortcut. Apply only in these situations:

✓ The business model is genuinely innovative and no framework exists under current regulations
✓ You need to validate compliance feasibility through a small-scale test
✓ You have a clear plan for the subsequent path to obtaining a license

✗ Not suitable: a corresponding license type exists but you do not want to apply for it
✗ Not suitable: using it to reduce compliance costs
✗ Not suitable: offshore operators circumventing Taiwan license requirements
```

### Core Elements of a Sandbox Application

```
1. Innovation description
   - How current regulations create an obstacle (cite specific provisions)
   - The essential differences from existing services

2. Experiment plan
   - Test scope: user cap, transaction volume cap, geographic scope
   - Test period: up to 18 months (extension of up to 36 months may be requested)
   - Definition of success metrics

3. Consumer protection
   - Loss compensation mechanism (if the experiment fails)
   - Information disclosure rules
   - Exit mechanism

4. Exit Plan
   One of the following is required:
   ├── Obtain a full license and commercialize formally
   └── Orderly termination of service (including customer notification and fund return procedures)
```

### Obligations That Still Apply After Sandbox Approval

```
❌ Not exempted by the sandbox:
   - AML/CFT obligations (the Money Laundering Control Act still applies in full)
   - Personal Data Protection Act
   - Consumer Protection Act
   - Criminal fraud-related laws

✅ Exempted by the sandbox:
   - License/registration requirements (during the experiment period)
   - Minimum capital requirements (determined by the FSC case by case)
   - Certain business restrictions (depending on the approved scope)
```

---

## Capital Planning: Practical Calculation

### Example Capital Timeline for an Electronic Payment Institution

```
Assumption: Company A plans to apply for an electronic payment institution license
Target capital: NT$500 million (statutory minimum)

Suggested phasing:
Year 0 (preparation application): pay in NT$100 million (to show good faith)
Year 1 (before formal application): increase capital to NT$300 million
Year 1 Q4 (formal application): increase capital to NT$500 million (obtain a bank verification report)

Documents proving shareholders' capacity to contribute:
├── Individual shareholders: comprehensive income tax returns for the past 3 years + deposit/investment proof
├── Corporate shareholders: financial statements audited by a CPA for the past 3 years
└── Offshore shareholders: parent company financial statements (with Chinese translation attached)
```

### Capital Ratio Requirements (Ongoing Supervision)

```
After licensing, an electronic payment institution must maintain:
├── Own capital ÷ risk-weighted assets ≥ 10% (similar to the bank capital adequacy ratio concept)
└── Reserve funds (customer stored-value balances) must be 100% safeguarded (trust or guarantee)

Reserve fund safeguarding calculation:
Safeguarded amount = Σ (current stored-value balances of all users)
Calculated daily; any shortfall must be made up immediately
```

---

## Application Timeline Overview

```
Electronic payment institution license (optimistic scenario):

Month  1-3: Pre-filing consultation, confirm business scope
Month  4-9: Prepare the preparation application (the business plan is the core)
Month 10: File the preparation application
Month 13-16: FSC reviews the preparation application (including supplemental submissions)
Month 17: Obtain approval to prepare establishment
Month 18-21: Complete company registration, pay in capital, build systems
Month 22: File the formal license application
Month 25-34: FSC reviews the formal application (including on-site examination)
Month 35: Obtain formal license → commence operations

⚠️ The actual timeline is often extended by the number of supplemental submissions.
   Industry average: about 2-3 years from preparation to commencing operations.
```

---

## Guidance on Choosing Compliance Counsel

```
For Taiwan fintech license applications, look for a law firm with the following expertise:

Required:
□ A track record of helping clients obtain electronic payment or Banking Bureau-related licenses
□ Familiarity with the FSC Banking Bureau's review process and preferred document formats
□ Experience drafting internal AML/CFT rules

Plus factors:
□ Former FSC official background (understands review priorities)
□ Experience with VASP/cryptocurrency regulation (new 2024+ rules)

Fee reference (market rates, for reference only):
├── Full electronic payment application advisory: NT$3–8 million
├── Third-party payment registration: NT$300,000–800,000
└── VASP registration: NT$500,000–1.5 million (rules are still taking shape)

⚠️ This document is educational reference material
   and does not constitute legal advice. Be sure to retain counsel before filing a formal application.
```

---

## Summary of Common Rejection Reasons

| Rejection Reason | Frequency | Resolution |
|---------|---------|---------|
| Fund flow in business plan unclear | High | Draw a detailed fund flow diagram, marking clearing time points |
| Inadequate reserve fund safeguarding mechanism | High | Obtain a letter of intent from a trust company in advance |
| AML procedures manual too generic | High | Follow the FSC's published templates and add specific thresholds |
| Directors/responsible persons fail fit-and-proper requirements | Medium | Confirm early; those with criminal records need a legal opinion |
| Source of capital cannot be explained | Medium | Offshore funds require proof of lawful remittance |
| Inadequate information security planning | Medium | Outsource penetration testing and obtain the report in advance |
| Financial projections inconsistent with business scale | Low | Project conservatively and attach assumptions |
