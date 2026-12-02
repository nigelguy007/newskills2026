---
name: navigation-menu
description: Deprecated redirect entry stating that Navigation Menu construction now lives in the Bricks component-builder skill. It contains no menu rules and is no longer maintained. Use when a request for a website navigation menu matches this old entry by name.
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- A navigation menu request matched this deprecated entry by name
- Pointing the user to the component-builder skill in the Bricks project

# Navigation Menu construction has moved

Navigation Menu construction is now maintained in the [Navigation Menu reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/navigation-menu.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Navigation Menu. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
