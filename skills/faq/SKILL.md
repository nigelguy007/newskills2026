---
name: faq
description: Deprecated compatibility stub that says FAQ Page construction has moved to the page-builder skill in the Pagina project and gives the install command. It contains no FAQ page rules. Use when someone asks for an FAQ page through this skill name, to redirect them.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- Asked to build an FAQ page through this skill name
- Looking for FAQ page rules that were moved
- Needs the install command for page-builder
- Found an old link to the FAQ compatibility entry

# FAQ Page construction has moved

FAQ Page construction is now maintained in the [FAQ Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/faq.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new FAQ Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
