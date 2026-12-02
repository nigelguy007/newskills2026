---
name: customer-stories
description: Deprecated redirect for customer story page construction. It names the Pagina page-builder skill and its case-study reference as the maintained source and holds no rules. Use when an old tool loads this entry and the user needs current customer story page guidance.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- Old tooling still loads the customer-stories skill
- A user wants a customer story or case study page built
- Deciding whether to install Pagina page-builder

# Customer Story Page construction has moved

Customer Story Page construction is now maintained in the [Customer Story Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/case-study.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Customer Story Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
