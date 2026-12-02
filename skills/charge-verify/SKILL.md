---
name: charge-verify
description: Internal stage of the charge skill that turns an opaque returned credential reference into an exact provider-verifier request, through the native payment.charge_verification_request tool. Not an operator entrypoint; use the charge skill. Use when the charge workflow reaches its verification step.
runx:
  category: payments
license: MIT
---

## When to use

- Running the charge workflow and reaching its verification stage
- Preparing the single-use verifier request for a returned payment credential

# charge-verify

Internal graph stage for `charge`. It delegates deterministic validation,
digesting, and packet construction to the native `payment.charge_verification_request` tool.
Do not call it as an operator entrypoint; use `charge`.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [runxhq/runx](https://github.com/runxhq/runx) (commit `unknown`), licensed under **MIT**. The original licence text is in `LICENSES/runxhq__runx.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
