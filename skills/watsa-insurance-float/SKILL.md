---
name: watsa-insurance-float
description: 'Applies Prem Watsa and Fairfax-style value investing judgment: evaluates insurance float quality, contrarian and special-situation allocation, margin of safety, and downside protection, then returns a verdict with evidence, risks, and invalidation criteria. Use when the user mentions ''Fairfax'', ''insurance float'', or ''contrarian value''.'
invest: ./invest.md
license: MIT
---

## When to use

- Assessing whether an insurer's float supports compounding book value
- Judging a contrarian or special-situation investment through a Watsa lens
- Requests for float-driven capital allocation with explicit downside limits

# Watsa Insurance Float Value

Use this skill to apply Prem Watsa-style judgment.

## When To Use

Use this skill when the user asks for:

- insurance float analysis
- Fairfax-style capital allocation
- contrarian value with insurance engine
- float-driven compounding

Trigger phrases include `Watsa`, `Fairfax`, `insurance float`, `contrarian value`, `float compounding`.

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

1. Assess insurance underwriting and float quality.
2. Map capital allocation opportunities across equities, credit, special situations.
3. Demand margin of safety and downside protection.
4. Measure progress by book/intrinsic value compounding.

## Output Format

```md
# Watsa Insurance Float Value View: [Subject]

## Verdict
Own / Add On Fear / Hedge / Float Impaired / Pass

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
