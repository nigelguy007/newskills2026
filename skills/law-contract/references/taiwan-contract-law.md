# Taiwan Contract Law: Key Civil Code Provisions and Practical Differences

> This document supplements the "Taiwan specifics" section of the `law-contract` skill. It focuses on the key differences between the Taiwan Civil Code and Anglo-American contract law (common law), and on the mandatory rules for particular contract types.

---

## 1. Requirements for Contract Formation under Taiwan's Civil Code

Taiwan's contract law derives from the civil law tradition and is set out in the *Civil Code* (民法) starting at Article 153. The most important difference from Anglo-American common law:

### 1.1 No Consideration Required

Common law requires both parties to provide "something of value" (consideration) for a contract to be formed. The Taiwan Civil Code **does not adopt this requirement**.

| Requirement | Common Law | Taiwan Civil Code |
|------|-----------|---------|
| Offer | ✅ Required | ✅ Required (§154) |
| Acceptance | ✅ Required | ✅ Required (§153) |
| Consideration | ✅ Required | ❌ **Not required** |
| Legality | ✅ Required | ✅ Required (§71-72) |
| Capacity | ✅ Required | ✅ Required (§75-85) |

**Practical impact**: Under Taiwan law, a contract in which one party promises to provide services free of charge is formed and binding once both parties agree, with no need for the other side to give anything in return. This means gift contracts (贈與契約) and gratuitous mandates (無償委任) have direct legal effect in Taiwan.

### 1.2 Rules on Offer and Acceptance (§153-162)

**Binding force of an offer:**

```
Once the offeror has made an offer → the offeror is in principle bound and may not withdraw it at will
Exceptions: the offer expressly states it may be withdrawn, or by its nature the offer is withdrawable in the circumstances
```

**Time limits for acceptance:**

| Situation | Rule | Civil Code Article |
|------|-----|---------|
| Offer sets a deadline for acceptance | Acceptance after the deadline is ineffective | §158 |
| Offer sets no deadline (between persons in dialogue) | Immediate acceptance | §156 |
| Offer sets no deadline (between persons not in dialogue) | Within the period in which a reply can ordinarily be expected to arrive | §157 |
| Late acceptance | Treated as a new offer | §160 |

**Mirror Image Rule for the content of acceptance:**

Taiwan Civil Code §160, paragraph 2: an acceptance that adds conditions or restrictions is treated as a rejection of the original offer and as a new offer. This is consistent with the common law mirror image rule, though Taiwan law states it more clearly in express terms.

---

## 2. Mandatory Rules on Standard-Form Contracts (Consumer Protection Act)

When one party to a contract is a consumer (a natural person, not acting for commercial purposes), the *Consumer Protection Act* (消費者保護法, "CPA") applies and imposes mandatory restrictions on "standard-form contracts" (定型化契約).

### 2.1 What Is a Standard-Form Contract?

**Definition (CPA §2, item 7):**

> Contract terms drafted in advance by a business operator for the purpose of entering into contracts of the same kind with a large number of consumers.

Test (three elements):
1. Drafted in advance by the business operator
2. For use with a large number of consumers
3. The consumer has no real bargaining power

### 2.2 Types of Void Terms (CPA §12)

Where a standard-form contract term falls into any of the following categories, it is **void by operation of law** (void from the outset, without the need for court intervention):

| Type | Typical example | Why it is void |
|------|------------|---------|
| Grossly unfair | "The Company reserves the right of final interpretation" | Excludes the consumer's right to dispute |
| Excluding liability for intent or gross negligence | "The Company is not liable for any damages" | Also prohibited by Civil Code §222 |
| Unilateral right to amend | "The Company may amend the terms of service at any time" (with no duty to notify) | Deprives consumers of the right to be informed |
| Unreasonable limits on claims | Refunds limited to within 3 days of payment (clearly unreasonable) | Restricts the consumer's statutory rights |

**IRON LAW reinforced**: In a Taiwan B2C context, the "legality" requirement means more than a lawful contract purpose. It also means that individual terms must not violate the mandatory provisions of the CPA. A contract whose overall purpose is lawful may still end up with gaps, or need to be renegotiated, because individual terms are void.

### 2.3 "Mandatory and Prohibited Provisions" Announced by the Competent Authority

The competent authority (the Executive Yuan's Consumer Protection Commission, 行政院消保處) publishes model standard-form contracts for specific industries, and terms that violate them are void:

| Industry | Key rules |
|------|---------|
| Pre-sale housing (預售屋) sales | Price adjustment, handling of floor-area discrepancies |
| Cram schools (補習班) | Refund formula (refund in proportion to classes not yet attended) |
| Gyms | Monthly-fee vs. points-based plans; refund mechanism if the gym closes |
| E-commerce platforms | The 7-day appraisal period (鑑賞期) may not be excluded for any reason |
| Mobile phone numbers | Cap on early-termination penalties |

**Cram school refund formula (version announced by the competent authority):**

```
Refund amount = tuition paid × (remaining class hours / total class hours)
```

If the operator's contract sets a different calculation method (such as "registration fee is non-refundable" or "20% administrative handling fee"), **that term is void**, and the formula above still applies.

---

## 3. Mandatory Rules for Specific Contract Types

### 3.1 Employment Contracts (Labor Standards Act)

Although an employment contract is a private-law contract, it is subject to mandatory intervention by the *Labor Standards Act* (勞動基準法, "LSA"). The parties may not contract out of the LSA's minimum protections.

**Worker rights that cannot be excluded by contract:**

| Item | LSA provision | Can the contract adjust it? |
|------|-----------|-----------|
| Minimum wage | Currently NT$27,470 per month (2024) | Can only go up, never down |
| Normal daily working hours | 8 hours | May not be increased |
| Overtime pay calculation | Weekday extension: first 2 hours at 4/3, thereafter 5/3 | May not be reduced |
| Annual leave | Accrues with years of service | May not be reduced |
| Severance pay | Calculated by years of service | May not be excluded |

**Commonly void employment contract terms:**

```
❌ "I agree to waive my annual leave in exchange for cash compensation."
→ Even with written consent, this is void. Annual leave is statutory leave and cannot be waived in advance.

❌ "For one year after leaving, I may not work for a competitor; breach is penalized by NT$1,000,000 in damages."
→ A non-compete must satisfy the principle of proportionality; if the amount of damages is manifestly disproportionate, the court may reduce it (Civil Code §252).

✅ "For six months after leaving, I may not directly compete for customers using similar technical services; the company shall pay a non-compete allowance of 50% of the original monthly salary per month."
→ The restriction is reasonable and compensated, so a court is more likely to uphold it.
```

### 3.2 Validity Test for Non-Compete Clauses (LSA §9-1)

Following the 2015 amendment, a non-compete must satisfy four requirements:

```
① The employer has a legitimate business interest worthy of protection
② The worker's position involves access to confidential information
③ The non-compete period, geographic area, occupation and covered counterparties are reasonable (maximum period 2 years)
④ The employer pays reasonable compensation (not less than 50% of average salary before departure)
```

**If any one of the four requirements is missing, the non-compete clause is void.**

Decision flow:

```
Does the contract contain a non-compete clause?
    ↓ Yes
Does the employer have a legitimate interest to protect? (trade secrets, customer lists, core technology)
    ↓ Yes
Would the worker's position give access to that interest? (general administrative staff usually do not qualify)
    ↓ Yes
Period ≤ 2 years, and geographic/occupational scope reasonable?
    ↓ Yes
Has the employer promised compensation ≥ 50% of original salary?
    ↓ Yes
→ The clause may be valid, but it remains subject to the court's determination
    ↓ Any No
→ The clause is void, and the worker is not bound
```

---

## 4. Legal Differences between Rescission and Termination

Taiwan law clearly distinguishes "rescission" (解除) from "termination" (終止). When contracts are translated into English, "termination" is often used for both, but the legal effects in Chinese are quite different:

| Concept | Legal effect | When it applies |
|------|---------|---------|
| **Rescission** (解除) (§258-263) | Retroactive; restores the original position (performance already received is returned) | One-time performance contracts (sale, contract for work) |
| **Termination** (終止) (§263, applied by analogy) | Effective prospectively only; the portion that has already occurred remains valid | Continuing contracts (lease, employment, mandate) |

**Practical test:**

```
Question: Is this a one-time performance contract or a continuing performance contract?

One-time: sale, contract for work, gift
→ On breach, the other party may "rescind" the contract + claim damages
→ After rescission, both parties must restore the original position (refund money, return goods)

Continuing: lease, employment, mandate, license
→ On breach, the other party will usually "terminate" the contract + claim damages
→ After termination, only future obligations stop; performance already rendered remains valid
```

**Common contract drafting errors:**

```
❌ "Either party may rescind this license agreement."
→ A license is a continuing contract, so "terminate" should be used. "Rescind" would require both parties to restore the original position,
  meaning the licensee would have to return all benefits obtained from using the license, a very different
  legal effect.

✅ "Either party may terminate this license agreement; licenses granted before termination are not affected."
```

---

## 5. Practical Impact of the Good Faith Principle in Civil Code §148

Taiwan Civil Code §148, paragraph 2: "The exercise of rights and the performance of obligations shall be done in accordance with the principles of honesty and good faith."

In Taiwan contract law, good faith operates as a "catch-all clause," and courts may rely on it to:

1. **Fill contractual gaps**: for matters the contract does not address, infer the parties' intent according to good faith
2. **Limit contract terms**: even where a term is express, a court may refuse to enforce it if the manner of exercising it is contrary to good faith
3. **Impose ancillary obligations**: even where the contract is silent, good faith can impose ancillary duties on the parties such as notification, cooperation and confidentiality

**Example scenario:**

```
Scenario: A SaaS contract has no clause on notice of downtime. A 12-hour maintenance outage
          causes the customer to lose orders.

Analysis of contract terms:
- The contract has no express duty to give notice → but under the good faith principle of §148
- A court may find that the party providing the service has an ancillary duty to "give reasonable advance notice"
- Result: even though the contract does not say so, the supplier may still be liable for damages
```

**Impact on contract drafting**: Do not rely on the logic that "if the contract does not say it, there is no liability." Good faith can fill gaps, and not always in the drafter's favor. Important ancillary obligations should be spelled out expressly (including the responsibilities you do **not** want to assume).

---

## 6. Liquidated Damages and Punitive Damages

The Taiwan Civil Code permits liquidated damages clauses (§250), but there is an important mechanism for judicial reduction.

### Two Natures of Liquidated Damages (§250)

| Nature | Description | Default |
|------|-----|------|
| **Pre-agreed compensation for damages** | On breach, the liquidated sum replaces damages, with no need to prove loss | The default under Taiwan law |
| **Penalty-type liquidated damages** | In addition to the liquidated sum, damages may still be claimed separately | Must be expressly agreed in the contract as "penalty" |

### Judicial Reduction of Liquidated Damages (§252)

If the liquidated damages are "excessive," the court **may** (not "must") reduce them to an appropriate amount.

Factors considered in reduction:
- Actual amount of loss
- Seriousness of the breach
- Disparity in the parties' financial resources
- Whether the debtor is at fault

**Practical advice:**

```
When setting liquidated damages, you should be able to explain their reasonableness (corresponding to expected loss).
If the counterparty is a consumer (B2C), an excessive liquidated damages clause
may be void outright under CPA §12 (grossly unfair).

Reference points for reasonable liquidated damages:
- SaaS early termination: remaining months × monthly fee × 50-100%
- Construction delay: daily penalty = contract amount × 0.1-0.3%
- Breach of confidentiality agreement: where specific damages are hard to estimate, a higher fixed sum may be set, but it must be reasonably explainable
```

---

## Quick Checklist: Additional Contract Review Steps under Taiwan Law

The following are additional items specific to Taiwan law, on top of the general Contract Review process:

```
□ Is it a B2C standard-form contract?
  → Check the CPA's mandatory rules: are the exclusion/limitation clauses valid?

□ Is it an employment contract?
  → Does it meet or exceed all LSA minimum standards?

□ Is there a non-compete clause?
  → Confirm all four LSA §9-1 requirements are met

□ Nature of the contract: one-time vs. continuing?
  → Confirm whether "rescission" or "termination" is the correct term

□ Are the liquidated damages clearly excessive?
  → B2C: may be void under the CPA; B2B: the court may still reduce them

□ Does the governing law clause specify Taiwan law?
  → If not expressly stated, for a foreign-related contract the governing law is determined under the *Act Governing the Choice of Law in Civil Matters Involving Foreign Elements* (涉外民事法律適用法)

□ Has the competent authority announced mandatory contract terms for the industry?
  → Specific industries such as cram schools, gyms, pre-sale housing and e-commerce need additional checking
```
