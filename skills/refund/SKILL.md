---
name: refund
description: Deprecated compatibility stub for Refund Policy Page construction. It names the page-builder skill in the Pagina repository, which now holds the refund page rules, and contains no rules itself. Use when the user says 'build a refund policy page' or 'write our refund page'.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- A refund policy page is requested and this stub is the match
- Redirecting the user to the maintained page-builder skill for refund pages

# Refund Policy Page construction has moved

Refund Policy Page construction is now maintained in the [Refund Policy Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/legal-policy.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Refund Policy Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `70987bad4ebe`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
