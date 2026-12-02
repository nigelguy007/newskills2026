---
name: tw-ecom-payment-ecpay
description: 'Integrates ECPay (綠界) for Taiwan e-commerce: credit card, ATM and convenience store payment codes, CVS pickup with cash on delivery, CheckMacValue signing and callback handling. Skeleton; body pending. Use when setting up ECPay, verifying CheckMacValue, or combining CVS pickup with COD.'
metadata:
  category: WP-05 Taiwan Startups
  domain: ecommerce-tw
  layer: payment
  related_mcps:
  - mcp-ecpay
  related_skills:
  - tw-payment-integration
  - tw-ecom-payment-newebpay
  - tw-ecom-logistics-cvs
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - payment
  - ecpay
  - fintech
license: MIT
---

## When to use

- Integrating ECPay credit card, ATM or convenience store payment codes
- Computing or verifying a CheckMacValue signature for an ECPay callback
- Combining CVS store pickup with cash on delivery through ECPay

# ECPay (綠界) Integration

> **STATUS: SKELETON** — body pending.

## When to use this skill

- Integrating ECPay for credit card / ATM / CVS payment codes / convenience store pickup with cash on delivery
- Combining ECPay logistics + payment in one flow
- Computing / verifying CheckMacValue signatures
- Handling ECPay callback webhooks
- Reconciliation with the ECPay merchant portal

## Do NOT use when

- Non-ECPay provider → specific skill for that provider
- Pure logistics (no payment) → `tw-ecom-logistics-cvs`

## Core concepts

TODO: ECPay positioning, CheckMacValue signature, the combined CVS pickup + COD model.

## Decision tree

TODO: when ECPay's combined flow beats separating payment vs shipping.

## Implementation guidance

TODO: merchant setup, first txn, COD-at-pickup reconciliation.

## Gotchas

TODO: 5-6 pitfalls (CheckMacValue param ordering / URL encoding gotchas, COD settlement offset, CVS pickup failure refund flow, cross-sandbox credential leakage, overseas card compatibility).

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `tw-payment-integration`
- `tw-ecom-logistics-cvs`

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
