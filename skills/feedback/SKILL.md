---
name: feedback
description: Deprecated compatibility stub saying Feedback Page construction has moved to the page-builder skill in the Pagina project, with the install command. It contains no feedback page rules. Use when someone asks to build a Feedback Page through this skill name, to redirect them.
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- Asked to build a Feedback Page through this skill name
- Looking for the moved feedback disclosure rules
- Needs the install command for page-builder
- Found an old link to the feedback compatibility entry

# Feedback Page construction has moved

Feedback Page construction is now maintained in the [Feedback Page reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/feedback-disclosure.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Feedback Page. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
