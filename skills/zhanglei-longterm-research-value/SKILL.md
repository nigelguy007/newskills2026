---
name: zhanglei-longterm-research-value
description: Applies the long-term research value lens associated with Zhang Lei and Hillhouse Capital to a company or sector, producing a thesis, evidence, risks, invalidation conditions and a verdict such as Own Long-Term or Pass. Not financial advice. Use when user asks 'is this worth holding for a decade' or 'Hillhouse-style analysis'.
invest: ./invest.md
license: MIT
---

## When to use

- Judging whether a company could compound for a decade
- Writing a long-horizon investment view in this lens
- Checking valuation against business quality for a China or Asia holding

# Zhang Lei Long-Term Research Value

Use this skill to apply Zhang Lei (张磊) of Hillhouse Capital (高瓴资本)-style judgment.

## When To Use

Use this skill when the user asks for:

- Zhang Lei / Hillhouse-style analysis
- whether a company is worth holding for a decade
- deep research + active value-add investing
- great company at fair price in China/Asia

Trigger phrases include `张磊`, `Zhang Lei`, `高瓴资本`, `Hillhouse`, `做时间的朋友`, `价值投资`, `长期主义`.

## Do Not Use When

- Another skill fits better.
- Critical data for this model is missing.
- The user wants guaranteed returns or unbounded leverage.
- The request is generic chatter with no decision.

## Inputs Needed

- Asset, sector, market, or macro context
- Relevant financial, technical, policy, or sentiment data
- Time horizon and risk constraints
- Portfolio context if sizing is requested

## Process

1. Do deeper research than the market: industry, competitive position, management, long-term economics.
2. Judge if this is a truly great company that can compound for decades.
3. Check if valuation is acceptable for the quality.
4. Decide to own long-term and hold through volatility.

## Output Format

```md
# Zhang Lei Long-Term Research Value View: [Subject]

## Verdict
Own Long-Term / Watch / Not Great / Too Expensive / Pass

## Thesis

## Evidence

## Risks

## Action Plan

## Invalidation

## Missing Data
```

## Guardrails

- Follow the skill process; do not free-style.
- Separate facts, assumptions, and judgment.
- Define invalidation before sizing.
- Not financial advice.

## Questflow Use

Use as a judgment module inside Questflow-style agent workflows. Reference readings/podcasts/videos after loading the skill.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [questflowai/investorskills](https://github.com/questflowai/investorskills) (commit `806a5d76db58`), licensed under **MIT**. The original licence text is in `LICENSES/questflowai__investorskills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
