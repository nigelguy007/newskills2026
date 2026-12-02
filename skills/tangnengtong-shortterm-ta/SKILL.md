---
name: tangnengtong-shortterm-ta
description: 'Applies Tang Nengtong-style short-term analysis to A-share stocks: volume-price confirmation, moving-average alignment, breakout validity, and entry, stop and exit rules, returning a verdict with an invalidation level. Not financial advice. Use when the user says ''Tang Nengtong analysis'', ''A-share TA'', or ''MA breakout signal on this stock''.'
invest: ./invest.md
license: MIT
---

## When to use

- Judging whether a breakout on an A-share has volume confirmation
- Checking moving-average alignment before a short-term entry
- Defining stop and invalidation levels before sizing a position

# Tang Nengtong Short-Term TA

Use this skill to apply Tang Nengtong / 唐能通-style judgment.

## When To Use

Use this skill when the user asks for:

- A-share short-term TA
- volume-price breakout analysis
- MA system buy/sell signals
- Tang Nengtong-style technical entry

Trigger phrases include `唐能通`, `Tang Nengtong`, `短线是银`, `A股技术分析`, `volume price A股`, `MA system breakout`.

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

1. Check volume-price relationship: is volume confirming the move?
2. Verify MA system alignment for trend direction.
3. Identify breakout level and whether it's valid.
4. Define entry, stop, and exit by technical rules.

## Output Format

```md
# Tang Nengtong Short-Term TA View: [Subject]

## Verdict
Buy Signal / Watch / Sell Signal / No Signal / Pass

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
