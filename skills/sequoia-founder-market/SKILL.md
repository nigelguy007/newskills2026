---
name: sequoia-founder-market
description: 'Evaluates a startup or growth company through a Sequoia-style lens: founder quality, market size, product-market fit evidence, distribution path and long-term company-building potential. Returns a verdict with risks, invalidation criteria and missing data. Use when user asks for ''startup diligence'', ''PMF assessment'' or ''founder evaluation''.'
invest: ./invest.md
license: MIT
---

## When to use

- Screening a Series A to C company's founding team and market
- Testing product-market fit evidence before an investment review
- Drafting a diligence memo with explicit invalidation criteria

# Sequoia Founder Market

Use this skill to apply Sequoia Capital-style judgment.

## When To Use

Use this skill when the user asks for:

- startup diligence
- founder evaluation
- PMF assessment
- Series A-C company quality
- Sequoia-style long-term compounder screen

Trigger phrases include `Sequoia`, `founder market fit`, `PMF`, `company building`, `venture diligence`, `go-to-market`.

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

1. Evaluate founder and team.
2. Define market and why now.
3. Test PMF evidence and distribution path.
4. Underwrite multi-year company-building potential and round pricing.

## Output Format

```md
# Sequoia Founder Market View: [Subject]

## Verdict
Strong Invest / Watch / Needs PMF / Founder Risk / Pass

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
