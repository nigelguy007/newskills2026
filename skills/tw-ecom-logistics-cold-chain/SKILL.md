---
name: tw-ecom-logistics-cold-chain
description: 'Skeleton, body not yet written. Intended to cover shipping refrigerated and frozen goods in Taiwan: Pelican Express and Black Cat cold services, CVS limits, cold packs or dry ice, island coverage and shelf-life SLAs. Use when a user says ''ship frozen desserts'' or ''send fresh food by courier''.'
metadata:
  category: WP-01 E-commerce (電商)
  domain: ecommerce-tw
  layer: logistics
  related_mcps: []
  related_skills:
  - tw-ecom-logistics-home
  - tw-ecom-compliance-product
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - logistics
  - cold-chain
license: MIT
---

## When to use

- Shipping frozen desserts or fresh food from a Taiwan store to customers
- Choosing cold packs or dry ice for a temperature-sensitive order

# Cold-Chain Logistics

> **STATUS: SKELETON** — body pending.

## When to use this skill

- Shipping fresh food (生鮮) / frozen goods (冷凍) / ice cream (冰品) / pharmaceuticals (藥品) / health supplements (保健品)
- Choosing refrigerated (冷藏) vs frozen (冷凍) service level
- Packaging spec: cold packs (保冷劑) vs dry ice (乾冰), insulation grade
- Handling shelf-life loss from failed deliveries
- Regional service coverage (outlying islands (離島), remote areas (偏遠地區))

## Do NOT use when

- Ambient-temp goods → `tw-ecom-logistics-home` or `-cvs`
- Regulatory aspects of food (食品) / pharmaceuticals (藥品) → `tw-ecom-compliance-product`

## Core concepts

TODO: refrigerated (冷藏, 0-7°C) vs frozen (冷凍, -18°C), packaging physics, cost structure.

## Decision tree

TODO: cold-chain required? carrier choice? package spec?

## Implementation guidance

TODO: vendor onboarding, test shipments, insurance, loss SOP.

## Gotchas

TODO: 5-6 pitfalls (Friday / weekend hold risk, no cold service to outlying islands (離島), CVS cold-chain capacity, insurance claim friction, dry ice (乾冰) export restriction).

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `tw-ecom-logistics-home`
- `tw-ecom-compliance-product`

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
