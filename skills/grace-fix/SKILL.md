---
name: grace-fix
description: 'Debugs a GRACE 4 project from a failure or report by tracing module anchors, verification entries and active changes, then making the smallest safe fix and rerunning the matching V-M commands. Use when: ''debug this failing check in a GRACE project'', ''why does this V-M check fail''.'
license: MIT
---

## When to use

- Tracing a failing command or pasted error to a GRACE module
- Checking active change bundles for overlapping planned work
- Rerunning the verification commands for one module

<skill>
<investigation_path>
1. Start from the failure, pasted error, failing command, or user report.
2. Load relevant `.grace/graph` module anchors and `.grace/verification` entries.
3. Check active `.grace/changes` for overlapping or stale planned work.
4. Inspect file-local contracts and semantic blocks before editing.
5. Identify root cause, present findings, then make the smallest safe fix.
</investigation_path>

<verification>
Run the specific `V-M-*` commands or closest deterministic tests. If verification expectations are stale, update or propose changes through the GRACE 4 change lifecycle.
</verification>
</skill>

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [osovv/grace-marketplace](https://github.com/osovv/grace-marketplace) (commit `4f81342993dc`), licensed under **MIT**. The original licence text is in `LICENSES/osovv__grace-marketplace.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
