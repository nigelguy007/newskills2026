---
name: grid
description: Deprecated compatibility entry that points to the Bricks component-builder skill for Grid construction. It contains no grid rules and is no longer maintained. Use when a request to build a grid layout matches this entry instead of the current skill.
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- Asked to build a grid layout and this deprecated entry is matched
- Needing to install the Bricks component-builder skill instead
- Checking where Grid component rules now live

# Grid construction has moved

Grid construction is now maintained in the [Grid reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/grid.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Grid. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
