---
name: api
description: Deprecated stub that points to the Pagina page-builder skill for API Pages; it holds no page rules and is no longer maintained. Use when an older workflow asks for an 'API Page' or 'API Page construction'.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- An older workflow still calls the retired api skill for an API page
- Building an API product page: install page-builder from Pagina instead

# API Page construction has moved

API Page construction is now maintained in the [API Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/product-interface.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new API Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
