---
name: tw-ecom-logistics-cross-border
description: 'Skeleton, body not yet written. Intended to cover cross-border shipping for Taiwan: choosing DHL, FedEx, UPS or Chunghwa Post international, DDP versus DDU terms, export documents, labels and returns. Use when a user says ''which courier for this international parcel?''.'
metadata:
  category: WP-01 電商
  domain: ecommerce-tw
  layer: logistics
  related_mcps: []
  related_skills:
  - tw-ecom-compliance-cross-border
  - xborder-logistics
  - xborder-sea-entry
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - logistics
  - cross-border
license: MIT
---

## When to use

- Comparing DHL, FedEx, UPS or Chunghwa Post for a specific international lane
- Preparing commercial invoice and packing documents for an export shipment

# Cross-Border Logistics

> **STATUS: SKELETON** — body pending.

## When to use this skill

- Choosing a carrier for TW → overseas or overseas → TW shipments
- Estimating shipping cost, transit time, or DDP total landed cost
- Managing customs clearance operations (報關) and document prep
- Handling returns from overseas buyers
- Comparing DHL / FedEx / UPS / Chunghwa Post international (郵局 國際) for a given route

## Do NOT use when

- Duty/tax calculation, HS-code classification, or customs declaration (報單) filing → `tw-ecom-compliance-cross-border`
- Cross-border e-commerce (境外電商) sales-tax registration → `tw-ecom-compliance-cross-border`
- Domestic TW logistics → `tw-ecom-logistics-home` / `tw-ecom-logistics-cvs`

## Core concepts

TODO: DDP vs DDU trade-offs (landed cost transparency, liability shift), carrier-choice framework (weight / speed / destination / DDP capability), customs document prep (commercial invoice (商業發票), packing list (包裝明細), certificate of origin (原產地證明)), label standards per carrier, returns friction and cost structure. NOTE: HS-code classification, de minimis thresholds, and duty/VAT rates belong in `tw-ecom-compliance-cross-border` — do not duplicate here.

## Decision tree

TODO: carrier by destination / weight / speed / DDP preference.

## Implementation guidance

TODO: customs doc prep, label generation, tracking reconciliation.

## Gotchas

TODO: 5-6 pitfalls (HS misclassification, DDP total cost shock, returns black hole, restricted-items list, FTZ vs general customs).

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `tw-ecom-compliance-cross-border`
- `xborder-logistics`, `xborder-sea-entry`

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
