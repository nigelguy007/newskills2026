---
name: blog
description: 'Deprecated compatibility entry: Blog Index construction guidance has moved to the Pagina page-builder skill, and this entry contains no rules. Use when the user asks to build a blog index page or refers to the old blog skill name.'
metadata:
  status: moved
  successor: kostja94/pagina/page-builder
license: MIT
---

## When to use

- Finding where Blog Index construction guidance now lives
- Installing the Pagina page-builder skill to build a blog index
- Recognizing that this entry is a pointer and not a working skill

# Blog Index construction has moved

Blog Index construction is now maintained in the [Blog Index reference](https://github.com/kostja94/pagina/blob/main/skills/page-builder/references/pages/blog-index.md) in [Pagina](https://github.com/kostja94/pagina), the page intelligence layer for AI agents.

```bash
npx skills add kostja94/pagina --skill page-builder
```

Ask the agent to use page-builder to build a new Blog Index. This compatibility entry contains no page rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
