---
name: tab-accordion
description: 'Deprecated compatibility entry: Tabs and Accordion construction has moved to the Bricks component-builder skill, and this entry holds no component rules. Use when the user says ''build a tabs component'' or ''make an accordion'', then point them to component-builder.'
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- A tabs or accordion component is requested and this entry is matched
- Pointing the user to the maintained component-builder skill in Bricks
- Not for rule lookup, because this entry contains no component rules

# Tabs and Accordion construction has moved

Tabs and Accordion construction is now maintained in the [Tabs and Accordion reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/tabs-accordion.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Tabs and Accordion. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
