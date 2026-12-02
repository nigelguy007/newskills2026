---
name: tools
description: 'Deprecated compatibility pointer: Tool Page construction now lives in the Pagina page-builder skill, and this entry holds no page rules. Use when a user asks for ''a tool page'' and an old reference points to the tools skill.'
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- An old reference points to the tools skill and a Tool Page is needed
- Finding which maintained skill now builds tool pages

# Tool Page construction has moved

Tool Page construction is now maintained in the [Tool Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/tool.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Tool Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
