---
name: grace-ask
description: 'Answers questions about a GRACE 4 project by reading .grace context, graph, verification and active change files, citing the artifact or anchor behind each claim and flagging GRACE 3 docs. Use when: ''which module owns this file'', ''what does this GRACE module do''.'
license: MIT
---

## When to use

- Finding which module owns a file or contract
- Checking requirements or constraints in .grace/context
- Finding active change work that touches a module

<skill>
<context_order>
1. `.grace/context/*.xml` for requirements, technology, principles, deployment, and UX constraints.
2. `.grace/graph/index.xml` then routed graph documents for `M-*` and `DF-*` ownership.
3. `.grace/verification/index.xml` then routed verification documents for `V-M-*` coverage.
4. `.grace/changes/active/C-*` for in-flight approved or draft work.
5. File-local `MODULE_CONTRACT`, `MODULE_MAP`, `LINKS:`, `START_CONTRACT`, and `START_BLOCK_` anchors.
</context_order>

<answer_rules>
- Cite the artifact or anchor that supports each important claim.
- Distinguish durable current state from active change intent.
- If legacy GRACE 3 docs are present, explain that they require `grace-migrate` and are not GRACE 4 truth.
- Do not invent missing graph or verification facts; report uncertainty and the safest next lookup.
</answer_rules>
</skill>

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [osovv/grace-marketplace](https://github.com/osovv/grace-marketplace) (commit `4f81342993dc`), licensed under **MIT**. The original licence text is in `LICENSES/osovv__grace-marketplace.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
