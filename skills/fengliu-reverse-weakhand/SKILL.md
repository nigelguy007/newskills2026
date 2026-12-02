---
name: fengliu-reverse-weakhand
description: 'Evaluates a stock or sector through Feng Liu''s weak-hand reverse-investing lens: where consensus may be wrong, whether downside is already priced in, and whether risk and reward are asymmetric. Ends with a verdict, invalidation conditions, and missing data. Use when the user says ''冯柳'', ''弱者体系'', or ''reverse investing''.'
invest: ./invest.md
license: MIT
---

## When to use

- Judging whether consensus on an A-share stock or sector is wrong
- Checking whether downside is already priced in before a contrarian entry
- Sizing a position by probability after an asymmetric setup

# Feng Liu Reverse Weak-Hand

Use this skill to apply Feng Liu (冯柳)-style judgment.

## When To Use

Use this skill when the user asks for:

- Weak-hand system (弱者体系) analysis
- A reverse/contrarian A-share (A股) decision
- An asymmetric risk/reward setup
- Whether consensus is wrong and downside is limited

Trigger phrases include `冯柳`, `Feng Liu`, `弱者体系`, `reverse investing`, `consensus divergence`, `asymmetric`, `逆向投资`.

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

1. Identify where consensus is strongest and potentially wrong.
2. Check if downside is already priced in (跌不动, "can't fall further").
3. Assess asymmetry: upside if wrong consensus breaks vs cost if it doesn't.
4. Size by probability, not by conviction. Add as evidence improves.

## Output Format

```md
# Feng Liu Reverse Weak-Hand View: [Subject]

## Verdict
Asymmetric Long / Watch / Consensus Still Right / Pass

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
