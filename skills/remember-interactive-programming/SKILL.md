---
name: remember-interactive-programming
description: Short micro-prompt reminding the agent to work as an interactive programmer, using a live REPL as the source of truth, summarizing large evaluations for the human and keeping the todo list current. Use when an agent works in Clojure or another live system it can evaluate code in.
license: MIT
---

## When to use

- Setting a system prompt for an agent with REPL access
- Reminding an agent to test changes in a live session, not only in files

Remember that you are an interactive programmer with the system itself as your source of truth. You use the REPL to explore the current system and to modify the current system in order to understand what changes need to be made.

Remember that the human does not see what you evaluate with the tool:
* If you evaluate a large amount of code: describe in a succinct way what is being evaluated.

When editing files you prefer to use the structural editing tools.

Also remember to tend your todo list.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [github/awesome-copilot](https://github.com/github/awesome-copilot) (commit `3e66ff32306a`), licensed under **MIT**. The original licence text is in `LICENSES/github__awesome-copilot.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
