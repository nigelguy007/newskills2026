---
name: migration
description: Compatibility stub that now points to the Migration Page reference maintained in the Pagina repository's page-builder skill. It contains no page rules of its own and is no longer maintained. Use when a user asks for a Migration Page and this skill name is matched, to direct them to install page-builder.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- A user asks to build a Migration Page and this older skill name is matched
- Installing the page-builder skill from kostja94/pagina, which now owns Migration Page rules

# Migration Page construction has moved

Migration Page construction is now maintained in the [Migration Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/migration.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Migration Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
