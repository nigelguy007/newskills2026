---
name: usv-network-effects
description: Applies a USV-style investment lens to a marketplace, platform, network, or protocol, assessing network effects, density, defensibility, and monetization. Returns a verdict such as Network Invest, Watch, or Pass, with missing-data notes. Use when the user asks 'is this marketplace defensible' or 'screen this platform'.
invest: ./invest.md
license: MIT
---

## When to use

- Diligence on a marketplace or platform startup
- Assessing whether a protocol or network has real network effects
- Screening a network business for defensibility before investing

# USV Network Effects

Use this skill to apply Union Square Ventures-style judgment.

## When To Use

Use this skill when the user asks for:

- marketplace diligence
- network-effect analysis
- protocol/platform evaluation
- defensibility review
- USV-style network business screen

Trigger phrases include `USV`, `network effects`, `marketplace defensibility`, `protocol`, `platform openness`, `viral distribution`.

## Do Not Use When

- Another investor skill fits the setup better.
- Critical primary evidence is unavailable.
- The user wants guaranteed returns or unbounded risk.
- The request is generic chatter with no decision.

## Inputs Needed

- Company, startup, token, report target, or market context
- Primary documents, product data, user/revenue evidence, or research materials
- Time horizon, capital structure, and risk constraints
- Valuation or round pricing if sizing/commitment is requested

## Process

1. Identify the network nodes and interactions.
2. Test whether density improves product value.
3. Assess defensibility and reverse-network-effect risks.
4. Underwrite monetization without destroying the network.

## Output Format

```md
# USV Network Effects View: [Subject]

## Verdict
Network Invest / Watch / Weak Defensibility / Commodity App / Pass

## Thesis

## Evidence

## Risks

## Action Plan

## Invalidation

## Missing Data
```

## Guardrails

- Do not force conviction without evidence.
- Do not ignore incentives, structure, or liquidity/risk constraints.
- Separate facts, assumptions, and judgment.
- Do not present this as financial advice.

## Questflow Use

In Questflow, this skill is best used as a specialized judgment module for research workflows, Fund theses, diligence, monitoring, and decision support.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [questflowai/investorskills](https://github.com/questflowai/investorskills) (commit `806a5d76db58`), licensed under **MIT**. The original licence text is in `LICENSES/questflowai__investorskills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
