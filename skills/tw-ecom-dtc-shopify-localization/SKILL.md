---
name: tw-ecom-dtc-shopify-localization
description: 'Skeleton, body not yet written. Intended to cover running Shopify for Taiwan: Traditional Chinese and NT$ localization, ECPay, NewebPay or TapPay payment apps, CVS and Black Cat shipping apps and e-invoice hooks. Use when a user says ''set up Shopify for Taiwan'' or ''add ECPay to our Shopify store''.'
metadata:
  category: WP-01 電商
  domain: ecommerce-tw
  layer: platform
  related_mcps: []
  related_skills:
  - tw-ecom-channel-strategy
  - tw-ecom-payment-newebpay
  - tw-ecom-logistics-cvs
  - tw-ecom-invoice-ezpay
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - e-commerce
  - shopify
  - localization
license: MIT
---

## When to use

- Adapting a global Shopify theme to Traditional Chinese and NT$ pricing
- Choosing a Taiwan payment or convenience-store shipping app for Shopify

# Shopify for Taiwan

> **STATUS: SKELETON** — body pending.

## When to use this skill

- Setting up a new Shopify store targeting Taiwan customers
- Adding TW-specific payment apps (ECPay, NewebPay, TapPay) to Shopify
- Adding TW-specific shipping apps (CVS 7-11/全家, 黑貓)
- Integrating e-invoice issuance with Shopify order events
- Adapting a global theme for Traditional Chinese + NT$ pricing

## Do NOT use when

- Non-Taiwan Shopify work → use generic Shopify docs
- Shopline/91APP platform work → use their specific skills

## Core concepts

TODO: Shopify market/region config, app-based extension model (TW via marketplace apps, not native), why no official mcp-shopify yet for TW context.

## Decision tree

TODO: when Shopify beats Shopline/91APP for TW (brand-led international expansion, heavy theme customization need).

## Implementation guidance

TODO: app selection, localization checklist, e-invoice hook.

## Gotchas

TODO: 5-6 pitfalls (theme i18n gaps, app double-charging, payment app settlement differences, CVS shipping quirks).

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `tw-ecom-channel-strategy`
- `tw-ecom-payment-newebpay`
- `tw-ecom-logistics-cvs`

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
