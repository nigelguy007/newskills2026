---
name: pricing
description: Deprecated redirect for Pricing Page construction. The rules moved to the page-builder skill in the Pagina repository; this entry holds no rules and is no longer maintained. Use when a request asks to build a pricing page, to point the user to page-builder.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- Asked to build a SaaS pricing page or plan comparison page
- Installing the Pagina page-builder skill as the replacement

# Pricing Page construction has moved

Pricing Page construction is now maintained in the [Pricing Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/pricing.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Pricing Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
