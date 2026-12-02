---
name: pay-reserve
description: Mints and proves one single-use child payment authority from a quote and the parent authority, binding an idempotency key and capability to one downstream harness with approval left pending. Use as the reservation stage of the spend workflow, before any payment rail is touched.
license: MIT
---

## When to use

- Minting a single-use child payment authority
- Binding an idempotency key to one downstream harness
- After a quote is ready and before any rail is contacted

# Pay Reserve

Use this internal stage only through the canonical `spend` graph. The native
`payment.reserve` boundary re-mints the child from the full parent term,
computes the subset proof, and binds one idempotency key and capability to one
downstream harness and act.

The emitted approval state is pending. Reservation does not approve the spend,
contact a provider, move money, or claim settlement. Over-wide quotes, mismatched
authority data, authority references without terms, and invalid target bindings
fail before any rail is touched.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [runxhq/runx](https://github.com/runxhq/runx) (commit `unknown`), licensed under **MIT**. The original licence text is in `LICENSES/runxhq__runx.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
