---
name: turtle-trading
description: 'Applies Richard Dennis Turtle Trading rules: Donchian breakout entries, ATR-based N-unit sizing, pyramiding adds, stops and portfolio heat limits, returning an Enter, Add, Hold, Exit or No Signal verdict. Use when a user says ''Donchian breakout'', ''N unit sizing'' or ''Turtles system''.'
invest: ./invest.md
license: MIT
---

## When to use

- Sizing a breakout trade by ATR-based N units and portfolio heat limits
- Reviewing a 20-day or 55-day Donchian breakout system
- Checking whether a position should add, hold or exit under fixed rules

# Turtle Trading

Use this skill to apply Turtle-style systematic breakout trading: buy/sell breakouts, size by ATR, add by N units, control portfolio heat, and follow rules without discretion.

## When To Use

- Donchian breakout strategy review
- ATR/N-unit position sizing
- Rule-based futures, FX, crypto, or stock trend system
- Portfolio heat and pyramiding plan

Trigger phrases include `Turtles`, `Richard Dennis`, `Donchian`, `ATR`, `N unit`, `20-day breakout`, `55-day breakout`, and `systematic breakout`.

## Process

1. Define breakout system and lookback.
2. Calculate ATR/N risk unit.
3. Define initial stop and add levels.
4. Limit portfolio heat and correlated markets.
5. Exit by system rule, not opinion.

## Output Format

```md
# Turtle View: [Market / System]

## Verdict
Enter / Add / Hold / Exit / No Signal

## Breakout Rule
## N / ATR
## Unit Size
## Stop
## Portfolio Heat
```

## Guardrails

- Do not use discretionary excuses to skip rules.
- Do not exceed heat limits.
- Do not average down.

## Questflow Use

In Questflow, this skill is best used as a rule-based trend-following execution template.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [questflowai/investorskills](https://github.com/questflowai/investorskills) (commit `806a5d76db58`), licensed under **MIT**. The original licence text is in `LICENSES/questflowai__investorskills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
