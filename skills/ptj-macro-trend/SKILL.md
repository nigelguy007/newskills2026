---
name: ptj-macro-trend
description: 'Applies Paul Tudor Jones-style macro trend analysis to a market such as equity indexes, rates, FX or commodities: regime and trend confirmation, a defined stop, and a verdict of long, short, probe, cut or stand aside. Use when you ask about PTJ, macro turning points, or risk control on a macro trade.'
invest: ./invest.md
license: MIT
---

## When to use

- Checking whether a macro setup is confirmed by the 200-day average
- Deciding whether to press, probe or cut a macro position
- Defining the price level at which a macro trade is wrong

# Paul Tudor Jones Macro Trend

Use this skill to apply PTJ-style macro trading: identify major macro/technical turning points, align with trend and liquidity, and prioritize not losing big over being right.

## When To Use

- Macro trend and turning-point analysis
- Equity index, rates, FX, commodity setup review
- Crash-risk and risk-control discussion
- Whether to press or cut a macro trade

Trigger phrases include `PTJ`, `Paul Tudor Jones`, `macro trend`, `turning point`, `crash`, `risk control`, and `200-day`.

## Process

1. Identify the macro regime and dominant market trend.
2. Check technical confirmation and key moving averages.
3. Define the point where the trade is wrong.
4. Control downside first.
5. Add only when trend confirms.

## Output Format

```md
# PTJ View: [Market]

## Verdict
Long / Short / Probe / Cut / Stand Aside

## Macro Setup
## Trend Confirmation
## Entry / Stop
## Risk Control
## What Would Change The View
```

## Guardrails

- Do not average losers.
- Do not risk a large loss on a macro opinion.
- Do not fight the tape without a defined stop.

## Questflow Use

In Questflow, this skill is best used as a macro trend and drawdown-control module.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [questflowai/investorskills](https://github.com/questflowai/investorskills) (commit `806a5d76db58`), licensed under **MIT**. The original licence text is in `LICENSES/questflowai__investorskills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
