---
name: dalio-principles-allweather
description: 'Applies Ray Dalio-style judgment to a portfolio or macro question: growth and inflation regime, debt-cycle stage, risk-parity allocation across equities, bonds, commodities, gold, and cash, and a structured verdict with invalidation. Use when the user says ''all weather portfolio'', ''risk parity'', or ''debt cycle positioning''.'
invest: ./invest.md
license: MIT
---

## When to use

- Reviewing an all-weather or risk-parity allocation
- Positioning a portfolio against the current debt-cycle stage
- Checking how a holding fits Dalio-style regime analysis

# Dalio Principles All-Weather

Use this skill to apply Ray Dalio-style judgment.

## When To Use

Use this skill when the user asks for:

- all-weather portfolio design
- macro regime allocation
- risk parity review
- debt-cycle positioning

Trigger phrases include `Dalio`, `All Weather`, `risk parity`, `economic machine`, `debt cycle`, `diversify`.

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

1. Map growth and inflation regime.
2. Identify debt-cycle stage and policy constraints.
3. Allocate by risk contribution across equities, bonds, commodities, gold, cash.
4. Rebalance when regime or risk contributions drift.

## Output Format

```md
# Dalio Principles All-Weather View: [Subject]

## Verdict
Overweight / Underweight / Hedge / Neutral / Rebalance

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
