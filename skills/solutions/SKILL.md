---
name: solutions
description: Deprecated compatibility stub that points to the Pagina page-builder skill for building Solution Page layouts. Contains no page rules. Use when the user asks for a solutions page and the agent needs the current location of its rules.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- Creating a solution landing page for a B2B product
- Finding where Solution Page construction rules are now maintained
- Redirecting an old solutions-page reference to page-builder

# Solution Page construction has moved

Solution Page construction is now maintained in the [Solution Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/service-solution.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Solution Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
