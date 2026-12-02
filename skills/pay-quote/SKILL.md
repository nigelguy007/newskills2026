---
name: pay-quote
description: Converts one structured payment signal into a bounded, read-only quote and requested payment authority, checked against the parent authority for amount, currency, rail and counterparty. Use only as a stage inside the spend workflow, before any reservation or payment rail is contacted.
license: MIT
---

## When to use

- Producing a bounded payment quote inside the spend workflow
- Checking a payment signal against parent authority
- Before any reservation is minted

# Pay Quote

Use this internal stage only through the canonical `spend` graph. It invokes
the native `payment.quote` tool; no model authors amounts, rails, authority
terms, ids, or evidence.

The caller must supply a full typed parent `AuthorityTerm`. A grant reference
alone is not authority and is refused. The native boundary checks amount,
currency, rail, realm, counterparty, operation, aggregate limits, single-use
capability, and idempotency material before emitting `runx.payment.quote.v1`.

This stage is read-only. It does not reserve budget, mint a capability, request
approval, contact a payment rail, or claim settlement.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [runxhq/runx](https://github.com/runxhq/runx) (commit `unknown`), licensed under **MIT**. The original licence text is in `LICENSES/runxhq__runx.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
