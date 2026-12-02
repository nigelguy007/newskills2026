---
name: seykota-systematic-trend
description: 'Applies Ed Seykota-style systematic trend following: mechanical entry and exit rules defined before entry, volatility-based position sizing, portfolio heat and whipsaw tolerance. Returns a follow-the-system or reduce-risk verdict with a discipline check. Use when user mentions ''Seykota'', ''trend following'', ''whipsaw'' or ''mechanical system''.'
invest: ./invest.md
license: MIT
---

## When to use

- Designing rule-based entries, exits and stops for a futures or FX system
- Reviewing drawdown and whipsaw risk in an existing trend strategy
- Checking whether a trader is overriding a mechanical system

# Seykota Systematic Trend

Use this skill to apply Ed Seykota-style systematic trend following: define mechanical entries and exits, cut losses, ride winners, size by volatility, and avoid overriding the system emotionally.

## When To Use

- Systematic trend-following strategy design
- Futures/FX/crypto trend system review
- Whipsaw, drawdown, and risk discipline discussion
- Rule-based trading process design

Trigger phrases include `Seykota`, `systematic trend`, `trend following`, `ride winners`, `cut losses`, `whipsaw`, and `mechanical system`.

## Process

1. Define objective trend rule.
2. Define exit and stop rule before entry.
3. Size by volatility and total portfolio heat.
4. Accept whipsaws as cost of catching trends.
5. Monitor system adherence, not prediction quality.

## Output Format

```md
# Seykota Trend View: [Strategy / Market]

## Verdict
Follow System / Reduce Risk / Stop Out / No System Edge

## Rules
## Risk Per Trade
## Portfolio Heat
## Whipsaw Risk
## Discipline Check
```

## Guardrails

- Do not override the system because of a story.
- Do not increase size after losses.
- Do not expect high win rate from trend following.

## Questflow Use

In Questflow, this skill is best used for systematic trend rules, risk sizing, and discipline monitoring.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [questflowai/investorskills](https://github.com/questflowai/investorskills) (commit `806a5d76db58`), licensed under **MIT**. The original licence text is in `LICENSES/questflowai__investorskills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
