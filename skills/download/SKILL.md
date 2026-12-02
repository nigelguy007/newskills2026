---
name: download
description: 'Compatibility pointer: Download Page construction has moved to the page-builder skill in the Pagina project, and this entry holds no page rules of its own. Use when the user says ''build a download page'', and point them to installing kostja94/pagina page-builder.'
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- Someone invokes the old download skill name expecting page rules
- Building a software download landing page for a product
- Deciding which installed skill to use for a download page

# Download Page construction has moved

Download Page construction is now maintained in the [Download Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/product-interface.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Download Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
