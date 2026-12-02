---
name: cookie-policy
description: 'Redirect entry only: states that Cookie Policy page construction moved to the page-builder skill in the Pagina repository and gives the npx install command. This file contains no cookie policy rules and is no longer maintained. Use when a user asks for a cookie policy page and this deprecated entry is what loads.'
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- Asking for a cookie policy page and reaching this deprecated entry
- Needing the install command for the page-builder skill

# Cookie Policy Page construction has moved

Cookie Policy Page construction is now maintained in the [Cookie Policy Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/legal-policy.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Cookie Policy Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
