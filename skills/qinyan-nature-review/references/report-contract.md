# Review Report Contract

## Review setup

You must list:

- input scope;
- review boundaries;
- core claim;
- visible evidence;
- missing materials that affect credibility.

## Three review perspectives

Each perspective includes:

- Overall assessment;
- Major strengths;
- Major concerns;
- Minor concerns;
- Not assessable;
- A risk summary from this perspective.

The perspectives differ in how they weight problems, not in invented personas.

## Concern ledger fields

| Field | Rule |
|---|---|
| Concern ID | Unique for every entry, e.g. `A-M1` |
| Issue key | Stable key used for merging across perspectives, e.g. `sampling-external-validity-01` |
| Severity | P0, P1 or P2 |
| Axis | Conceptual, evidence, methods, statistics, reproducibility, figures and text, ethics |
| Claim pointer | A locatable claim in the manuscript; write `NOT_LOCATABLE` if it cannot be located |
| Evidence pointer | Figure, table, paragraph, data, or `NOT_PROVIDED` |
| Concern | The problem itself, without mixing in solutions |
| Why it matters | The impact on inference or on the reader |
| Resolution test | What result or revision would objectively show the problem has been resolved |

## Consensus rules

- An `Issue key` is listed under consensus only if it appears in at least two perspectives.
- Similar wording alone does not make two problems the same.
- Shared facts may be reused; avoid repeating the problem description wholesale.
- A perspective not raising a problem does not mean it opposes that problem.

## Cross-review synthesis

Output in the following order:

1. Strengths all perspectives agree on;
2. P0 consensus risks;
3. P1 consensus risks;
4. Problems raised by only a single perspective but worth keeping;
5. Differences in weighting across perspectives;
6. Minimal repair path;
7. Items that cannot be assessed with the current materials.

Do not write the synthesis as an editorial decision or as a fabricated "majority vote."

## Final QA

- Concern IDs are globally unique;
- All substantive problems have a claim/evidence pointer;
- All resolution tests are verifiable;
- All consensus items satisfy the at-least-two-perspectives rule;
- No fabricated line numbers, data or policies;
- Strengths and concerns both come from the manuscript;
- P0/P1/P2 are used consistently;
- Limitations and missing materials are not treated as confirmed defects.
