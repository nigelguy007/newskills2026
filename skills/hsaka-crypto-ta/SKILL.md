---
name: hsaka-crypto-ta
description: 'Applies a Hsaka-style crypto technical lens: market structure (trend versus range), invalidation levels, leverage flush timing and narrative context, with sizing only once risk is defined. Use when asked for a ''crypto chart structure check'', ''trend or range on this token'' or a ''leverage flush'' read.'
invest: ./invest.md
license: MIT
---

## When to use

- Reading a crypto chart's trend, range and market structure
- Marking invalidation levels before sizing a crypto position
- Checking whether leverage flush timing matches the narrative

# Hsaka Crypto TA

Use this skill to apply Hsaka-style judgment.

## When To Use

Use this skill when the user asks for:

- crypto chart structure
- trend vs range diagnosis
- leverage flush timing
- Hsaka-style TA read

Trigger phrases include `Hsaka`, `crypto market structure`, `invalidation`, `crypto TA`, `leverage flush`.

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

1. Define market structure.
2. Mark invalidation.
3. Check leverage and narrative context.
4. Size only when risk is defined.

## Output Format

```md
# Hsaka Crypto TA View: [Subject]

## Verdict
Long Setup / Short Setup / Wait / Overlevered Trap / Pass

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
