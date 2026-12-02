---
name: duanyongping-benfen-value
description: Evaluates a stock or business through Duan Yongping's benfen value lens (understand the business, good business at the right price, long hold), returning an Own, Watch, Too Hard, Too Expensive or Pass verdict. Use when the user says 'evaluate this stock with 段永平's approach' or 'is this a good business at the right price'.
invest: ./invest.md
license: MIT
---

## When to use

- Deciding whether a business is understandable and worth a long hold
- Checking whether a quality company's price leaves a margin of safety
- Writing an investment view with explicit invalidation conditions

# Duan Yongping Benfen Value

Use this skill to apply Duan Yongping (段永平) -style judgment.

## When To Use

Use this skill when the user asks for:

- benfen-style value analysis
- whether a business is good and understandable
- long-term hold decision
- whether price is right for a quality business

Trigger phrases include `段永平`, `Duan Yongping`, `benfen`, `本分`, `good business right price`, `做对的事情`, `时间的朋友`.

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

1. Ask: do I understand this business? If not, stop.
2. Judge: is it a good business? Moat, pricing power, durable economics.
3. Check: is the price right? Is there margin of safety?
4. Verify: is management honest and aligned?
5. Decide: if all pass, own it and hold. If any fails, pass.

## Output Format

```md
# Duan Yongping Benfen Value View: [Subject]

## Verdict
Own / Watch / Too Hard / Too Expensive / Pass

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
