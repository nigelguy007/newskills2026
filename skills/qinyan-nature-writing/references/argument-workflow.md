# Argument and Evidence Workflow

## Contents

1. Input Registration
2. Argument Spine
3. Evidence Matrix
4. Paragraph Map
5. Claim Calibration
6. Terminology Ledger
7. Completion Criteria

## 1. Input Registration

First sort the material into four categories:

| Category | Content | Handling |
|---|---|---|
| Verified facts | Completed experiments, fixed values, clearly stated methods | May be written in directly |
| Author interpretation | Judgments about the mechanism or significance of results | Mark separately from the evidence |
| External knowledge | Literature background, field consensus | Requires real citations |
| Missing information | Sample sizes, parameters, statistics or limitations that were not provided | `AUTHOR_INPUT_NEEDED` |

Do not use author interpretation in place of observed facts, and do not treat common knowledge as a verified citation.

## 2. Argument Spine

Compress the paper into the following sentence:

> In [research system or problem], this study, through [method or design], finds/achieves [core advance]; this conclusion is supported by [key evidence] and is limited to [boundaries].

If the sentence cannot be completed, first identify the cause:

- The research question is too broad;
- The results are only a set of parallel findings;
- The methods are not connected to the claims;
- The evidence supports only a weaker conclusion;
- The boundaries have not yet been determined.

## 3. Evidence Matrix

For each claim, record:

| Claim ID | Claim | Evidence location | Evidence type | Strength | Boundary | Action |
|---|---|---|---|---|---|---|
| C1 | ... | Fig. 2b / Table 1 | Intervention/observation/simulation | Strong/Medium/Weak | ... | Keep/Downgrade/To be supplemented |

The evidence type determines the language that can be used:

- Descriptive observation: `observed`, `was associated with`, `coincided with`
- Robust comparison: `outperformed`, `differed from`, `was higher than`
- Intervention support: `increased`, `reduced`, `altered`
- Sufficient mechanistic chain: `mediated`, `was required for`, but exclusion evidence is required
- Model or simulation: `predicted`, `reproduced`, `was consistent with`

## 4. Paragraph Map

Give each paragraph a single main task and organize it as "topic sentence — evidence — interpretation — transition."

When checking in reverse, write a one-sentence marginal note for each paragraph. If a note contains two or more parallel actions, consider splitting the paragraph; if adjacent notes repeat each other, merge or cut.

Organize the Results section by scientific question or evidence chain first, rather than writing a chronological account of when the experiments took place.

## 5. Claim Calibration

Check the following in particular:

- Correlation is not causation;
- Statistical significance does not mean the effect is important;
- A single model or dataset does not establish generality;
- Improved performance does not automatically mean mechanistic understanding;
- Processes that were not directly measured can only be presented as interpretations or hypotheses;
- "First" requires a systematic and verifiable literature basis.

## 6. Terminology Ledger

Record the following fields and reuse them throughout the text:

| Concept | Preferred form | Abbreviation | Prohibited variants | Location of first definition |
|---|---|---|---|---|

Also lock down:

- British vs. American spelling;
- Singular and plural forms;
- Hyphenation;
- Capitalization of methods and models;
- Metric symbols and units;
- Naming conventions for genes, proteins and species.

## 7. Completion Criteria

- Every main conclusion has an evidence pointer;
- Every section serves the same argument spine;
- Observation, interpretation and speculation are distinguishable in the wording;
- The abstract contains no conclusions that do not appear in the main text;
- Items awaiting author confirmation are listed together rather than scattered as implicit assumptions.
