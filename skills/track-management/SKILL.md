---
name: track-management
description: 'Guides Conductor track work: creating feature, bug and refactor tracks, writing spec.md and plan.md files, maintaining the tracks.md registry, status markers and archiving. Use when a user says ''create a new track'', ''write a spec.md'' or ''update plan.md task status''.'
version: 1.0.0
license: MIT
---

## When to use

- Starting a new feature, bug or refactor as a tracked Conductor work unit
- Reviewing a spec.md for testable acceptance criteria before planning
- Recording commit SHAs and marking phase tasks done in plan.md

# Track Management

Guide for creating, managing, and completing Conductor tracks - the logical work units that organize features, bugs, and refactors through specification, planning, and implementation phases.

## When to Use This Skill

- Creating new feature, bug, or refactor tracks
- Writing or reviewing spec.md files
- Creating or updating plan.md files
- Managing track lifecycle from creation to completion
- Understanding track status markers and conventions
- Working with the tracks.md registry
- Interpreting or updating track metadata

## Detailed patterns and worked examples

Detailed pattern documentation lives in `references/details.md`. Read that file when the navigation tier above is insufficient.

## Best Practices

1. **One track, one concern**: Keep tracks focused on a single logical change
2. **Small phases**: Break work into phases of 3-5 tasks maximum
3. **Verification after phases**: Always include verification tasks
4. **Update markers immediately**: Mark task status as you work
5. **Record SHAs**: Always note commit SHAs for completed tasks
6. **Review specs before planning**: Ensure spec is complete before creating plan
7. **Link dependencies**: Explicitly note track dependencies
8. **Archive, don't delete**: Preserve completed tracks for reference
9. **Size appropriately**: Keep tracks between 1-5 days of work
10. **Clear acceptance criteria**: Every requirement must be testable

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [wshobson/agents](https://github.com/wshobson/agents) (commit `c4b82b0ad771`), licensed under **MIT**. The original licence text is in `LICENSES/wshobson__agents.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
