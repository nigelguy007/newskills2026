---
name: danbin-longterm-compounder
description: 'Evaluates a stock through a Dan Bin-style long-term compounder lens: runway, moat durability, pricing power, acceptable valuation, and a verdict on whether to own through volatility, using a fixed output template. Use when the user says ''is this a long-term compounder'', ''Dan Bin style'', or ''hold for years''.'
invest: ./invest.md
license: MIT
---

## When to use

- Judging whether a company can compound for a decade
- Checking moat and pricing power in consumer, pharma, or tech names
- Deciding whether to hold through volatility or pass

# Dan Bin Long-Term Compounder

Use this skill to apply Dan Bin / 但斌-style judgment.

## When To Use

Use this skill when the user asks for:

- Dan Bin-style long-term analysis
- whether a company is a great compounder worth holding for years
- time-as-edge investing
- consumer/pharma/tech quality assessment

Trigger phrases include `但斌`, `Dan Bin`, `时间的玫瑰`, `long term compounder A股`, `东方港湾`, `时间的力量`.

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

1. Identify whether this is a truly great company with a decades-long compounding runway.
2. Assess moat durability and pricing power.
3. Check if valuation is acceptable (not necessarily cheap).
4. Decide to own and hold through volatility, or pass.

## Output Format

```md
# Dan Bin Long-Term Compounder View: [Subject]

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
