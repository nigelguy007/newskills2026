---
name: tw-ecom-logistics-cvs
description: 'Skeleton, body not yet written. Intended to cover convenience-store pickup in Taiwan: store-selection widget, chain choice among 7-11, FamilyMart, Hi-Life and OK Mart, label formats, COD reconciliation and returns. Use when a user says ''add 7-11 pickup to checkout'' or ''the CVS label will not print''.'
metadata:
  category: WP-01 E-commerce (電商)
  domain: ecommerce-tw
  layer: logistics
  related_mcps:
  - mcp-ecpay-logistics
  related_skills:
  - tw-ecom-logistics-home
  - tw-ecom-payment-ecpay
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - logistics
  - cvs
  - super-pickup
license: MIT
---

## When to use

- Adding a 7-11 or FamilyMart store selector to Taiwan checkout
- Reconciling cash-on-delivery payments collected at pickup stores

# Convenience Store Pickup (超商取貨)

> **STATUS: SKELETON** — body pending.

## When to use this skill

- Setting up CVS pickup (超取) for a TW e-commerce store
- Choosing which chains to support (7-11 vs FamilyMart (全家) vs Hi-Life (萊爾富) vs OK Mart)
- Integrating store-selection widget on checkout
- Handling COD (pay-at-pickup, 超取付款) reconciliation
- Managing CVS return flows

## Do NOT use when

- Home delivery (宅配) → `tw-ecom-logistics-home`
- Cross-border → `tw-ecom-logistics-cross-border`

## Core concepts

TODO: chain-specific quirks, bulk (大宗) vs standard (一般) pickup, label formats, SLA.

## Decision tree

TODO: chain mix based on customer geo + avg order value.

## Implementation guidance

TODO: widget integration, label print, COD settlement, return flow.

## Gotchas

TODO: 5-6 pitfalls (label format divergence per chain, overweight rejection, address-to-store mismatch, COD settlement lag, store-closed edge case).

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `tw-ecom-payment-ecpay` (combined COD flow)

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
