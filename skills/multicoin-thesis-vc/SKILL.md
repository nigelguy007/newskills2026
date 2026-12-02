---
name: multicoin-thesis-vc
description: 'Applies a Multicoin Capital-style crypto lens to a token, protocol or sector: it writes a one-paragraph sector thesis, maps value capture to the token, tests the adoption path and returns a verdict with invalidation and missing data. Use when the user says “Multicoin-style thesis”, “does this L1 capture value”, or “crypto sector bet”.'
invest: ./invest.md
license: MIT
---

## When to use

- Judging whether a layer-1 or layer-2 network captures value for its token
- Writing a crypto investment note with explicit invalidation conditions
- Deciding whether a sector bet is clear enough to size

# Multicoin Thesis VC

Use this skill to apply Multicoin Capital-style judgment.

## When To Use

Use this skill when the user asks for:

- crypto sector thesis
- L1/L2 value capture
- Multicoin-style high-conviction crypto bet
- token network underwriting

Trigger phrases include `Multicoin`, `Kyle Samani`, `fat protocol`, `token value capture`, `Solana thesis`, `crypto sector bet`.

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

1. Write the sector thesis in one paragraph.
2. Map value capture to token/equity.
3. Test execution and adoption path.
4. Size only when thesis and capture both clear.

## Output Format

```md
# Multicoin Thesis VC View: [Subject]

## Verdict
Thesis Invest / Watch / Weak Value Capture / Pass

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
