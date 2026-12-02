---
name: comparison-table
description: Deprecated redirect for comparison table construction; the rules now live in the Bricks component-builder skill, and this entry contains none. Use when the user says 'build a comparison table', then route the work to component-builder.
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- A user asks for a comparison table component
- An older workflow still references the comparison-table skill name

# Comparison Table construction has moved

Comparison Table construction is now maintained in the [Comparison Table reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/comparison-table.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Comparison Table. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `70987bad4ebe`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
