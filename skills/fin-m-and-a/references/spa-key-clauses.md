# SPA Key Clauses Template

> **Important notice**: This template is a conceptual sample. Any actual contract must be drafted and reviewed by a qualified lawyer under Taiwanese law or the law of the applicable jurisdiction. M&A contracts involve substantial sums, and learners must not use this template as a formal contract.

## Basic Structure of an SPA (Share Purchase Agreement)

```
1. Definitions
2. Purchase and Sale (the subject of the transaction)
3. Purchase Price (consideration and adjustments)
4. Closing
5. Representations and Warranties
6. Covenants
7. Conditions Precedent
8. Indemnification
9. Termination
10. Miscellaneous (including governing law and arbitration)
```

## Part 1: Consideration and Adjustments

### Basic Consideration Structure

```
Total Purchase Price = Base Purchase Price
                     + Working Capital Adjustment
                     − Net Debt
                     − Transaction Expenses
                     + Earn-out Payments
```

### Working Capital Adjustment

**Purpose**: Ensure the target company has normal operating capital on the closing date

**Mechanism**
1. Agree a Target Working Capital (usually the average of the past 12 months)
2. Estimate Closing WC on the closing date
3. True-up 60–90 days after closing
4. The difference is calculated dollar for dollar and settled in cash

**Sample clause**
> "If the Net Working Capital of the Target Company on the Closing Date is lower than the Target Working Capital (NT$ X), the Buyer may reduce the Purchase Price by the shortfall; if it is higher than the Target Working Capital, the Buyer shall increase the Purchase Price by the excess."

### Net Debt Adjustment

**Definition of Net Debt** (must be stated explicitly in the contract)
- Total Debt = Bank Loans + Bonds + Finance Lease + Other Interest-bearing Liabilities
- Cash = Cash and Cash Equivalents (excluding restricted cash)
- Net Debt = Total Debt − Cash

**Points of dispute**
- Whether restricted cash counts
- Dividends payable and related-party loans
- Unfunded pension obligations

### Earn-out Clause

**Sample structure**
> "The Seller may receive Earn-out consideration subject to the following conditions:
>
> (a) If the Target Company's audited EBITDA for fiscal year 2026 reaches NT$ X hundred million, the Seller shall receive NT$ Y hundred million; if it falls short of that but exceeds NT$ Z hundred million, the amount shall be calculated pro rata.
>
> (b) The same applies to fiscal year 2027.
>
> (c) During the Earn-out period, the calculation shall be based on the Target Company's accounting methods, the retention of key managers (defined in Schedule A), and the continuation of contracts with key customers (the top five).
>
> (d) If any of the following occurs in any year, this clause shall be subject to relief or recalculation: a material reorganization of the company, a merger or acquisition, or a mandatory change in accounting policy.
>
> (e) Dispute resolution: the three parties (Buyer, Seller and an independent accountant) shall negotiate; if no agreement is reached, the independent accountant shall arbitrate, and its decision shall be final."

**Common Earn-out pitfalls and safeguards**

| Pitfall | Buyer's perspective | Seller's perspective |
|---|---|---|
| Accounting manipulation | Restrict changes in accounting policy | Protect reasonable business decisions |
| Major investments affecting EBITDA | Agree to add back or exclude | Agree to add back or exclude |
| Departure of key people | Bind them to stay | Protect the right to leave |
| Integration effects | Allow reasonable adjustments | Limit excessive integration |

## Part 2: Representations and Warranties (R&W)

### Three Main Functions of R&W

1. **Disclosure**: compels the Seller to disclose
2. **Valuation protection**: an inaccurate R&W triggers indemnification
3. **Risk allocation**: known risks vs. unknown risks

### R&W Categories and Sample Language

**Fundamental Representations**
- No time limit, no cap
- Cover: corporate existence, authority, completeness of equity ownership, no conflicts

Sample:
> "The Seller has full capacity and authority to enter into and perform this Agreement. This Agreement has been duly authorized and executed and constitutes a valid, legal and enforceable obligation of the Seller."

**Business Representations**
- Time-limited (usually 18–24 months)
- Capped (10–25% of the transaction amount)

**Sample financial R&W**
> "The audited financial statements of the Target Company as of December 31, 2025:
> (a) were prepared in accordance with generally accepted accounting principles
> (b) fairly present the company's financial position and results of operations
> (c) contain no material omissions or misstatements"

**Sample contract R&W**
> "The material contracts listed in Schedule X:
> (a) are all valid, legal and enforceable
> (b) are not in breach by any party
> (c) except as set out in Schedule Y, will not terminate or accelerate as a result of a Change of Control"

**Sample litigation R&W**
> "Except as disclosed in Schedule Z, the Target Company has no:
> (a) pending litigation, arbitration or administrative proceedings
> (b) known potential litigation
> (c) violation of any material administrative order or judgment"

### Specific Representations

Designed around DD findings. Examples:

**Specific environmental, health and safety warranty**
> "With respect to the environmental violation at the Target Company's second Vietnam plant in X 2023:
> (a) remediation was completed within 30 days before the Closing Date
> (b) the fine has been paid in full
> (c) there is no further liability
> The cap for this R&W is NT$ 50 million, and the survival period is 3 years after closing."

**Specific tax warranty**
> "With respect to the cross-border transfer pricing documentation of the Target Company and its subsidiaries:
> (a) it has been fully prepared as required by the tax laws of each jurisdiction
> (b) there is no dispute with or investigation by any competent authority
> This R&W has no cap (limited to the amount assessed by the tax authority), and the survival period follows the statutory limitation period."

**Specific IP warranty**
> "The core patents listed in Schedule A:
> (a) are lawfully owned by the Target Company
> (b) are not subject to any third-party claim of rights
> (c) are valid under applicable law and will remain valid for at least 5 years after closing
> (d) do not infringe the rights of any third party"

## Part 3: Indemnification

### Basic Framework

```
Trigger: R&W is inaccurate, or a specified matter occurs

Calculation: Loss = Direct Damages + Consequential Damages (as defined)

Limits:
  De Minimis (per-claim threshold)
  Basket (cumulative threshold): Tipping or Deductible
  Cap
  Survival Period

Procedure:
  Notice (notice period)
  Defense (control)
  Settlement (right to settle)
```

### De Minimis (Per-Claim Threshold)

**Purpose**: avoid small disputes

**Example**: claims below NT$ 3 million are not counted

### Basket (Cumulative Threshold)

**Types**
- **Tipping Basket**: once the cumulative losses exceed the threshold, indemnification is paid in full from the first dollar
- **Deductible Basket**: once the cumulative losses exceed the threshold, only the excess is indemnified

**Example**: Deductible Basket of NT$ 20 million
- Cumulative losses of 18 million → no indemnity
- Cumulative losses of 25 million → indemnity of 5 million

### Cap

**Tiered design**
```
Fundamental R&W:                      No cap (limited to the transaction amount)
Specific warranty (EHS):              NT$ 50 million
Specific warranty (litigation):       NT$ 120 million
General R&W:                          15% of the transaction amount
Fraud exception:                      No cap
```

### Survival Period

| R&W category | Typical survival period |
|---|---|
| Fundamental R&W (Title, Authority) | Indefinite or statutory limitation period |
| General R&W | 18–24 months |
| Tax R&W | Statutory assessment period (5–7 years in Taiwan) |
| EHS R&W | 3–5 years or longer |
| Labor R&W | 2–3 years |

## Part 4: Conditions Precedent

### Required Conditions Precedent

1. Regulatory approvals (Fair Trade Commission, Investment Commission, Ministry of Economic Affairs merger and acquisition approval, and overseas equivalents)
2. Consent of major customers to the Change of Control (CoC)
3. R&W remain true on the Closing Date
4. No Material Adverse Change (MAC)
5. Seller has performed its pre-closing obligations
6. Remediation of specific DD findings has been completed

### MAC (Material Adverse Change) Clause

**The definition is highly contested** and usually includes:
- Material deterioration in financial condition
- Material changes in regulation
- Termination of key contracts

**Usually excluded**:
- Macroeconomic changes
- General industry changes
- War and natural disasters (unless the impact is greater than on peers)

## Part 5: Covenants

### Pre-Closing Covenants

**Seller's obligations**
- Operate in the Ordinary Course
- Obtain the Buyer's consent for material matters
- Provide access to information
- Proactively disclose material changes

**Prohibited actions**
- Material capital expenditure
- Material borrowing
- Material asset disposals
- Changes in key personnel
- Dividend distributions (beyond the normal amount)

### Post-Closing Covenants

**Seller's obligations**
- Non-compete (5 years, specified territory)
- Non-solicitation (24–36 months)
- Confidentiality
- Assistance with the transition

**Buyer's obligations**
- Pay the consideration
- Maintain the Target Company's operations (during the earn-out period)
- Arrangements for retaining key personnel

## Part 6: Termination

### Circumstances Permitting Termination

1. Mutual agreement of both parties
2. Conditions remain unsatisfied after a long period (usually 6–12 months)
3. Material breach
4. Explicit rejection by a regulator

### Break Fee / Termination Fee

**Scenarios**
- Buyer terminates without cause
- Seller accepts a better offer (Go-Shop)
- Regulator rejects the deal (Reverse Break Fee)

**Amount**: 1–5% of the transaction amount

## Part 7: Dispute Resolution

### Arbitration vs. Litigation

**Advantages of arbitration**
- Confidentiality
- Procedural flexibility
- International recognition (New York Convention)
- Finality

**Arbitration institutions**
- Cross-border: SIAC (Singapore), HKIAC (Hong Kong), ICC (Paris)
- Taiwan: Chinese Arbitration Association, Taipei (中華民國仲裁協會)
- Selection considerations: neutrality, counsel's familiarity on both sides, cost

### Governing Law

**Common choices**
- Cross-border: Singapore law, English law, New York law
- Domestic: Taiwan law

**Selection considerations**
- Maturity of the legal system
- Both parties' familiarity
- Richness of M&A case law

## Common Negotiation Points

### Consideration
- Definition of the Working Capital Target
- Line items within Net Debt
- Earn-out metrics and formula
- Escrow amount and duration

### R&W
- Length of survival period
- Cap amount
- Scope of specific warranties
- Knowledge Qualifier

### Indemnification
- Basket type (Tipping vs. Deductible)
- De Minimis amount
- Control of Defense (who leads the litigation)

### Conditions Precedent
- Definition of MAC
- Scope of regulators
- Time limit (Outside Date)
- Scope of third-party consents

## R&W Insurance

### Functions

- Replaces or supplements Seller indemnification
- Reduces the Escrow amount
- Reduces friction between buyer and seller
- Extends the survival period

### Cost

- Premium: 2–4% of the transaction amount
- Limit: usually 10–20% of the transaction amount
- Retention (deductible): 0.5–1% of the transaction amount

### Recent Trends

- Standard for large transactions
- Rapidly growing volume in Taiwan
- Insurers impose demanding DD requirements

Skipped: nothing; I haven't verified the figures or legal terms against the Chinese source beyond translating. One risk: "hundred million" in the Earn-out sample and the NT$ 1.2億 cap are rendered as NT$ 120 million (1億 = 100 million), so check those conversions if exact amounts matter.
