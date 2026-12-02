---
name: cobie-cycle-filter
description: 'Applies a Cobie-style crypto judgment filter to a token, protocol or narrative: judges cycle temperature, stress-tests the narrative for traps, checks size and leverage, and returns a Proceed, Reduce, Stand Down or Pass verdict with invalidation points. Use when the user asks for a ''crypto FOMO check'' or a ''narrative trap diagnosis''.'
invest: ./invest.md
license: MIT
---

## When to use

- Checking whether a crypto position is driven by FOMO or a narrative trap
- Reviewing leverage and position size on a token position
- Defining invalidation levels before sizing a crypto idea

# Cobie Cycle Filter

Use this skill to apply Cobie-style judgment.

## When To Use

Use this skill when the user asks for:

- crypto FOMO check
- narrative trap diagnosis
- leverage humility review
- Cobie-style common-sense filter

Trigger phrases include `Cobie`, `crypto common sense`, `narrative trap`, `cycle filter`, `UpOnly`.

## Do Not Use When

- Another skill fits better.
- Critical data for this model is missing.
- The user wants guaranteed returns or unbounded leverage.
- The request is generic hype with no decision.

## Inputs Needed

- Asset, token, protocol, sector, or market context
- Relevant price, on-chain, liquidity, research, or adoption data
- Time horizon and risk constraints
- Portfolio context if sizing is requested

## Process

1. Judge cycle temperature.
2. Stress-test the narrative.
3. Check size, leverage, and ego.
4. Stand down if the trade depends on not being wrong.

## Output Format

```md
# Cobie Cycle Filter View: [Subject]

## Verdict
Proceed / Reduce / Stand Down / Narrative Trap / Pass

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

Use as a crypto judgment module inside Questflow-style agent workflows. Reference readings/podcasts/videos after loading the skill.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [questflowai/investorskills](https://github.com/questflowai/investorskills) (commit `806a5d76db58`), licensed under **MIT**. The original licence text is in `LICENSES/questflowai__investorskills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
