---
name: card
description: Deprecated compatibility entry that points to the Card construction reference in the Bricks component-builder skill, with the install command. It contains no component rules and is no longer maintained. Use when an older workflow names the card skill and a new Card component needs building.
metadata:
  status: moved
  successor: kostja94/bricks/component-builder
license: MIT
---

## When to use

- An older workflow still calls the card skill by name
- Building a new card component, which should go through component-builder

# Card construction has moved

Card construction is now maintained in the [Card reference](https://github.com/kostja94/bricks/blob/main/skills/component-builder/references/components/card.md) in [Bricks](https://github.com/kostja94/bricks), the component layer for AI agents.

```bash
npx skills add kostja94/bricks --skill component-builder
```

Ask the agent to use component-builder to build a new Card. This compatibility entry contains no component rules and is no longer maintained.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kostja94/marketing-skills](https://github.com/kostja94/marketing-skills) (commit `b59bbdedd9b2`), licensed under **MIT**. The original licence text is in `LICENSES/kostja94__marketing-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
