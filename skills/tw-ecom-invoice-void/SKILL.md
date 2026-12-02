---
name: tw-ecom-invoice-void
description: 'Skeleton, body not yet written. Intended to give the decision path for Taiwan e-invoice corrections after a refund: same-period void versus cross-period allowance, bimonthly boundary checks and accounting follow-up. Use when a user says ''refund after invoicing, void or allowance?''.'
metadata:
  category: WP-05 Taiwan Startups (台灣創業)
  domain: ecommerce-tw
  layer: invoice
  related_mcps: []
  related_skills:
  - tw-einvoice-guide
  - tw-ecom-invoice-ezpay
  - tw-ecom-payment-dispute
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - e-invoice
  - void
  - allowance
license: MIT
---

## When to use

- Deciding between voiding an invoice and issuing an allowance after a refund
- Checking whether a refund crosses a bimonthly invoice period boundary

# Invoice Void & Allowance (作廢 / 折讓)

> **STATUS: SKELETON** — body pending.

## When to use this skill

- A return / refund occurs within same bimonthly → void
- A return / refund crosses bimonthly boundary → 折讓 (allowance)
- Debugging invoice state inconsistency post-refund
- Building void / allowance SOP

## Do NOT use when

- Initial issuance → issuance-layer skill
- Tax filing impact → `tw-tax-basics`

## Core concepts

TODO: void vs 折讓, bimonthly boundary, accounting implications.
NOTE (when filling in): This skill only covers the decision logic for "which path to choose" and does not repeat API call details.
`tw-ecom-invoice-ezpay` already has the full void_invoice / issue_allowance / trigger_allowance steps;
`tw-ecom-invoice-universalec` is the same. The Implementation guidance of this skill should only provide a decision framework,
and use "→ see tw-ecom-invoice-ezpay / -universalec" to point to the API layer.

## Decision tree

TODO: given refund date vs issuance date → void or 折讓.

## Implementation guidance

TODO: SOP after the decision path (accounting entries, customer notification, 字軌 (invoice number track) impact).
Do not repeat the API parameters of void_invoice / issue_allowance / trigger_allowance — those are in the ezpay/universalec skill.

## Gotchas

TODO: 5-6 pitfalls (boundary off-by-one, 字軌 reservation, lottery invalidation, allowance numbering).

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `tw-ecom-invoice-ezpay`
- `tw-ecom-payment-dispute`

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
