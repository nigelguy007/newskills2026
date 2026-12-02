---
name: startups
description: 'Deprecated compatibility pointer: Startup Program Page construction has moved to the page-builder skill in the kostja94/pagina repository, and this entry contains no page rules. Use when a request names this old startups skill and needs the current location of the guidance.'
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- A request names the old startups skill
- Building a Startup Program Page with the page-builder skill

# Startup Program Page construction has moved

Startup Program Page construction is now maintained in the [Startup Program Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/program.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Startup Program Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
