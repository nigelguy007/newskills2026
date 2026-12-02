---
name: alternatives
description: Deprecated stub that points to the Pagina page-builder skill for Alternatives pages; it holds no page rules and is no longer maintained. Use when an older workflow asks for an 'Alternatives page' or 'alternatives page construction'.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- An older workflow still calls the retired alternatives skill
- Building an Alternatives or comparison page: install page-builder instead

# Alternatives Page construction has moved

Alternatives Page construction is now maintained in the [Alternatives Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/comparison.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Alternatives Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `70987bad4ebe`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
