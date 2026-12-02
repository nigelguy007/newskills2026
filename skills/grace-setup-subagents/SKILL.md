---
name: grace-setup-subagents
description: 'Creates GRACE 4 worker and reviewer subagent presets that read the .grace artifacts explicitly, respect change scopes and assertions, never edit approved plans, and return verification evidence. Use when: ''set up grace worker subagents'', ''create a reviewer agent for grace changes''.'
license: MIT
---

## When to use

- Preparing worker agents for parallel-safe plan execution
- Creating a reviewer preset that knows GRACE scope rules
- Keeping subagents from changing approved plans or statuses

<skill>
<subagent_requirements>
Generated subagents must be told to:

- read `.grace/context`, `.grace/graph`, `.grace/verification`, and relevant `.grace/changes` packets explicitly;
- treat `spec.xml` as normative and design context as non-normative;
- respect `DurableScope`, `ObservedWriteScope`, `BaselineAssertions`, and `TargetAssertions`;
- never mutate approved plans or XML statuses without controller approval;
- return verification evidence and scoped graph/verification deltas.
</subagent_requirements>
</skill>

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [osovv/grace-marketplace](https://github.com/osovv/grace-marketplace) (commit `4f81342993dc`), licensed under **MIT**. The original licence text is in `LICENSES/osovv__grace-marketplace.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
