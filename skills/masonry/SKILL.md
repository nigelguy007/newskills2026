---
name: masonry
description: Deprecated redirect for Masonry layout construction. The component is now maintained in the Bricks repository, and this entry contains no component rules. Use when user asks for a Masonry grid layout, so they are pointed to the component-builder skill.
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- A user asks for a masonry grid and this deprecated entry is matched
- Pointing the user to the Bricks component-builder skill
- Confirming that this entry should not be used for component rules

# Masonry construction has moved

Masonry construction is now maintained in the [Masonry reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/masonry.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Masonry. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
