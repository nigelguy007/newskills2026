---
name: popup
description: 'Deprecated pointer entry: modal construction has moved to the Bricks component-builder skill, and this entry holds no component rules. Use when the user asks to “build a modal” or “make a popup component,” so the request is routed to component-builder.'
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- A user asks to build a modal or popup component and this entry is found
- Routing a modal request to the Bricks component-builder skill instead
- Not a source of modal rules; nothing from this entry should be applied

# Modal construction has moved

Modal construction is now maintained in the [Modal reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/modal.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Modal. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
