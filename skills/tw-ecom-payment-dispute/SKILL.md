---
name: tw-ecom-payment-dispute
description: 'Handles Taiwan e-commerce payment disputes: credit card chargebacks, refunds that cross bimonthly invoice periods (折讓), acquirer dispute timelines and evidence packets. Skeleton; body pending. Use when a customer files a chargeback, a refund crosses an invoice period, or a dispute SOP is needed.'
metadata:
  category: WP-05 台灣創業
  domain: ecommerce-tw
  layer: payment
  related_mcps: []
  related_skills:
  - tw-payment-integration
  - tw-ecom-payment-newebpay
  - tw-ecom-payment-ecpay
  - tw-ecom-invoice-void
  - tw-ecom-compliance-consumer
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - payment
  - dispute
  - chargeback
license: MIT
---

## When to use

- A customer files a credit card chargeback on a Taiwan online order
- A refund must be issued after the bimonthly invoice period has closed
- Drafting an internal dispute SOP with evidence packets for an acquirer

# Payment Dispute Handling

> **STATUS: SKELETON** — body pending.

## When to use this skill

- A customer has filed a credit card chargeback
- Issuing a refund that crosses the bimonthly invoice boundary
- Building an internal dispute-handling SOP
- Preparing evidence packets for acquirer review
- Reconciling dispute outcomes against invoice state

## Do NOT use when

- Simple same-period refund → gateway-specific skill
- Consumer-law-level dispute (鑑賞期) → `tw-ecom-compliance-consumer`

## Core concepts

TODO: chargeback vs 退刷 vs 折讓, typical acquirer timelines, reason codes.

## Decision tree

TODO: given reason code → response path.

## Implementation guidance

TODO: evidence packet structure, 折讓 triggering logic, accounting entries.

## Gotchas

TODO: 5-6 pitfalls (bimonthly boundary, dual-refund double-charge, reason-code mismatch, evidence deadline, acquirer dialect differences).

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `tw-ecom-compliance-consumer`
- `tw-ecom-invoice-void`

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
