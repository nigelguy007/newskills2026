---
name: provider-operation
description: Internal graph stage for the public nitrosend skill. It validates the arguments of one allowlisted Nitrosend MCP operation, maps them to an MCP request, and projects the provider result, while Runx native HTTP handles transport and credentials. Not an operator entry point. Use only when a Runx graph routes a Nitrosend operation here.
runx:
  category: communications
license: MIT
---

## When to use

- A Runx workflow graph calls the Nitrosend stage for one allowlisted operation
- Debugging argument validation for a Nitrosend MCP request
- Direct requests should go to the public nitrosend skill instead

# Nitrosend provider operation

Internal graph stage for the public `nitrosend` skill. It owns only the
Nitrosend operation allowlist, argument validation, MCP request mapping, and
provider-result projection. Runx native HTTP owns transport, credential
delivery, destination admission, response limits, retries, and secret
redaction.

Do not call this stage as an operator entrypoint. Use `nitrosend`.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [runxhq/runx](https://github.com/runxhq/runx) (commit `unknown`), licensed under **MIT**. The original licence text is in `LICENSES/runxhq__runx.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
