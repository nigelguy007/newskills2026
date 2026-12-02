---
name: hero
description: Deprecated redirect for Hero section construction. The rules moved to the Bricks component-builder skill, so this entry contains no component rules and is no longer maintained. Use when asked to build a hero section, which should go to component-builder.
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- Asked to build a hero section, which should use component-builder instead
- Looking for hero rules, which no longer live in this entry

# Hero construction has moved

Hero construction is now maintained in the [Hero reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/hero.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Hero. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
