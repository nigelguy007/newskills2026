---
name: products
description: Deprecated compatibility entry for Commerce Product Page construction. The rules now live in the Pagina project's page-builder skill, and this entry contains no page rules itself. Use when an older instruction names the products skill and you need to build a commerce product page.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- An older workflow or prompt still invokes the products skill by name
- Building a commerce product page, which should go through page-builder instead

# Commerce Product Page construction has moved

Commerce Product Page construction is now maintained in the [Commerce Product Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/commerce.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Commerce Product Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
