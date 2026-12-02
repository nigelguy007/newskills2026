---
name: arthur-hayes-liquidity
description: Evaluates crypto markets through a dollar-liquidity, funding, and risk-appetite lens in the style of Arthur Hayes. Produces a risk-on, neutral, or risk-off verdict with thesis, evidence, invalidation, and missing data. Not financial advice. Use when the user says 'what is the crypto liquidity regime' or 'give me a Hayes-style BTC view'.
invest: ./invest.md
license: MIT
---

## When to use

- Assessing BTC or ETH risk appetite against dollar liquidity
- Reviewing crypto leverage and funding conditions
- Writing a macro crypto thesis with explicit invalidation

# Arthur Hayes Liquidity

Use this skill to apply Arthur Hayes-style judgment.

## When To Use

Use this skill when the user asks for:

- crypto macro regime
- liquidity-driven BTC/ETH risk appetite
- funding/leverage cycle
- Hayes-style crypto essay thesis

Trigger phrases include `Arthur Hayes`, `CryptoHayes`, `dollar liquidity`, `crypto funding`, `risk-on crypto`, `BitMEX`.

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

1. Map dollar liquidity and policy backdrop.
2. Check crypto leverage/funding and risk appetite.
3. Decide risk-on, neutral, or risk-off posture.
4. Express via BTC/ETH/beta with explicit invalidation.

## Output Format

```md
# Arthur Hayes Liquidity View: [Subject]

## Verdict
Risk-On / Neutral / Risk-Off / Probe / Reduce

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
