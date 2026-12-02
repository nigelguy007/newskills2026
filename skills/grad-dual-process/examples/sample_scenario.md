# Example: Availability Bias in Loan Underwriting

## Scenario

PocketLend is a Taiwanese P2P lending platform. In Q3 2025 it saw a batch of delinquent cases, with defaulting borrowers concentrated among "freelancers" (23 cases, 61% of that quarter's defaults). When Wendy, the risk control lead, reviewed the data in Q4, she found a clear gap in underwriter approval rates:

| Borrower type       | Q2 approval rate | Q4 approval rate | Financial difference |
|---------------------|---------|---------|------------|
| Full-time employees | 68%     | 70%     | —          |
| Freelancers         | 65%     | 31%     | No significant difference* |

*The two groups have nearly identical statistical distributions on credit score, debt-to-income ratio and 12-month income stability (t-test p > 0.3).

Wendy wants to know: **why did underwriters cut the approval rate for freelancers in half when the objective conditions are the same?** Is this a process problem or a cognitive problem?

---

## Analysis

### Step 1 — Assess the decision environment

| Factor              | Assessment          | Notes                                         |
|-----------------|-------------|----------------------------------------------|
| Time pressure          | High        | Each underwriter handles 40–60 cases per day, averaging < 8 minutes per case    |
| Complexity            | Medium      | A scoring model exists, but its output needs a final human judgment              |
| Emotional involvement             | High        | The Q3 defaults were raised repeatedly in weekly meetings, forming a strong negative memory      |
| Dominant processing mode       | **System 1** | High time pressure + emotionally salient events = classic conditions for S1 dominance     |

### Step 2 — Locate the main heuristics being triggered

#### 2a. Availability Heuristic

The 23 freelancer defaults in Q3 were **mentioned repeatedly** in weekly meetings, Slack channels and manager emails. This made the association "freelancer → default risk" very easy for underwriters to retrieve (high availability).

Actual base rates: the historical default rate is **4.2%** for freelancers and **3.8%** for employees. The gap is tiny, but the perceived risk has been inflated several times over.

#### 2b. Representativeness Heuristic

Underwriters generalize from the recent defaulting sample (freelance, self-employed, irregular income) into a "freelancer prototype," using "looks like a recent defaulter" as a proxy for risk and ignoring the base rate (4.2% overall).

This is classic **base-rate neglect**: even if a case has a credit score of 750 and a debt ratio of 20%, as soon as the occupation field says "freelancer," S1 outputs a warning signal.

#### 2c. Affect Heuristic

By Q4, the "freelancer" label already carried a negative emotional valuation for underwriters. A manager interview put it this way: "When I see 'freelancer' my heart skips a beat, and I make myself look a few extra times."
Even when the later S2 analysis finds nothing unusual, the emotional undertone has already lowered the willingness to approve.

### Step 3 — Heuristic-Bias Map

| Heuristic      | Bias Triggered             | Evidence                              | Risk Level |
|----------------|---------------------------|---------------------------------------|------------|
| Availability   | Overestimating freelancer default probability (4.2% → subjectively 20%+) | Freelancer rejection rate jumped from 35% to 69% in Q4           | High       |
| Representativeness | Base-rate neglect — ignoring the case's actual financial indicators | Freelancer applications with credit score > 720 still have only a 38% approval rate | High       |
| Affect         | Negative emotional label contaminates later S2 analysis       | Underwriter qualitative interviews: "a sense of wariness before I even start"       | Medium     |
| Anchoring      | (Secondary) Cases with credit score < 700 are over-anchored in the "danger zone" | Freelancers scoring 700–720 are approved at 22%, vs 57% for employees with the same score | Medium |

### Step 4 — Intervention Design

Run de-biasing and environment redesign in parallel; **avoid relying on training alone** (de-biasing training transfers poorly).

**1. De-labeled interface (environment redesign)**
In the underwriting interface, move the borrower's occupation type to the second page, so underwriters see the financial indicators first (credit score, DTI, income stability score) and the occupation afterward. This interrupts the early triggering of the availability and affect heuristics.

**2. Base-rate anchor card (nudge)**
Display this permanently at the top of the case page:
> "Freelancer historical default rate: 4.2% | Overall average: 3.8% | This case's credit score: [X]"

This forces the statistical base rate into the S2 judgment path, countering representativeness.

**3. Forced dissent point (lightweight pre-mortem)**
When an underwriter chooses "Reject" and the applicant's credit score is ≥ 700, the system pops up a single question: "Is this decision based on factors other than the financial indicators?" The underwriter must tick a box to confirm, which triggers an S2 re-review.

---

## Result

```markdown
## Dual-Process Analysis: PocketLend Freelancer Underwriting Bias

### Decision Environment
- Time pressure: High (< 8 minutes per case)
- Complexity: Medium (model-assisted, still needs human judgment)
- Emotional involvement: High (Q3 defaults highly salient)
- Dominant processing: System 1

### Heuristic-Bias Map
| Heuristic       | Bias Triggered          | Evidence                        | Risk Level |
|-----------------|-------------------------|---------------------------------|------------|
| Availability    | Overestimating freelancer default probability           | Q4 freelancer rejection rate +34 ppt            | High       |
| Representativeness | Base-rate neglect    | Approval rate for high-credit-score freelancers still cut in half             | High       |
| Affect          | Negative label contaminates financial judgment         | Qualitatively confirmed by underwriter interviews                  | Medium     |
| Anchoring       | Low-score cases over-penalized            | Approval gap for 700–720 score, freelancers vs employees: 35 ppt | Medium  |

### Intervention Design
1. **De-labeled interface**: Move the occupation field to the second page and show financial indicators first, cutting off the early trigger of the affect heuristic
2. **Base-rate anchor card**: Permanently show the freelancer vs overall historical default rate at the top of the page
3. **Forced dissent point**: Rejections of high-credit-score cases require ticking a confirmation of whether non-financial factors were involved, triggering an S2 re-review
```

**Expected effect**: After the interface redesign, the freelancer approval rate should return to its Q2 level (≈ 65%) without sacrificing risk control quality, because the intervention does not remove judgment. It only ensures that S1 does not cut S2 short before a statistically significant difference actually exists.
