---
name: breadcrumb
description: 'Deprecated pointer: says breadcrumb construction has moved to the Bricks repository and should be built with its component-builder skill. It contains no breadcrumb rules. Use when a user asks for a breadcrumb component and this entry is matched instead of the successor.'
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- A user asks for a breadcrumb component and this entry was matched
- Finding the successor skill, component-builder in the Bricks repository
- Not a source of breadcrumb markup or design rules

# Breadcrumb construction has moved

Breadcrumb construction is now maintained in the [Breadcrumb reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/breadcrumb.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Breadcrumb. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
