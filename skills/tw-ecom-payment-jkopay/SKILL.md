---
name: tw-ecom-payment-jkopay
description: 'Covers 街口支付 (JKOPay) for Taiwan e-commerce: web and app payment flows, JKO 幣 rewards, settlement cycles and refund or void handling. Skeleton; body pending. Use when adding JKOPay at checkout, reconciling JKO 幣 promotions, or comparing JKOPay with LINE Pay for younger shoppers.'
metadata:
  category: WP-05 台灣創業
  domain: ecommerce-tw
  layer: payment
  related_mcps: []
  related_skills:
  - tw-payment-integration
  - tw-ecom-payment-tappay
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - payment
  - jkopay
  - e-wallet
license: MIT
---

## When to use

- Adding 街口支付 as a payment option on a web or app checkout
- Reconciling JKO 幣 rewards or promotions against settled orders
- Refunding or voiding a JKOPay transaction through the merchant API

# 街口支付 (JKOPay) Integration

> **STATUS: SKELETON** — body pending.

## When to use this skill

- Adding 街口支付 as a payment option (web or in-app)
- Reconciling JKO 幣 rewards / promotions
- Handling refund / void via JKO API
- Comparing JKO vs LINE Pay for the younger TW demographic

## Do NOT use when

- Generic wallet → covered elsewhere
- Non-JKO wallet → specific skill

## Core concepts

TODO: JKO merchant portal, demographic fit, 幣 rewards model.

## Decision tree

TODO: when JKO adds real conversion lift.

## Implementation guidance

TODO: merchant setup, web integration, app integration, refund.

## Gotchas

TODO: 5-6 pitfalls.

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `tw-payment-integration`

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
