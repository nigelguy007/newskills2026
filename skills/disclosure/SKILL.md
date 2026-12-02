---
name: disclosure
description: Deprecated redirect for Disclosure Page construction. It points to the page-builder skill in the Pagina project and contains no page rules of its own. Use when the user asks for a disclosure page and page-builder should be installed instead.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- An older workflow references the disclosure skill for a disclosure page
- The user asks to build a disclosure page and page-builder is not installed
- Checking where disclosure page rules now live

# Disclosure Page construction has moved

Disclosure Page construction is now maintained in the [Disclosure Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/feedback-disclosure.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Disclosure Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
