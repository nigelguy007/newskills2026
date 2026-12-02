---
name: template-page
description: Deprecated compatibility entry that points to the Pagina repository for Template Page construction. It contains no page rules and says to install page-builder and use it to build a new Template Page. Use when a request to build a template page reaches this older entry.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- An older reference to Template Page construction needs redirecting
- Asked to build a template page and this entry is the match

# Template Page construction has moved

Template Page construction is now maintained in the [Template Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/template.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Template Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
