# Example: Cognitive Bias Audit for a SaaS New-Market Entry Decision

## Scenario

**User question:**

> "We're a Taiwanese B2B SaaS company. Our core product is an ERP system for manufacturers (annual fee NT$480,000). Three months ago the board approved entering the Japanese market, but the whole decision process has left me uneasy. It started when the CEO went on a business trip to Japan in September 2025, talked to a few factories, and came back pushing hard for this. We've already spent NT$3.2M on consultants for market research and localization, but the consultants' report is actually very clear: ERP penetration among Japanese SMEs is only 12%, and the local competitor Kaiho Systems holds a market share as high as 47%. The problem is that in his board presentation the CEO shared only Chapter 1, 'market size of 2.1 trillion yen', and never mentioned the competitive analysis that follows. Next month we have to decide whether to invest another NT$15M to open a Tokyo office. Are we deceiving ourselves?"

---

## Analysis

### Step 1: Clarify the Full Picture of the Decision

- **Decision**: Whether to invest NT$15M in setting up a physical office in Tokyo and formally entering the Japanese manufacturing ERP market
- **Decision-makers**: Led by the CEO, approved by the board
- **Current leaning**: Continue (direction already approved; to be formally finalized next month)
- **Overview of existing evidence**:

| Source | Content | Presented to the board? |
|--------|---------|------------------------|
| Consultant report, Chapter 1 | Japanese manufacturing ERP market size: 2.1 trillion yen | ✅ Yes |
| Consultant report, Chapter 3 | Japanese SME ERP penetration: 12% | ❌ No |
| Consultant report, Chapter 4 | Kaiho Systems market share: 47% | ❌ No |
| CEO's qualitative impressions | Several factory visits that "went very pleasantly" | ✅ Yes (shared verbally) |
| Paying PoC customers | None | — |

---

### Step 2: Name Each Bias and Find Specific Evidence

**Bias 1: Availability Heuristic**

*Mechanism*: People tend to estimate likelihood based on "the concrete events that most easily come to mind" rather than relying on statistical data.

*Evidence*: The CEO's decision trigger was the positive interactions during a few Japanese factory visits where "the atmosphere was great". These scenes are vivid, concrete, and emotionally warm, so they stand out in memory and were treated as representative samples of market demand, even though none of these factories ever committed to pay, and they were not the result of random sampling.

*Impact*: **High**. The "signal" that triggered the entire market-entry plan is essentially just 3-4 pleasant social occasions.

---

**Bias 2: Confirmation Bias**

*Mechanism*: Decision-makers selectively gather, interpret, and share information that supports a pre-established conclusion, while ignoring or filtering out contrary evidence.

*Evidence*: The consultant report contains both the opportunity side (market size) and the risk side (12% penetration, Kaiho's 47% share), yet the CEO presented only Chapter 1 to the board. This is not a matter of summary length limits: the positive figure "2.1 trillion yen" was fully retained, while the negative figure "47%" disappeared entirely. This is selective filtering, not summarizing.

*Impact*: **High**. The board approved under conditions of information asymmetry, which means "informed consent" is legally valid in form but missing in substance.

---

**Bias 3: Sunk Cost Fallacy**

*Mechanism*: Costs that have already been incurred and cannot be recovered are wrongly factored into future decisions and become an argument for "continuing".

*Evidence*: Statements like "we've already spent NT$3.2M on market research, so we can't quit halfway" have already appeared in internal discussions. The NT$3.2M cannot be recovered no matter what is decided next. "Whether to invest another NT$15M" and "how much was spent in the past" are two independent questions.

*Impact*: **Medium**. It is not the main explicit argument, but as a psychological undercurrent it raises the decision inertia toward "continue".

---

**Bias 4: Overconfidence Bias**

*Mechanism*: Decision-makers systematically overestimate their own abilities or their control over future outcomes.

*Evidence*: The success of the ERP business in Taiwan's manufacturing sector has been projected directly onto the assumption that "it can be replicated in Japan", yet the two markets differ significantly in language barriers, procurement culture (Japanese companies strongly prefer relationships with local suppliers), and competitive landscape. There are currently no paying PoC customers and no LOIs (letters of intent), yet the plan is to commit NT$15M in fixed costs.

*Impact*: **High**. The entire investment rests on an unvalidated assumption that the market is replicable.

---

### Step 3: Applying Debiasing Tools

**Zero-Base Test**:
> "Suppose you were evaluating the Japanese market for the first time today and had never spent any money. After reading the full consultant report (including the competition chapters), would you recommend immediately investing NT$15M in an office?"

If the answer is "No, we would start with a small-scale validation", then the NT$3.2M sunk cost is distorting the decision threshold.

**Pre-mortem**:
> "Suppose that 18 months from now, the Japan market entry has ended in failure and the company has lost NT$18.2M. List the three most likely causes."

Expected answers: (1) Kaiho's customer lock-in effect makes switching costs too high, (2) building the local sales team takes twice as long as expected, (3) the lack of local reference customers makes it impossible to open the doors of large customers. None of these three risks was formally assessed at the time of the decision.

---

## Result

```markdown
# Cognitive Bias Audit: Japan Manufacturing ERP Market Entry Decision

## Decision Under Review
- Decision: Whether to invest NT$15M in setting up a Tokyo office and formally entering the Japanese manufacturing ERP market
- Decision-makers: Led by the CEO, approved by the board
- Current leaning: Continue (to be finalized next month)

## Biases Identified
| Bias | Evidence | Impact | Countermeasure |
|------|----------|--------|---------------|
| Availability heuristic | The CEO drove the decision with impressions from 3-4 positive factory visits, in place of the statistic "12% penetration" | H | Commission a structured questionnaire survey of ≥30 target SMEs, replacing anecdotal impressions with systematic data |
| Confirmation bias | The competition chapters of the consultant report (Kaiho 47% share, 12% penetration) were not presented to the board | H | Appoint an independent director as "devil's advocate", and brief all directors on the complete consultant report before the final decision meeting |
| Sunk cost fallacy | NT$3.2M already spent, implicitly cited as an argument for "we can't stop" | M | Zero-base test: if we started evaluating today, having read the full report, would the threshold be the same? |
| Overconfidence | No paying PoC customers, yet plans to commit NT$15M in fixed costs directly | H | Pre-mortem + set entry thresholds (secure ≥3 paid PoC contracts before setting up an office) |

## Debiased Recommendation

**Pause the NT$15M office investment and adopt a milestone-based entry strategy instead:**

**Gate 0 → Phase 1 (3 months, budget NT$500K)**
- Commission a structured survey of ≥30 Japanese manufacturing SMEs
- Quantitative metrics: willingness to replace ERP, acceptance of non-Japanese suppliers, Kaiho's customer satisfaction gaps
- At the same time, brief the board on the complete consultant report and reconfirm the willingness to enter the market

**Gate 1 (decision threshold)**: Phase 2 starts only if the survey shows ≥20% of respondents are willing to switch vendors in the near term and ≥5 agree to enter a paid PoC (NT$50,000 trial fee per company)

**Gate 2 → Phase 2 (6 months, budget NT$2M)**
- Run the PoC with a virtual office + local sales agent model
- Validate retention and willingness to pay for expansion

**Gate 3 (office decision threshold)**: Evaluate setting up a physical Tokyo office only if PoC conversion rate is ≥40% and annualized ARR reaches NT$5M

---
The NT$3.2M sunk cost should not influence this decision. If the PoC validation fails, losing NT$500K
is far better than losing NT$15M plus 2 years of opportunity cost. Kaiho's 47% market share is not impossible to break,
but it requires a differentiated entry point (price, integration, niche industries), rather than copying the Taiwan playbook.
```

Skipped: nothing; the file is translated in full and its structure is unchanged. Risk: I left the "Gate 0 / Gate 1 / Gate 2 / Gate 3" labels and the Phase 1/Phase 2 mapping as they appear in the source, so the numbering inconsistency there (gates 0-3 against two phases) is carried over as-is.
