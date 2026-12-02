---
name: top-banner
description: 'Deprecated compatibility pointer: Top Banner construction now lives in the Bricks component-builder skill, and this entry holds no component rules. Use when a user asks for ''a top banner'' and an old reference points to the top-banner skill.'
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- An old reference points to top-banner and a site announcement banner is needed
- Finding which maintained skill now builds top banner components

# Top Banner construction has moved

Top Banner construction is now maintained in the [Top Banner reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/top-banner.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Top Banner. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
