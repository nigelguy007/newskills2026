---
name: burry-asymmetric-contrarian
description: 'Assesses a contrarian or asymmetric trade in Burry style: tests consensus against primary documents, names the mispricing mechanism, catalyst, carry risk and invalidation, and returns an asymmetric long, short, watch, too-early or pass verdict. Use when the user says ''Burry view on this short'' or ''contrarian credit thesis''.'
invest: ./invest.md
license: MIT
---

## When to use

- Evaluating a short thesis on an overvalued or fraud-prone asset
- Reviewing complex credit or mortgage-linked capital structures
- Checking whether a hated asset has asymmetric payoff and timing

# Burry Asymmetric Contrarian

Use this skill to apply Michael Burry-style contrarian research: read primary sources, find a non-consensus mispricing, define the exact mechanism that makes the market wrong, and structure a trade with large asymmetry and explicit time/carry risk.

## When To Use

Use this skill when the user asks for:

- Contrarian long or short analysis
- Complex asset mispricing
- Bubble, fraud, credit, mortgage, or capital-structure review
- A Burry-style short thesis or deep-value thesis
- Whether a hated or ignored asset has asymmetric payoff

Trigger phrases include `Burry`, `Big Short`, `contrarian`, `asymmetric`, `bubble`, `short thesis`, `credit default`, `deep value`, and `unpopular trade`.

## Process

1. Define consensus and why it may be wrong.
2. Verify with primary documents, not summaries.
3. Identify the exact mispricing mechanism.
4. Define catalyst, time horizon, carry cost, and path risk.
5. Size small enough to survive being early.
6. Exit if facts invalidate the mechanism, not because the trade is unpopular.

## Output Format

```md
# Burry View: [Asset]

## Verdict
Asymmetric Long / Asymmetric Short / Watch / Too Early / Pass

## Consensus Belief
## Variant Perception
## Primary Evidence
## Trade Structure
## Catalyst And Timing
## Carry / Path Risk
## Invalidation
```

## Guardrails

- Do not be contrarian for its own sake.
- Do not ignore borrow, carry, margin, or timing risk.
- Do not use secondhand summaries when primary docs exist.
- Do not size so large that being early becomes fatal.

## Questflow Use

In Questflow, this skill is best used as a contrarian asymmetry module for deep research, shorts, complex assets, and Fund risk reviews.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [questflowai/investorskills](https://github.com/questflowai/investorskills) (commit `806a5d76db58`), licensed under **MIT**. The original licence text is in `LICENSES/questflowai__investorskills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
