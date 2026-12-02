---
name: media-kit
description: 'Deprecated compatibility pointer: media kit page construction has moved to the page-builder skill in the Pagina repository, and this entry holds no page rules. Use when the user says "build a media kit page" or "make a press kit page" so the request can be routed to page-builder.'
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- A media kit page is requested and this entry needs to hand off to page-builder.
- Someone is looking for the old media kit rules, which are no longer maintained here.
- New page work should install the page-builder skill from the Pagina repository.

# Media Kit Page construction has moved

Media Kit Page construction is now maintained in the [Media Kit Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/press.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Media Kit Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
