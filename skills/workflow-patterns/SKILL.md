---
name: workflow-patterns
description: Guides implementation of tasks from a Conductor track's plan.md using a TDD red-green-refactor cycle, phase checkpoints, per-task git commits and notes, and the verification gates that must pass before a task is marked complete. Use when user works through a track plan or a phase checkpoint.
version: 1.0.0
license: MIT
---

## When to use

- Implementing the next task from a Conductor track plan.md
- Running a phase checkpoint before moving to the next phase
- Deciding how to commit and annotate each completed task

# Workflow Patterns

Guide for implementing tasks using Conductor's TDD workflow, managing phase checkpoints, handling git commits, and executing the verification protocol that ensures quality throughout implementation.

## When to Use This Skill

- Implementing tasks from a track's plan.md
- Following TDD red-green-refactor cycle
- Completing phase checkpoints
- Managing git commits and notes
- Understanding quality assurance gates
- Handling verification protocols
- Recording progress in plan files

## Detailed patterns and worked examples

Detailed pattern documentation lives in `references/details.md`. Read that file when the navigation tier above is insufficient.

## Best Practices

1. **Never skip RED**: Always write failing tests first
2. **Small commits**: One logical change per commit
3. **Immediate updates**: Update plan.md right after task completion
4. **Wait for approval**: Never skip checkpoint verification
5. **Rich git notes**: Include context that helps future understanding
6. **Coverage discipline**: Don't accept coverage below target
7. **Quality gates**: Check all gates before marking complete
8. **Sequential phases**: Complete phases in order
9. **Document deviations**: Note any changes from original plan
10. **Clean state**: Each commit should leave code in working state
11. **Fast feedback**: Run relevant tests frequently during development
12. **Clear blockers**: Address blockers promptly, don't work around them

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [wshobson/agents](https://github.com/wshobson/agents) (commit `c4b82b0ad771`), licensed under **MIT**. The original licence text is in `LICENSES/wshobson__agents.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
