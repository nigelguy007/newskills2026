---
name: chenhao-limit-up
description: 'Applies a Chen Hao-style lens to A-share limit-up (涨停板) setups: market sentiment cycle, board strength and leader ranking, follow-through quality, and entry, exit and invalidation levels. Returns an aggressive buy, watch or pass verdict. Use when the user mentions 陈浩, 涨停板, A股 limit-up or 情绪周期.'
invest: ./invest.md
license: MIT
---

## When to use

- Judging whether an A-share limit-up board has genuine demand or retail chasing
- Diagnosing whether market sentiment is in fear, recovery, greed or euphoria
- Ranking sector boards to find the strongest leader for a momentum trade

# Chen Hao Limit-Up Sentiment

Use this skill to apply Chen Hao (陈浩)-style judgment.

## When To Use

Use this skill when the user asks for:

- A-share (A股) limit-up board analysis
- market sentiment cycle diagnosis
- board strength and follow-through
- Chen Hao-style aggressive momentum

Trigger phrases include `陈浩`, `Chen Hao`, `涨停板`, `limit up A股`, `市场情绪`, `板强`, `情绪周期`.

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

1. Diagnose market sentiment cycle: fear, recovery, greed, euphoria.
2. Rank board/sector strength and identify the leader.
3. Judge limit-up quality: genuine demand vs retail chasing.
4. Define entry, follow-through confirmation, and exit.

## Output Format

```md
# Chen Hao Limit-Up Sentiment View: [Subject]

## Verdict
Aggressive Buy / Watch Board / Sentiment Cooling / Pass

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
