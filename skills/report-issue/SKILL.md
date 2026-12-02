---
name: report-issue
description: Files a bug report or issue about the canvas-apps plugin to its GitHub repository, following the phases in a bundled workflow file. Use when the user says 'report a bug', 'file an issue' or 'submit a bug report' for the canvas-apps plugin.
user-invocable: true
argument-hint: '[optional: brief description of the bug]'
allowed-tools: Read, Bash, Glob, Grep, AskUserQuestion, TaskCreate, TaskUpdate, TaskList
model: sonnet
license: MIT
---

## When to use

- A canvas-apps plugin behaves incorrectly and the user wants it reported
- Submitting a feature problem to the plugin's GitHub repository

**Workflow: [report-issue-workflow.md](${PLUGIN_ROOT}/skills/report-issue/report-issue-workflow.md)** — Read and follow all phases defined in that bundled file.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [microsoft/power-platform-skills](https://github.com/microsoft/power-platform-skills) (commit `860f3bda2334`), licensed under **MIT**. The original licence text is in `LICENSES/microsoft__power-platform-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
