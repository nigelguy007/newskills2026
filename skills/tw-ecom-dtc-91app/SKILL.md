---
name: tw-ecom-dtc-91app
description: 'Skeleton, body not yet written. Intended to cover integrating 91APP for Taiwan DTC stores through mcp-91app: order, product and member sync, OMO flows, promotions and comparison with Shopline. Use when a user says ''sync 91APP orders to our CRM'' or ''run an OMO flow on 91APP''.'
metadata:
  category: WP-01 電商
  domain: ecommerce-tw
  layer: platform
  related_mcps:
  - mcp-91app
  related_skills:
  - tw-ecom-channel-strategy
  - tw-ecom-dtc-shopline
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - e-commerce
  - 91app
  - platform
  - integration
license: MIT
---

## When to use

- Syncing orders, products or members between 91APP and an internal CRM
- Comparing 91APP with Shopline for a mid-market Taiwan brand

# 91APP Integration Methodology

> **STATUS: SKELETON** — body pending.

## When to use this skill

- Integrating with 91APP via mcp-91app
- Running OMO (online-merge-offline) flows specific to 91APP
- Syncing member data between 91APP and CRM
- Debugging 91APP promotion / coupon flows
- Comparing 91APP vs Shopline for the mid-market DTC segment

## Do NOT use when

- You need generic platform selection guidance → use `tw-ecom-channel-strategy`
- You need 91APP API schema docs → consult mcp-91app README directly

## Core concepts

TODO: 91APP app-first positioning, OMO model, member-centric architecture.

## Decision tree

TODO: which mcp-91app tool for which task.

## Implementation guidance

TODO: order sync, member sync, promotion setup, inventory sync flows.

## Gotchas

TODO: 5-6 pitfalls (candidates: OMO state drift, promotion stacking rules, member merge across web/app, quota limits).

## IRON LAW

TODO: one non-obvious constraint.

## Output Format

TODO.

## Related

- `tw-ecom-channel-strategy`
- `tw-ecom-dtc-shopline` (methodology template)

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
