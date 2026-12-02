---
name: qinyan-nature-review
description: 'Simulates pre-submission peer review for Nature-family journals: novelty, technical rigor, claim-evidence alignment and reproducibility, producing a reviewer report with P0 to P2 severity and resolution tests. Use when the user asks ''review my manuscript before submission'', ''simulate peer review'', or ''find weak claims in this paper''.'
license: MIT
---

## When to use

- Getting a simulated reviewer report before submitting to a journal
- Checking whether each claim in the paper is supported by its evidence
- Ranking the issues in a draft by severity and resolution effort

# Qinyan (沁言) Nature Pre-Submission Review

Examine the manuscript to a reviewer's evidentiary standard. Do not play the editor, do not predict acceptance, and do not write the authors' response letter for them.

## Default review package

Unless the user specifies another format, produce:

1. `Review setup`: input scope, review boundaries, the manuscript's core claim, and the visible evidence.
2. `Lens A — Conceptual significance`: importance of the problem, originality, value to a broad readership.
3. `Lens B — Technical integrity`: design, methods, statistics, controls, reproducibility.
4. `Lens C — Evidence and communication`: claim–evidence consistency, text–figure consistency, readability and transparency.
5. `Cross-review synthesis`: points of consensus, points of disagreement, priority order for fixes, and items that could not be assessed.

These are review lenses, not fabricated reviewer identities, affiliations or professional backgrounds.

## Review principles

- Rely only on the manuscript, figures, data and verified sources the user provides.
- Assign every substantive issue a stable `Issue key` and a unique `Concern ID`.
- Bind each issue to a `Claim pointer` and an `Evidence pointer`; if either is missing, write `NOT_LOCATABLE`.
- Separate "cannot judge because material is missing" from "the material shows a defect".
- An issue counts as a consensus only if the same `Issue key` is raised independently by at least two review lenses.
- Give a verifiable `Resolution test`; do not simply say "more experiments are needed".
- Do not let writing-style issues mask scientific ones, and do not dress up preferences as hard requirements.

## Workflow

1. **Define the input.** State whether the full text or only some sections were received, and how missing material affects the conclusions.
2. **Extract a shared fact base.** Record the core claim, key evidence, target readership, methodological design and the limitations the authors acknowledge.
3. **Build an issue ledger.** Register, by review dimension, the evidence location, severity level, applicability and resolution criterion.
4. **Run the three lenses.** Share the facts, but emphasise concept, technique, and evidence and presentation respectively; avoid manufacturing disagreement.
5. **Generate the cross-review synthesis.** Merge identical issues, preserve differing weights, and rank by P0/P1/P2.
6. **Run the consistency check.** Save the report as Markdown and run `python scripts/review_consistency.py <report.md>`.
7. **Delivery boundaries.** State clearly which judgments cannot be drawn from the current material, and avoid giving a false editorial decision.

For review dimensions and severity levels, read [references/review-framework.md](references/review-framework.md). For report fields and synthesis rules, read [references/report-contract.md](references/report-contract.md).

## Severity levels

- `P0`: The core claim cannot be established by the existing design or evidence; typically requires changing the claim or adding critical validation.
- `P1`: An important defect significantly weakens credibility, reproducibility or interpretation, but a clear path to repair exists.
- `P2`: A local issue of clarity, reporting completeness or presentation that does not change the main conclusions.

Severity expresses impact on the argument; it is not equivalent to a recommendation to accept, revise or reject.

## Default issue format

```text
Concern ID: A-M1
Issue key: evidence-causality-01
Severity: P0
Axis: claim–evidence alignment
Claim pointer: Results, paragraph 3
Evidence pointer: Fig. 2b–d
Concern: ...
Why it matters: ...
Resolution test: ...
```

## Red lines

- Do not fabricate reviewer identities, manuscript line numbers, figure content, experiments, literature or editorial policy.
- Do not state journal fit as established fact.
- Do not write field-specific preferences as universal methodological requirements.
- Do not restate the same issue in different words to manufacture a "multi-reviewer consensus".
- Do not hide unfavourable results or reasonable limitations on the authors' behalf.
- When the user asks for a reply to reviewer comments, first complete the issue analysis, then hand off to a suitable response/writing workflow.

## Resource routing

| Task | Read |
|---|---|
| Checks for originality, significance, rigour, statistics, reproducibility and presentation | `references/review-framework.md` |
| Issue fields, three-lens structure, consensus rules and final QA | `references/report-contract.md` |

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [LeonChaoX/qinyan-academic-skills](https://github.com/LeonChaoX/qinyan-academic-skills) (commit `df5a498a81e0`), licensed under **MIT**. The original licence text is in `LICENSES/LeonChaoX__qinyan-academic-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
