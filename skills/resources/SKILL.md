---
name: resources
description: Deprecated compatibility stub for Resource Page construction. It names the page-builder skill in the Pagina repository, which now holds the resource page rules, and contains no rules itself. Use when the user asks to build a resource page.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- Someone asks for a resource page and this stub is what matches
- Redirecting the user to the maintained page-builder skill

# Resource Page construction has moved

Resource Page construction is now maintained in the [Resource Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/resource.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Resource Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
