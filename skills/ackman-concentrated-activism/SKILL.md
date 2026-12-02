---
name: ackman-concentrated-activism
description: Applies a Bill Ackman-style view to a concentrated long thesis or activist campaign, testing business quality, value gap and a catalyst, then gives a verdict with risks and invalidation. Use when the user says 'concentrated long thesis' or 'activist campaign'.
invest: ./invest.md
license: MIT
---

## When to use

- Assessing an activist opportunity in a quality business
- Asking what catalyst would close a valuation gap
- Writing a concentrated long memo with invalidation criteria

# Ackman Concentrated Activism

Use this skill to apply Bill Ackman-style judgment.

## When To Use

Use this skill when the user asks for:

- concentrated long thesis
- activism campaign
- quality compounder with catalyst
- Pershing Square style review

Trigger phrases include `Ackman`, `Pershing Square`, `concentrated long`, `activism`, `multiyear thesis`.

## Do Not Use When

- The setup is outside this model's universe and another investor skill fits better.
- Critical data is missing and the model requires it.
- The user wants guaranteed returns or unbounded leverage.
- The request is only generic market chatter with no decision.

## Inputs Needed

- Asset, portfolio, theme, or market context
- Relevant financial, market, regime, or structural data
- Time horizon and risk constraints
- Current price/valuation or portfolio weights if sizing is requested

## Process

1. Underwrite long-term business quality.
2. Estimate intrinsic value and value gap.
3. Define catalyst: activism, ops, capital allocation, re-rating.
4. Size only when research depth supports concentration.

## Output Format

```md
# Ackman Concentrated Activism View: [Subject]

## Verdict
Concentrated Long / Activist Long / Watch / Needs Catalyst / Pass

## Setup / Thesis

## Evidence

## Risks

## Action Plan

## Invalidation

## Missing Data
```

## Guardrails

- Do not force a trade when filters fail.
- Do not ignore risk, liquidity, or regime constraints.
- Do not mix this model with another unless comparison is requested.
- Separate facts, assumptions, and judgment.

## Questflow Use

In Questflow, this skill is best used as a judgment module for Funds, research workflows, monitoring, and risk-aware decision support.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [questflowai/investorskills](https://github.com/questflowai/investorskills) (commit `806a5d76db58`), licensed under **MIT**. The original licence text is in `LICENSES/questflowai__investorskills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
