---
name: tw-ecom-invoice-carrier
description: 'Skeleton, body not yet written. Intended to cover Taiwan e-invoice carrier UX: mobile barcode, Citizen Digital Certificate and member carriers, scan-widget choice, client-side validation, and donation-code flows. Use when a user says ''the carrier number keeps getting rejected'' or ''add a donation code option''.'
metadata:
  category: WP-05 台灣創業
  domain: ecommerce-tw
  layer: invoice
  related_mcps: []
  related_skills:
  - tw-einvoice-guide
  - tw-ecom-invoice-ezpay
  last_verified: 2026-04
  status: skeleton
  tags:
  - taiwan
  - e-invoice
  - carrier
license: MIT
---

## When to use

- Designing a checkout carrier field with validation and clear error text
- Adding a donation-code option to an e-invoice checkout flow

# E-Invoice Carriers (載具)

> **STATUS: SKELETON** — body pending.

## When to use this skill

- Designing carrier-scan UX at checkout
- Implementing member-carrier consolidation
- Adding the 捐贈碼 (donation code) donation flow
- Handling prize-draw (中獎) winner notification
- Debugging carrier-format rejections

## Do NOT use when

- Landscape overview → `tw-einvoice-guide`
- Specific value-added service center (加值中心) API → `tw-ecom-invoice-ezpay` / `-universalec`

## Core concepts

TODO: carrier types, format specs, validation rules.
NOTE (to be filled in when this skill is written): The format specs (mobile barcode: `/` + 7 alphanumeric characters; Citizen Digital Certificate: 2 letters + 14 digits)
are already covered in detail in the Gotchas of `tw-ecom-invoice-ezpay`. This skill does not repeat the format specs;
instead it focuses on the UX layer: which layer to run validation in, how to design error messages, and how to choose a scanning component.

## Decision tree

TODO: which carrier to default to given context (e.g., has a member account → member carrier; no account → prompt for the mobile barcode; B2B → no carrier needed).

## Implementation guidance

TODO: scan widget selection and integration, client-side validation flow, member-carrier linking (binding a member account to a mobile barcode).
Do not repeat the explanation of the `issue_invoice` carrier_type / carrier_num parameters — those belong in the ezpay/universalec skills.

## Gotchas

TODO: 5-6 pitfalls.

## IRON LAW

TODO.

## Output Format

TODO.

## Related

- `tw-einvoice-guide`

_Last verified: 2026-04_

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
