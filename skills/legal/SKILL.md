---
name: legal
description: 'Deprecated redirect for Legal Page construction: the guidance now lives in the page-builder skill in the Pagina repository, and this entry contains no page rules. Use when: a request for a legal page arrives through this older entry and page-builder should be installed instead.'
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- A workflow points to this older legal page entry and needs the current reference
- Deciding to install the Pagina page-builder skill for a legal page

# Legal Page construction has moved

Legal Page construction is now maintained in the [Legal Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/legal-policy.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Legal Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `70987bad4ebe`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
