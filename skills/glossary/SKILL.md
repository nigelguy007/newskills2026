---
name: glossary
description: Deprecated redirect for Glossary Page construction. It holds no page rules and points to the page-builder skill in the Pagina project, which now builds Glossary Pages. Use when asked to build a glossary page and this entry is found.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- Asked to build a glossary page for a website
- Looking for the page-builder skill that replaced this entry
- Finding where Glossary Page rules are now maintained

# Glossary Page construction has moved

Glossary Page construction is now maintained in the [Glossary Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/documentation.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Glossary Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
