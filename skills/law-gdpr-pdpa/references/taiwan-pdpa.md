# Taiwan PDPA Implementation Guide

A compilation of Taiwan's Personal Data Protection Act (PDPA, 個資法) enforcement rules, competent-authority interpretations and practical case law. This document focuses on how to implement compliance in practice, and does not repeat the statute comparison table in SKILL.md.

---

## 1. Specific Purposes and Legal Basis

The core logic of Taiwan's PDPA differs from the GDPR's "lawful basis": **every collection of personal data must correspond to a statutory "specific purpose" (特定目的)**, and use beyond that purpose is prohibited in principle.

### Specific Purpose Codes (Common)

The list of specific purposes published by the Ministry of Justice currently has more than 200 items. The codes below are common in digital services:

| Code | Name | Typical scenario |
|------|------|---------|
| 040 | Marketing | Sending newsletters, push notifications |
| 063 | Collection, processing and use of personal data by non-government agencies under statutory obligations | Regulatory filings, KYC |
| 069 | Contract, quasi-contract or other legal relationship matters | E-commerce order processing |
| 090 | Consumer and customer management and services | Customer service systems, CRM |
| 091 | Consumer protection | Returns and exchanges, dispute handling |
| 111 | Employment, appointment, retirement management and related benefits | HR systems |
| 148 | Online shopping and other e-commerce services | Core e-commerce business |
| 152 | Advertising or commercial activity management | Ad placement, retargeting |
| 157 | Investigation, statistics and research analysis | User research, A/B testing |

**Practical rule**: A single processing activity can be registered under multiple specific purposes, but purposes cannot be added after the fact. When building a data inventory, confirm the specific purpose code for every record first.

### Three Paths to Lawful Collection

```
Path 1: Written consent of the data subject
  └─ Applies to: sensitive data, use beyond the original purpose
  └─ Format requirement: clear notice, a recognizable expression of consent

Path 2: Expressly permitted by law
  └─ Applies to: tax filings, labor insurance enrollment, court orders
  └─ No separate consent needed, but the notice obligation still applies

Path 3: Public agency performing statutory duties / non-government agency with a contractual relationship with the data subject
  └─ Applies to: service performance (shipping an order)
  └─ Data use must not exceed what the contract requires
```

---

## 2. Notice Obligation: When, and What to Disclose

Article 8 of the PDPA requires that, **at the time of collection**, the data subject be informed of the following:

1. The name of the collecting agency (the non-government agency)
2. The purpose of collection (corresponding to the specific purpose code)
3. The categories of personal data
4. The period, area, recipients and manner in which the personal data will be used
5. The rights the data subject may exercise under Article 3, and how to exercise them
6. The effect on the data subject's rights and interests if they do not provide the personal data

### Notice Template (Required Section of a Website Privacy Policy)

```markdown
【Notice on the Collection of Personal Data】

1. Collecting agency: {Company name} (Unified Business Number: {number})
2. Purposes of collection:
    - Consumer and customer management and services (Specific Purpose No. 090)
    - Online shopping and other e-commerce services (Specific Purpose No. 148)
    - Marketing (Specific Purpose No. 040) *separate consent required
3. Categories of data: Name, email, shipping address, transaction records, browsing behavior
4. Period of use: From the date of collection until {N} years after the contract relationship ends; marketing use continues until consent is withdrawn
5. Area of use: Within the territory of the Republic of China (Taiwan)
6. Recipients and manner of use:
    - Logistics providers (to the extent necessary to fulfil the contract)
    - Payment providers (payment processing)
    - Marketing service providers (separate consent required)
7. Rights you may exercise:
    Inquiry, review, obtaining a copy, supplementation or correction, cessation of collection, processing or use, and deletion
    How to exercise: {contact email or form URL}
8. Effect of not providing data: If you refuse to provide your name and address, we will be unable to deliver your goods.
```

> **Note**: The marketing purpose (040) must be one that the data subject can decline individually; it cannot be bundled with the consent for data required to provide the service.

---

## 3. Enhanced Requirements for Sensitive Personal Data

The following categories receive special protection under Article 6 of the PDPA. **Collection is prohibited in principle**, and exceptions must meet strict conditions:

| Sensitive category | Description | Exceptions allowing collection |
|---------|------|------------|
| Medical and health | Medical records, diagnosis records, genetic information | Medical institutions carrying out medical services; written consent |
| Criminal records | Criminal investigations, criminal judgments | Statutory duties of public agencies; written consent |
| Sex life | Sexual orientation, sexual conduct | Written consent |
| Medical records | Same as medical and health | Same as above |
| Labor union | Labor union membership | Performance of duties as required by law |
| Race | Ethnic background | Written consent |

**Practical pitfalls**:

- An app collecting health data (step counts, heart rate) → counts as sensitive data and requires written consent
- A member filling in a "vegetarian preference" → may indirectly reveal religious belief (itself sensitive), so it needs to be assessed
- A device camera recognizing faces for identity verification → there is no express rule on biometrics yet, but competent-authority interpretations tend to treat them like sensitive data

---

## 4. SOP for Responding to Data Subject Rights

Article 3 of the PDPA grants data subjects six rights, and a business must be able to respond within a reasonable time.

### Response Deadlines and Fee Rules

| Item | Statutory requirement | Practical recommendation |
|------|---------|---------|
| Response deadline | Article 13: within 15 days (may be extended to 30 days for complex cases) | Set an internal SLA: 7 days for simple cases, 15 days for complex cases |
| Fees | May charge a reasonable fee to cover necessary costs | Recommend the first request be free, with a copying fee for later copies |
| Agents | May act through a statutory representative or a written power of attorney | Verify the power of attorney and identity documents |

### Rights Request Handling Flow

```
Request received
    │
    ▼
1. Identity verification (must match the account data, or a government-issued ID must be provided)
    │
    ▼
2. Confirm the request type:
   Inquiry/review → Export the relevant data, de-identifying any unrelated third-party data
   Supplement/correction → Verify, then update, keeping records from before and after the correction
   Cease collection/processing/use → Stopping marketing use takes effect immediately; for core services, explain why they cannot be stopped
   Deletion → Check whether a statutory retention obligation applies (e.g. invoices 5 years, labor data, KYC data)
    │
    ▼
3. If a statutory retention obligation applies, deletion may be refused, but the reason and retention period must be disclosed
    │
    ▼
4. Reply in writing (email included) within 15 days
    │
    ▼
5. Record the request date, reply date and outcome (for audit)
```

### Situations Where a Request May Lawfully Be Refused

A business may refuse a request under the proviso to Article 10, but must state the reason for refusal:

- It would impede national security, or diplomatic or military secrets
- It would impede criminal investigation or litigation
- It would impede the public interest
- **It would impede a major interest of a third party** (most common: a deletion request that involves litigation evidence)
- The data subject appears to be exercising the right with fraudulent or improper intent

---

## 5. Cross-Border Transfers (Overseas Data Transfers)

### Article 21 of the PDPA

The competent authority (the National Development Council) may restrict cross-border transfers in the following circumstances:

1. Major national interests are involved
2. An international treaty or agreement contains special provisions
3. The recipient country's level of protection is inadequate
4. The transfer is routed indirectly to circumvent this Act

### Compliance Path Decision Tree

```
Is the data being transferred overseas?
    │ Yes
    ▼
Is the recipient country on the NDC's list of countries with "adequate protection measures"?
    │ Yes → May transfer, but the data subject must still be told the area of use
    │ No
    ▼
Does any of the following exceptions apply?
    (a) Under a treaty or agreement
    (b) The data subject has given written consent and understands the risks
    (c) A data protection agreement has been signed with the recipient (similar to GDPR SCCs)
    (d) The recipient has passed a certification mechanism
    │ Yes → May transfer; keep the supporting documents
    │ No
    ▼
Apply to the NDC for review (rarely used in practice)
```

**Special considerations for transfers to mainland China**:

The NDC has not yet designated mainland China as an area with adequate protection measures. If a business uses mainland China service providers (such as Alibaba Cloud or Tencent Cloud nodes deployed in China), or hands data to mainland China partners, it must:

1. Obtain the data subject's written consent, and disclose the risk that mainland China law (such as the Personal Information Protection Law (《個人信息保護法》)) may allow government agencies to access the data
2. Or sign a data protection agreement with the recipient requiring protection equivalent to Taiwan law

---

## 6. SOP for Data Breach Notification

### Notification Obligations

The body of the PDPA does not specify a notification deadline, but Article 22 of the PDPA Enforcement Rules and related regulations require:

- **Notifying the competent authority**: "without undue delay"; in practice, 72 hours after the incident is confirmed is the benchmark (following GDPR practice, and specific industries such as finance and telecom have stricter rules from their own competent authorities)
- **Notifying data subjects**: affected data subjects should be notified "as soon as possible" after the incident is confirmed

### Criteria for Triggering Notification

```
Suspected incident discovered
    │
    ▼
Does it involve "personal data"?
    │ No → Not a PDPA incident; handle under information security rules
    │ Yes
    ▼
Is there a possibility of "disclosure, tampering, damage, loss or theft"?
    │ No → Record the assessment result; no notification needed
    │ Yes
    ▼
Assess the risk level:
    Low: Data is encrypted and the key was not leaked → Data subjects may not need to be notified, but still assess with the competent authority whether to report
    Medium: Unencrypted but small volume, non-sensitive → Report to the competent authority; carefully assess whether to notify data subjects
    High: Large volume of personal data, sensitive data or financial data leaked → Report to the competent authority immediately + notify data subjects
```

### Notification Content Checklist

```
【Report to the Competent Authority】
□ Time the incident occurred (known or estimated)
□ Incident type (external intrusion / improper access by insider / system error / other)
□ Categories and number of records of personal data affected
□ Number of data subjects affected (estimate)
□ Possible harm (financial loss, reputational damage, risk to personal safety)
□ Remedial measures already taken
□ Measures planned for follow-up
□ Company contact point information

【Notice to Data Subjects】
□ Description of the incident (in plain language, without technical jargon)
□ Categories of data leaked (state clearly; do not be overly vague)
□ Possible impact
□ Protective measures the company has taken
□ Self-protection measures recommended to data subjects (such as changing passwords and watching for phishing emails)
□ Company contact point for inquiries
```

---

## 7. Data Retention and Deletion Policy

### Statutory Retention Obligations (Common)

The following data has a legally mandated retention period, and **a request from the data subject for deletion may lawfully be refused**:

| Data category | Legal source | Retention period |
|---------|------|---------|
| Electronic invoices | Regulations Governing the Implementation of Electronic Invoices | 5 years |
| Labor data (wages, attendance) | Labor Standards Act | 5 years |
| Accounting vouchers | Business Entity Accounting Act | 10 years |
| KYC/AML data (financial institutions) | Money Laundering Control Act | 5 years |
| Online service user records | Telecommunications Management Act, specific industries | 6 months to 1 year |

### Deletion Policy Design Template

```
【Deletion Rules by Data Category】

Category: Basic member data (name, email, phone)
  Retention period: While the account is active + 3 years after account deletion
  Retention reason: Handling consumer protection disputes (Specific Purpose No. 069)
  Automatic deletion: The system purges the data automatically 3 years after account deletion

Category: Transaction records
  Retention period: 7 years after the transaction is completed
  Retention reason: Statutory obligations for tax filing and accounting vouchers
  Automatic deletion: The system purges the data automatically after 7 years
  Exception: Where litigation is involved, retain until 1 year after the litigation ends

Category: Marketing preferences / newsletter subscription status
  Retention period: While consent is valid; use stops immediately once consent is withdrawn
  Deletion policy: Removed from the marketing list within 30 days after consent is withdrawn
  Note: A "withdrawal record" must be kept as proof; this is not the same as deleting all data
```

---

## 8. Penalty Comparison and Risk Assessment

### Administrative Penalties

| Violation | Penalty |
|---------|------|
| Violation of Article 6 (sensitive data) | The competent authority orders correction within a time limit; if not corrected: NT$200,000 to NT$2,000,000 |
| Violation of the notice obligation (Article 8) | Order to correct within a time limit; if not corrected: NT$20,000 to NT$200,000 |
| Violation of the security maintenance obligation (Article 18) | Order to correct within a time limit; if not corrected: NT$20,000 to NT$200,000 |
| Violation of cross-border transfer restrictions (Article 21) | Order to correct within a time limit; if not corrected: NT$20,000 to NT$200,000 |
| Obstructing data subjects' exercise of rights (Articles 11-13) | NT$20,000 to NT$200,000 |

### Criminal Penalties (Intent to Profit)

| Conduct | Penalty |
|------|------|
| Unlawfully collecting, processing or using personal data with intent to profit | Imprisonment of up to 5 years + a fine of up to NT$100 million |
| Intent to harm the interests of others | Imprisonment of up to 3 years + a fine of up to NT$500,000 |

### Civil Compensation

- Article 29: A non-government agency that violates this Act and causes damage to a data subject is liable for damages
- **Where actual damages cannot be established**: the court may, depending on the circumstances, award NT$500 to NT$20,000 per person
- **Class actions**: 20 or more persons may appoint a litigation representative to bring a class action, and total awards in practice can be substantial

---

## 9. Privacy Policy Compliance Self-Check List

Minimum compliance requirements for Taiwan's PDPA:

```
□ The privacy policy lists all specific purpose codes
□ The notice covers all 6 items required by Article 8 of the PDPA
□ Marketing consent can be withdrawn independently (not bundled with the service)
□ Sensitive data is covered by separate written consent (and the consent form clearly lists the data categories)
□ Areas of cross-border transfer are disclosed in the notice
□ Contact details for exercising data subject rights are clearly visible
□ Privacy policy versions and effective dates are recorded
□ A written policy on data retention periods exists
□ A data breach response SOP exists and is drilled regularly
□ Employee training on personal data handling is documented
```

---

## 10. Common Mistakes and the Correct Approach

**Mistake 1: "A user ticking the terms of service counts as consent to personal data collection"**

This does not meet the "free will" requirement. Consent to the terms of service and consent to personal data must be kept separate, and the personal data consent must specify the purposes and categories.

**Mistake 2: "Using a purchased marketing list directly"**

You must confirm whether the specific purposes at the time of original collection included "provision to third parties for marketing use," and whether the original notice's recipients match the nature of your business. In practice, the lawfulness of a purchased list is hard to confirm, and the risk is extremely high.

**Mistake 3: "Deleting an account = deleting all personal data"**

When an account is deleted, you should stop providing that user's data externally, but data subject to a statutory retention obligation (transaction records, accounting vouchers) must be retained. The privacy policy should explain this difference.

**Mistake 4: "Once data is de-identified, there are no restrictions"**

Article 2 of the PDPA: data that can still identify a specific individual after processing is personal data. De-identification must reach the level where an ordinary person can no longer re-identify the individual, rather than merely removing the name field. Use statistical disclosure control (SDC) techniques and keep documentation of the de-identification method.

**Mistake 5: "Using Google Analytics / Meta Pixel does not require notice"**

These third-party tracking tools collect browsing behavior (which is personal data), and the data is transferred overseas (to the United States). The notice must name the third parties and the specific purposes (usually 040 Marketing or 157 Research and Analysis), and must give data subjects a way to opt out.

---

Skipped: I did not verify the statute citations or penalty figures against current law; they are translated as written. I corrected the source's purpose-code reference "69 條特定目的" to "Specific Purpose No. 069" for consistency, which slightly changes the original wording.
