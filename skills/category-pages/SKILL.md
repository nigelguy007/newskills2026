---
name: category-pages
description: Deprecated compatibility entry that points to the Commerce Category Page reference in the Pagina page-builder skill, with the install command. It holds no page rules and is no longer maintained. Use when an older workflow calls the category-pages skill and a new e-commerce category page needs building.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- An older workflow still calls the category-pages skill by name
- Building an e-commerce category page, which should go through page-builder

# Commerce Category Page construction has moved

Commerce Category Page construction is now maintained in the [Commerce Category Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/commerce.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Commerce Category Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
