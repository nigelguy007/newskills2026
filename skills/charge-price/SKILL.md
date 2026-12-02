---
name: charge-price
description: Internal stage of the charge skill that validates a structured tool call and provider pricing policy, then derives the amount, currency and bounded payment request through the native payment.charge_price tool. Not an operator entrypoint; use the charge skill. Use when the charge workflow reaches its pricing step.
runx:
  category: payments
license: MIT
---

## When to use

- Running the charge workflow and reaching its pricing stage
- Deriving the price for a paid tool call from provider policy

# charge-price

Internal graph stage for `charge`. It delegates deterministic validation,
digesting, and packet construction to the native `payment.charge_price` tool.
Do not call it as an operator entrypoint; use `charge`.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [runxhq/runx](https://github.com/runxhq/runx) (commit `unknown`), licensed under **MIT**. The original licence text is in `LICENSES/runxhq__runx.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
