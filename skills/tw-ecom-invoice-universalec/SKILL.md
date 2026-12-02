---
name: tw-ecom-invoice-universalec
description: Skeleton, body not yet written. Intended to cover issuing Taiwan e-invoices through UniversalEC as the value-added service center, its 27 tools, and migration from ezPay. Use when a user says 'our invoice center is UniversalEC' or 'switch invoice providers to UniversalEC'.
metadata:
  category: WP-05 Taiwan Startups (台灣創業)
  domain: ecommerce-tw
  layer: invoice
  related_mcps:
  - mcp-universalec-e-invoice
  related_skills:
  - tw-einvoice-guide
  - tw-ecom-invoice-ezpay
  - tw-ecom-invoice-carrier
  - tw-ecom-invoice-void
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - e-invoice
  - universalec
  - tax-compliance
license: MIT
---

## When to use

- A merchant already uses UniversalEC and needs an invoice flow
- Migrating e-invoice issuance from ezPay to UniversalEC

# UniversalEC (汎宇電商) E-Invoice Integration

> **STATUS: SKELETON** — body pending.

## When to use this skill

- Merchant uses UniversalEC as its value-added service center (加值服務中心)
- Migrating between ezPay and UniversalEC
- Using UniversalEC-specific features (27 tools — richer than ezPay's 7)
- Reconciling UniversalEC ↔ MOF platform

## Do NOT use when

- Using ezPay → `tw-ecom-invoice-ezpay`
- Direct MOF → `tw-einvoice-guide`

## Core concepts

TODO: UniversalEC market position, tool-set breadth.

## Decision tree

TODO: UniversalEC vs ezPay trade-offs.

## Implementation guidance

TODO: the 27 tool categories, common flows.

## Gotchas

TODO.

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `tw-ecom-invoice-ezpay` (parallel skill)
- `tw-einvoice-guide`

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
