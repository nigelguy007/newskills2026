---
name: ops-lane
description: Deterministic fixture lane for the business-ops graph example. It projects one lane into a fixed sample packet and performs no handoff. Use only when testing or demonstrating the business-ops graph example.
license: MIT
---

## When to use

- Running the business-ops graph example end to end.
- Testing a pipeline that expects a deterministic lane output.
- Not for real business work, since it returns a fixed fixture packet.

Project one business-ops lane as a deterministic fixture packet.

The output names the real downstream skill or provider lane that would replace
this fixture in production. It never performs the handoff itself.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [runxhq/runx](https://github.com/runxhq/runx) (commit `unknown`), licensed under **MIT**. The original licence text is in `LICENSES/runxhq__runx.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
