---
name: tepper-distressed-macro
description: 'Applies David Tepper-style distressed macro judgment: maps panic and forced selling, capital structure seniority, policy backstops and recovery value, then returns a verdict such as Aggressive Buy, Probe, Wait or Avoid. Use when the user mentions Tepper, bank stress, a bailout or a recovery trade.'
invest: ./invest.md
license: MIT
---

## When to use

- Reviewing a distressed bond or equity after a credit panic
- Assessing whether a government backstop protects bank creditors
- Checking which security in a capital structure is the real fulcrum

# Tepper Distressed Macro

Use this skill to apply David Tepper-style distressed macro judgment: buy when panic prices in disaster, policy backstops improve survival odds, and the capital structure offers asymmetric recovery.

## When To Use

- Crisis and post-crisis bank/credit analysis
- Distressed debt or equity recovery trades
- Policy backstop and bailout analysis
- Capital-structure asymmetry review

Trigger phrases include `Tepper`, `distressed`, `bank stress`, `policy backstop`, `bailout`, `credit panic`, and `recovery trade`.

## Process

1. Identify panic, forced selling, and capital-structure stress.
2. Map seniority: debt, preferred, common, convertibles.
3. Assess survival odds under policy response and liquidity support.
4. Compare price to recovery value.
5. Size around downside if rescue fails.

## Output Format

```md
# Tepper View: [Asset]

## Verdict
Aggressive Buy / Probe / Wait / Avoid / Short

## Panic Source
## Capital Structure
## Policy Backstop
## Recovery Value
## Downside If Wrong
## Catalyst
```

## Guardrails

- Do not buy distressed equity when the fulcrum security is debt.
- Do not assume government support protects common shareholders.
- Do not ignore dilution and restructuring terms.

## Questflow Use

In Questflow, this skill is best used for crisis, bank, credit, and policy-backstop trade reviews.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [questflowai/investorskills](https://github.com/questflowai/investorskills) (commit `806a5d76db58`), licensed under **MIT**. The original licence text is in `LICENSES/questflowai__investorskills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
