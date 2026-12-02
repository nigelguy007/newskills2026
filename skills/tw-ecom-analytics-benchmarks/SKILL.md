---
name: tw-ecom-analytics-benchmarks
description: Skeleton, body not yet written. Intended to give Taiwan e-commerce benchmark ranges for CVR, ROAS, LTV, AOV, repeat rate and cart abandonment by vertical and channel, each with a cited source. Use when a merchant asks 'is my CVR good?' or 'what ROAS should I expect?'.
metadata:
  category: WP-01 電商
  domain: ecommerce-tw
  layer: analytics
  related_mcps: []
  related_skills:
  - ecom-analytics
  - tw-ecom-analytics-ga4
  - biz-unit-economics
  - biz-cac-ltv
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - e-commerce
  - benchmarks
  - metrics
license: MIT
---

## When to use

- A merchant asks whether their CVR, ROAS or AOV is good for the vertical
- Sizing revenue or ad-spend projections for a Taiwan business case

# Taiwan E-Commerce Benchmarks

> **STATUS: SKELETON** — body pending.

## When to use this skill

- A merchant asks "is my CVR / ROAS / LTV good?"
- Sizing a business case (revenue / ad-spend projections)
- Comparing performance across verticals or channels
- Investor / banker deck benchmarks

## Do NOT use when

- Instrumentation itself → `tw-ecom-analytics-ga4`
- Unit economics framework → `biz-unit-economics`

## Core concepts

TODO: benchmark tables by vertical × channel, sourced ranges with citations.

## Decision tree

TODO: merchant profile → applicable benchmark row.

## Implementation guidance

TODO: comparison template, outlier-flag criteria, what to do when outside range.

## Gotchas

TODO: 5-6 pitfalls (stale benchmarks, vertical misclassification, channel-mix distortion, attribution-model divergence, peak-period distortion).

## IRON LAW

TODO (candidate: "All benchmark ranges must cite source + year. An uncited number is worse than no number.").

## Output Format

TODO.

## Related

- `ecom-analytics`
- `biz-unit-economics`, `biz-cac-ltv`

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
