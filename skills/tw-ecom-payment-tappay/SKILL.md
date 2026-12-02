---
name: tw-ecom-payment-tappay
description: 'Covers TapPay for Taiwan e-commerce: Web, iOS and Android SDKs, 3DS 2.0 flow, Apple Pay, Google Pay and LINE Pay through TapPay, and TCS tokenized recurring charges. Skeleton; body pending. Use when TapPay is the chosen PSP, adding TapPay to checkout, or debugging a 3DS flow.'
metadata:
  category: WP-05 台灣創業
  domain: ecommerce-tw
  layer: payment
  related_mcps: []
  related_skills:
  - tw-payment-integration
  - tw-ecom-payment-newebpay
  - tw-ecom-payment-dispute
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - payment
  - tappay
  - fintech
license: MIT
---

## When to use

- Adding TapPay to a web, iOS or Android checkout
- Enabling Apple Pay, Google Pay or LINE Pay through TapPay
- Debugging a 3DS 2.0 challenge failure on a TapPay card payment

# TapPay Integration for Taiwan E-Commerce

> **STATUS: SKELETON** — body pending.

## When to use this skill

- Integrating TapPay Web/iOS/Android SDK
- Adding Apple Pay / Google Pay / LINE Pay via TapPay
- Implementing TCS (tokenized recurring payments)
- Debugging 3DS 2.0 flow issues on TapPay
- Comparing TapPay vs NewebPay / ECPay for a specific use case

## Do NOT use when

- Generic TW payment gateway selection → `tw-payment-integration`
- Non-TapPay provider → their specific skill

## Core concepts

TODO: TapPay positioning (mobile-first), TapPay Direct vs TapPay Pay by Prime, TCS flow.

## Decision tree

TODO: when TapPay outperforms NewebPay/ECPay.

## Implementation guidance

TODO: Prime token acquisition, 3DS handling, TCS card binding + charge.

## Gotchas

TODO: 5-6 pitfalls (Prime token TTL, 3DS interstitial UX, TCS unbind on card expiry, Apple Pay domain verification, sandbox-to-prod merchant switch).

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `tw-payment-integration` for gateway comparison
- `tw-ecom-payment-dispute` for refund / chargeback handling

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
