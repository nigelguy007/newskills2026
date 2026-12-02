---
name: integrations
description: 'Deprecated pointer: Integration Page construction is now maintained in the Pagina page-builder skill, and this entry holds no page rules. Install it with npx skills add kostja94/pagina --skill page-builder. Use when the user asks to build an Integration Page.'
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- A user asks for an Integration Page and this stub is the only match
- Installing the page-builder skill from Pagina
- Finding where Integration Page rules are maintained now

# Integration Page construction has moved

Integration Page construction is now maintained in the [Integration Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/integration.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Integration Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
