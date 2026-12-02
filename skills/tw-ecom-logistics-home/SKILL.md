---
name: tw-ecom-logistics-home
description: 'Skeleton, body not yet written. Intended to cover Taiwan home delivery among Black Cat, Pelican Express, Hsinchu Logistics and Chunghwa Post: label APIs, batch printing, redelivery and island surcharges. Use when a user says ''set up home delivery'' or ''schedule a redelivery''.'
metadata:
  category: WP-01 E-commerce (電商)
  domain: ecommerce-tw
  layer: logistics
  related_mcps: []
  related_skills:
  - tw-ecom-logistics-cvs
  - tw-ecom-logistics-cold-chain
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - logistics
  - home-delivery
license: MIT
---

## When to use

- Choosing a home-delivery carrier by region and parcel volumetric size
- Scheduling a second delivery attempt after a failed home delivery

# Home Delivery Logistics (Home Delivery, 宅配)

> **STATUS: SKELETON** — body pending.

## When to use this skill

- Choosing among Black Cat / Taiwan Pelican Express / Hsinchu Logistics / Chunghwa Post for home delivery
- Integrating label API / batch printing
- Handling redelivery (second delivery attempt, 二次配) scheduling
- Outer-island (離島) surcharge handling
- Time-slot delivery options

## Do NOT use when

- CVS pickup → `tw-ecom-logistics-cvs`
- Cold-chain / frozen → `tw-ecom-logistics-cold-chain`

## Core concepts

TODO: carrier pricing by volumetric size (材積) vs weight, regional coverage differences, SLA promises.

## Decision tree

TODO: carrier pick by region / weight / delivery speed (時效).

## Implementation guidance

TODO: label API, batch upload, tracking webhook.

## Gotchas

TODO: 5-6 pitfalls (volumetric-size-based upcharge, outer-island surcharge opacity, tracking update lag, failed delivery handling, fragile-item insurance).

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `tw-ecom-logistics-cvs`

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
