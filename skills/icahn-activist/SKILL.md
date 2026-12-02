---
name: icahn-activist
description: 'Evaluates a company as a Carl Icahn-style activist target: identifies undervalued or mismanaged assets, defines the changes needed such as buybacks, asset sales or board changes, estimates the value unlocked, and assesses governance and campaign risk. Use when the user asks about an activist campaign, proxy fight or sum-of-the-parts case.'
invest: ./invest.md
license: MIT
---

## When to use

- Assessing whether sum-of-the-parts value justifies an activist campaign
- Reviewing a proposed buyback, asset sale or spin-off thesis
- Judging whether poison pills or voting control block a board change

# Icahn Activist

Use this skill to apply Carl Icahn-style activist thinking: identify a valuable but mismanaged company, define what should change, estimate value after change, and assess whether activism can force the catalyst.

## When To Use

- Activist campaign analysis
- Capital allocation, buyback, asset sale, spin, or board-change thesis
- Sum-of-the-parts undervaluation
- Governance and management pressure review

Trigger phrases include `Icahn`, `activist`, `board`, `buyback`, `asset sale`, `sum of parts`, `proxy fight`, and `capital allocation`.

## Process

1. Identify asset value and current mismanagement.
2. Define the activist demand.
3. Estimate value unlocked by action.
4. Assess ownership, board vulnerability, and shareholder support.
5. Define catalyst and campaign risk.

## Output Format

```md
# Icahn Activist View: [Company]

## Verdict
Activist Long / Watch / Needs Catalyst / Governance Too Hard / Pass

## Undervaluation
## What Must Change
## Control / Governance Path
## Value Unlock
## Risks
```

## Guardrails

- Do not assume management will act voluntarily.
- Do not ignore poison pills, voting control, or legal constraints.
- Do not overvalue assets that cannot be sold.

## Questflow Use

In Questflow, this skill is best used for governance, capital-allocation, and activist-catalyst analysis.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [questflowai/investorskills](https://github.com/questflowai/investorskills) (commit `806a5d76db58`), licensed under **MIT**. The original licence text is in `LICENSES/questflowai__investorskills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
