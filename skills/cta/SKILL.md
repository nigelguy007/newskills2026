---
name: cta
description: Deprecated redirect for call-to-action construction. It names the Bricks component-builder skill and its cta reference as the maintained source and holds no rules. Use when an old tool loads this entry and the user needs current CTA guidance.
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- Old tooling still loads the cta skill for a call-to-action build
- A user asks for CTA component rules and needs the maintained source
- Deciding whether to install Bricks component-builder instead

# Call to Action construction has moved

Call to Action construction is now maintained in the [Call to Action reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/cta.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Call to Action. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
