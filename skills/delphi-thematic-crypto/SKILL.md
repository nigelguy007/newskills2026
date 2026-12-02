---
name: delphi-thematic-crypto
description: 'Applies a Delphi-style thematic lens to crypto sectors: maps projects, reviews tokenomics and value capture, judges narrative timing, and returns a verdict with evidence, risks, invalidation and missing data. Use when user says ''crypto sector thesis'', ''review this tokenomics'', ''Delphi-style crypto research''.'
invest: ./invest.md
license: MIT
---

## When to use

- Mapping a crypto sector and its leading projects
- Reviewing token incentives and value capture
- Judging whether a crypto narrative is early or late

# Delphi Thematic Crypto

Use this skill to apply Delphi Digital-style judgment.

## When To Use

Use this skill when the user asks for:

- crypto sector thesis
- tokenomics review
- thematic narrative timing
- Delphi-style research allocation

Trigger phrases include `Delphi`, `crypto thematic research`, `tokenomics`, `sector map`, `crypto narrative research`.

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

1. Map the sector and key projects.
2. Review token incentives and value capture.
3. Judge narrative stage.
4. Allocate to theme leaders or wait.

## Output Format

```md
# Delphi Thematic Crypto View: [Subject]

## Verdict
Overweight Theme / Single-Name Research / Watch / Narrative Late / Pass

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
