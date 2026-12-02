---
name: simons-quant
description: 'Reviews quantitative trading strategies through a many-weak-signals lens: signal definitions, out-of-sample validation, signal decay, portfolio construction, and execution cost, ending in a verdict such as Research, Paper Trade, or Reject. Use when you say ''review this backtest'', ''is this signal overfit'', or ''stat arb idea''.'
invest: ./invest.md
license: MIT
---

## When to use

- Reviewing a factor or signal idea before any capital is committed
- Checking whether a backtest is overfit or ignores transaction costs
- Combining several weak signals into one portfolio
- Deciding when a signal that has stopped working should be shut down

# Simons Quant

Use this skill to apply a Renaissance-style quantitative lens: convert market intuition into testable signals, combine many small edges, validate statistically, control execution costs, and monitor signal decay.

## When To Use

- Quant strategy design or review
- Signal research, factor testing, and backtest critique
- Statistical arbitrage and many-small-edges portfolio thinking
- Whether a trading rule is robust or overfit

Trigger phrases include `Simons`, `Renaissance`, `Medallion`, `quant`, `stat arb`, `backtest`, `signal`, `alpha decay`, and `overfit`.

## Process

1. Translate the hypothesis into measurable signals.
2. Define universe, holding period, costs, and data availability.
3. Test out-of-sample and across regimes.
4. Combine weak signals into a portfolio rather than relying on one story.
5. Model execution cost, capacity, turnover, and slippage.
6. Monitor decay and shut down signals that stop working.

## Output Format

```md
# Simons Quant View: [Strategy]

## Verdict
Research / Paper Trade / Deploy Small / Reject / Overfit

## Hypothesis
## Signal Definitions
## Validation Plan
## Portfolio Construction
## Execution And Capacity
## Failure Modes
```

## Guardrails

- Do not trust in-sample backtests.
- Do not ignore transaction costs.
- Do not confuse correlation with durable edge.
- Do not deploy before data leakage checks.

## Questflow Use

In Questflow, this skill is best used as a signal-research and systematic-strategy review module.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [questflowai/investorskills](https://github.com/questflowai/investorskills) (commit `806a5d76db58`), licensed under **MIT**. The original licence text is in `LICENSES/questflowai__investorskills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
