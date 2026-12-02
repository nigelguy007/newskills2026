---
name: '404'
description: Deprecated stub for 404 page construction. The guidance moved to the page-builder skill in the Pagina repository, and this entry holds no page rules. Use when the user asks for a 404 page and this entry is found.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- Finding this stub when looking for 404 page guidance
- Pointing the user to the Pagina page-builder skill
- Confirming this entry has no maintained page rules

# 404 Page construction has moved

404 Page construction is now maintained in the [404 Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/404.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new 404 Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
