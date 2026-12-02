---
name: yc-early-pmf
description: 'Evaluates early-stage startups through a YC-style lens: checks whether users want the product, founder learning speed, burn and default-alive status, and premature scaling, then returns a verdict with evidence and invalidation. Use when user asks for PMF diagnosis, default alive or dead, or a YC-style seed review.'
invest: ./invest.md
license: MIT
---

## When to use

- Diagnosing whether an early startup has product-market fit
- Checking whether a company is default alive on its current burn
- Reviewing a pre-seed or seed deck from a YC-style angle

# YC Early PMF

Use this skill to apply Y Combinator-style judgment.

## When To Use

Use this skill when the user asks for:

- pre-seed/seed diligence
- PMF diagnosis
- early startup advice
- YC-style company review
- default alive vs default dead

Trigger phrases include `YC`, `Y Combinator`, `Paul Graham`, `PMF`, `default alive`, `make something people want`, `talk to users`.

## Do Not Use When

- Another investor skill fits the setup better.
- Critical primary evidence is unavailable.
- The user wants guaranteed returns or unbounded risk.
- The request is generic chatter with no decision.

## Inputs Needed

- Company, startup, token, report target, or market context
- Primary documents, product data, user/revenue evidence, or research materials
- Time horizon, capital structure, and risk constraints
- Valuation or round pricing if sizing/commitment is requested

## Process

1. Check whether users truly want the product.
2. Assess founder speed of learning and shipping.
3. Review burn, runway, and default-alive status.
4. Reject companies scaling process before PMF.

## Output Format

```md
# YC Early PMF View: [Subject]

## Verdict
Promising Seed / Needs Users / Premature Scale / Default Dead / Pass

## Thesis

## Evidence

## Risks

## Action Plan

## Invalidation

## Missing Data
```

## Guardrails

- Do not force conviction without evidence.
- Do not ignore incentives, structure, or liquidity/risk constraints.
- Separate facts, assumptions, and judgment.
- Do not present this as financial advice.

## Questflow Use

In Questflow, this skill is best used as a specialized judgment module for research workflows, Fund theses, diligence, monitoring, and decision support.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [questflowai/investorskills](https://github.com/questflowai/investorskills) (commit `806a5d76db58`), licensed under **MIT**. The original licence text is in `LICENSES/questflowai__investorskills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
