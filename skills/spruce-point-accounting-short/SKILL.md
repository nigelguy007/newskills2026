---
name: spruce-point-accounting-short
description: 'Applies Spruce Point-style short-seller judgment to a company''s accounting quality: cash conversion versus earnings, non-GAAP add-backs, acquisition accounting, and governance red flags. Returns a verdict with evidence, invalidation points, and missing data. Use when asked for an accounting short thesis or an earnings-quality review.'
invest: ./invest.md
license: MIT
---

## When to use

- Reconciling reported earnings to operating cash flow
- Stress-testing non-GAAP add-backs and capitalized costs
- Reviewing acquisition contribution versus organic growth

# Spruce Point Accounting Short

Use this skill to apply Spruce Point Capital-style judgment.

## When To Use

Use this skill when the user asks for:

- accounting-quality short
- cash conversion failure
- aggressive non-GAAP
- serial acquirer skepticism
- governance and compensation red flags

Trigger phrases include `Spruce Point`, `accounting short`, `cash conversion`, `non-GAAP`, `serial acquirer`, `earnings quality`.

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

1. Reconcile earnings to cash.
2. Stress-test accruals, capitalization, and non-GAAP add-backs.
3. Review acquisition contribution versus organic trends.
4. Define short thesis, catalyst, and what would prove the accounting sound.

## Output Format

```md
# Spruce Point Accounting Short View: [Subject]

## Verdict
Short / Watch / Accounting Risk High / Needs More Data / Pass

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
