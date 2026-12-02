---
name: tw-ecom-compliance-pdpa
description: 'Skeleton, body not yet written. Intended to cover PDPA compliance for Taiwan e-commerce: member signup consent, cookie consent, order-data retention, data access requests and cross-border data transfer. Use when a user says ''write our member consent text'' or ''handle a customer''s data access request''.'
metadata:
  category: WP-05 Taiwan Startups (台灣創業)
  domain: ecommerce-tw
  layer: compliance
  related_mcps: []
  related_skills:
  - law-gdpr-pdpa
  - tw-ecom-compliance-consumer
  - tw-ecom-operations-line-oa
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - compliance
  - pdpa
  - privacy
license: MIT
---

## When to use

- Designing consent text for a Taiwan store's member signup form
- Responding to a customer's request for their stored personal data

# E-Commerce PDPA Compliance

> **STATUS: SKELETON** — body pending.

## When to use this skill

- Designing member signup consent for a TW store
- Building cookie-consent banner for TW traffic
- Responding to DSAR (resident data subject access request)
- Designing data-retention policy for order / payment data
- Cross-border transfer (TW → AWS US / GCP APAC)

## Do NOT use when

- Generic PDPA / GDPR concepts → `law-gdpr-pdpa`
- Marketing consent for LINE OA → `tw-ecom-operations-line-oa`

## Core concepts

TODO: PDPA (個資法) Article 5 specific-purpose principle, Article 8 duty to notify (告知義務), and the split between collection vs processing vs use.

## Decision tree

TODO: data flow → consent form design.

## Implementation guidance

TODO: consent form template, DSAR SOP, retention schedule, cross-border transfer assessment.

## Gotchas

TODO: 5-6 pitfalls (opt-in vs opt-out confusion, third-party embed leakage, employee access logging, data-breach 72hr notification).

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `law-gdpr-pdpa`
- `tw-ecom-operations-line-oa`

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
