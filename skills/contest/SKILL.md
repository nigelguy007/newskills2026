---
name: contest
description: Deprecated redirect for contest page construction; the rules now live in Pagina's page-builder skill, and this entry contains none. Use when the user says 'build a contest page', then route the work to page-builder.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- A user asks to build a contest or sweepstakes page
- An older workflow still references the contest skill name

# Contest Page construction has moved

Contest Page construction is now maintained in the [Contest Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/campaign.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Contest Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
