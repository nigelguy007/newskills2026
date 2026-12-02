---
name: grace-reviewer
description: 'Reviews GRACE 4 integrity across .grace artifacts, active changes, assertions, scopes, file anchors and verification evidence, returning findings with severity and fix direction without making fixes. Use when: ''review grace project integrity'', ''audit change scopes and assertions''.'
license: MIT
---

## When to use

- Auditing active change bundles before approval or execution
- Checking that scopes and assertions are meaningful and current
- Verifying file-local contracts match durable anchors

<skill>
<review_checklist>
- `.grace/context` artifacts are present and relevant.
- `.grace/graph/index.xml` routes every graph anchor to the correct graph document.
- `.grace/verification/index.xml` routes deterministic `V-M-*` entries and covers current modules.
- Active change specs/plans use valid statuses for their location and exactly one `C-*` wrapper.
- Baseline and target assertions are meaningful and not stale.
- Durable scopes and observed write scopes are explicit; unsafe parallel overlaps are blocked.
- File-local contracts, `LINKS:`, and semantic blocks match durable anchors.
- Verification evidence is fresh and tied to commands or markers.
</review_checklist>

<output>
Return findings with severity, location, why it matters, expected fix direction, and verification target. Do not fix unless explicitly asked.
</output>
</skill>

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [osovv/grace-marketplace](https://github.com/osovv/grace-marketplace) (commit `4f81342993dc`), licensed under **MIT**. The original licence text is in `LICENSES/osovv__grace-marketplace.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
