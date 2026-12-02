---
name: docs
description: Deprecated redirect for Documentation Page construction, which now lives in the page-builder skill of the Pagina project. It contains no page rules and is no longer maintained. Use when a workflow asks for a documentation page and page-builder should be installed instead.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- An older workflow references the docs skill for a documentation page
- The user asks for a documentation page and page-builder is not installed
- Checking where documentation page rules now live

# Documentation Page construction has moved

Documentation Page construction is now maintained in the [Documentation Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/documentation.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Documentation Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
