---
name: trust-badges
description: 'Deprecated compatibility pointer: Trust Signals construction now lives in the Bricks component-builder skill, and this entry holds no component rules. Use when a user asks for ''trust badges'' and an old reference points to this skill.'
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- An old link points to trust-badges and trust signals on a page are needed
- Finding the maintained skill that builds trust signal components

# Trust Signals construction has moved

Trust Signals construction is now maintained in the [Trust Signals reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/trust-signals.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Trust Signals. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
