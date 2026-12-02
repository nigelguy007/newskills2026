---
name: signup-login
description: Deprecated stub that only points to the Pagina page-builder skill for authentication pages; it holds no page rules and is no longer maintained. Use when asked to build a 'login page', 'signup page', or 'authentication page' and this entry is what loads.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- Older prompts or workflows still reference the signup-login skill name
- User asks to build a login or signup page in a project that has page-builder
- Confirming that authentication page guidance has moved to Pagina

# Authentication Page construction has moved

Authentication Page construction is now maintained in the [Authentication Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/auth.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Authentication Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
