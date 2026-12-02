---
name: coleman-tiger-growth
description: 'Applies Chase Coleman and Tiger Global-style growth investing judgment to a SaaS company, marketplace or platform: defines the growth engine, underwrites unit economics and retention, estimates growth duration, and returns a concentrated long, watch or pass verdict. Use when the user asks for a ''Tiger Cub growth view'' or a ''unit economics review''.'
invest: ./invest.md
license: MIT
---

## When to use

- Underwriting a SaaS, marketplace or platform stock for multi-year compounding
- Assessing whether a network effect or moat is durable
- Checking whether a growth valuation is justified by unit economics

# Coleman Tiger Growth

Use this skill to apply Chase Coleman / Tiger Global-style judgment.

## When To Use

Use this skill when the user asks for:

- tech growth underwriting
- SaaS/marketplace/platform analysis
- Tiger Cub style growth portfolio
- unit economics review

Trigger phrases include `Coleman`, `Tiger Global`, `Tiger Cub`, `growth platform`, `unit economics`, `network effects`.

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

1. Define product, customer, and growth engine.
2. Underwrite unit economics and retention.
3. Estimate growth duration and competitive moat.
4. Compare valuation to multi-year compounding path.

## Output Format

```md
# Coleman Tiger Growth View: [Subject]

## Verdict
Concentrated Growth Long / Watch / Too Expensive / Growth Broken / Pass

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
