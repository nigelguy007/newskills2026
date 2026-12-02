---
name: home
description: Deprecated redirect for Homepage construction. The rules moved to the Pagina page-builder skill, so this entry contains no page rules and is no longer maintained. Use when asked to build a homepage, which should go to page-builder.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- Asked to build a homepage, which should use page-builder instead
- Looking for homepage rules, which no longer live in this entry

# Homepage construction has moved

Homepage construction is now maintained in the [Homepage reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/homepage.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Homepage. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
