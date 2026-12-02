---
name: grace-refresh
description: 'Detects drift between the repo and GRACE 4 durable state, reporting stale or missing graph, verification and LINKS anchors, then routing any reconciliation through a new spec and plan. Use when: ''check if the grace docs match the code'', ''find stale grace anchors''.'
license: MIT
---

## When to use

- Finding stale or orphaned M-* or DF-* anchors
- Checking verification coverage against current modules
- Planning reconciliation after code has drifted

<skill>
<purpose>
Compare code, tests, and file-local markup against `.grace/context`, `.grace/graph`, `.grace/verification`, and active change scopes. This skill reports drift and proposes a normal `GraceChangeSpec`/`GraceChangePlan`; it does not silently mutate current state.
</purpose>

<workflow>
1. Run or request `grace lint --path <project-root>` and `grace status --path <project-root>`.
2. Inspect `.grace/graph/index.xml` and routed graph documents for stale, missing, or orphaned `M-*` and `DF-*` anchors.
3. Inspect `.grace/verification/index.xml` and routed verification documents for missing deterministic `V-M-*` coverage, stale commands, or missing evidence markers.
4. Compare file-local `LINKS:`, module contracts, tests, and log markers against durable anchors.
5. Report drift as findings with proposed reconciliation scope.
6. If changes are needed, route through `grace-spec` and `grace-plan` instead of direct mutation.
</workflow>
</skill>

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [osovv/grace-marketplace](https://github.com/osovv/grace-marketplace) (commit `4f81342993dc`), licensed under **MIT**. The original licence text is in `LICENSES/osovv__grace-marketplace.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
