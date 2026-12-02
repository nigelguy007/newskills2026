---
name: tw-ecom-analytics-ga4
description: 'Skeleton, body not yet written. Intended to cover GA4 Enhanced Ecommerce setup for Taiwan stores: TWD currency, tax-inclusive revenue, Looker Studio reporting and BigQuery export. Use when a user says ''set up GA4 for my TW store'' or ''audit our GA4 ecommerce events''.'
metadata:
  category: WP-01 電商
  domain: ecommerce-tw
  layer: analytics
  related_mcps: []
  related_skills:
  - ecom-analytics
  - data-cohort-analysis
  - tw-ecom-analytics-benchmarks
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - e-commerce
  - ga4
  - analytics
license: MIT
---

## When to use

- Adding view_item, add_to_cart and purchase events to a Taiwan storefront
- Auditing a GA4 setup for tax-inclusive revenue and TWD currency

# GA4 for Taiwan E-Commerce

> **STATUS: SKELETON** — body pending.

## When to use this skill

- Instrumenting a TW store with GA4 Enhanced Ecommerce
- Auditing an existing GA4 setup for TW conventions
- Designing Looker Studio reports for TW KPI
- Setting up BigQuery export
- Attributing across LINE OA / marketplace channels

## Do NOT use when

- Generic analytics → `ecom-analytics`
- Benchmarks only → `tw-ecom-analytics-benchmarks`

## Core concepts

TODO: GA4 event model, 含稅 revenue handling, currency = TWD, content_group usage for 檔期.

## Decision tree

TODO: event → parameter mapping for TW conventions.

## Implementation guidance

TODO: dataLayer template, tag setup, consent mode, BigQuery export.

## Gotchas

TODO: 5-6 pitfalls (含稅 double-count, cross-domain marketplace attribution, LINE IAB tracking block, consent-mode revenue undercount, parameter cardinality limits).

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `ecom-analytics`
- `tw-ecom-analytics-benchmarks`

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
