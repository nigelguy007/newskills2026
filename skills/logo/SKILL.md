---
name: logo
description: Deprecated pointer for logo construction. Its content moved to the component-builder skill in the Bricks repository, and this entry contains no rules. Use when a user asks to build a Logo component and only this entry loads; install and use component-builder instead.
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- A search returns this old Logo entry instead of the current component guide
- Someone asks to build a Logo component in a Bricks-based project

# Logo construction has moved

Logo construction is now maintained in the [Logo reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/logo.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Logo. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
