---
name: telemetry
description: Turns model-apps telemetry on or off and reports its current status, so the user can opt in or out of usage data collection. Runs a bundled workflow through Bash. Use when the user says 'disable telemetry', 'opt out of telemetry' or 'telemetry status'.
user-invocable: true
argument-hint: on | off | status
allowed-tools: Bash
model: haiku
license: MIT
---

## When to use

- Wanting to stop model-apps from collecting usage data
- Checking whether telemetry is currently enabled
- Opting back in to telemetry after turning it off

> **Plugin check**: Run `node "${PLUGIN_ROOT}/scripts/check-version.js"` — if it outputs a message, show it to the user before proceeding.

**Workflow: [telemetry-workflow.md](${PLUGIN_ROOT}/skills/telemetry/telemetry-workflow.md)** — Read and follow all steps defined in that bundled file.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [microsoft/power-platform-skills](https://github.com/microsoft/power-platform-skills) (commit `860f3bda2334`), licensed under **MIT**. The original licence text is in `LICENSES/microsoft__power-platform-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
