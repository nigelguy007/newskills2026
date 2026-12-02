---
name: charge-challenge
description: Internal stage of the charge skill that turns a provider price into a deterministic, replay-safe payment challenge with an idempotency packet, through the native payment.charge_challenge tool. Not an operator entrypoint; use the charge skill. Use when the charge workflow reaches its challenge step.
runx:
  category: payments
license: MIT
---

## When to use

- Running the charge workflow and reaching its challenge stage
- Binding a provider price to an idempotent payment challenge

# charge-challenge

Internal graph stage for `charge`. It delegates deterministic validation,
digesting, and packet construction to the native `payment.charge_challenge` tool.
Do not call it as an operator entrypoint; use `charge`.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [runxhq/runx](https://github.com/runxhq/runx) (commit `unknown`), licensed under **MIT**. The original licence text is in `LICENSES/runxhq__runx.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
