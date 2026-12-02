---
name: footer
description: Deprecated compatibility entry that points to the Footer construction guidance now maintained in the Bricks component-builder skill. It holds no component rules of its own. Use when a request asks for a website footer and this entry is the one that matched.
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- Asked to build a website footer and this entry matched
- Needing to install the component-builder skill from the Bricks repository
- Checking where Footer construction guidance now lives

# Footer construction has moved

Footer construction is now maintained in the [Footer reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/footer.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Footer. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
