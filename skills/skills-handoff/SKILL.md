---
name: skills-handoff
description: 'Writes a handoff document that compacts the current conversation for a fresh agent: the goal of the next session, state of play, open decisions, suggested skills, and links to existing PRDs, plans, ADRs, issues, and PRs instead of copies. Use when you say ''hand this off to a new session'' or ''write a handoff for the next agent''.'
argument-hint: What will the next session be used for?
license: MIT
metadata:
  derived_from: https://github.com/mattpocock/skills/tree/main/skills/productivity/handoff
  original_author: Matt Pocock (@mattpocock)
  original_license: MIT
  voice: Matt Pocock — no-duplication, reference-existing-artifacts, tailored to next-session focus
  version: 1.0.0
---

## When to use

- Ending a long session that a fresh agent must continue
- Recording open decisions for the next session to resolve
- Pointing a new session at existing PRDs, ADRs, and branches without copying them
- Suggesting which skills the next session should load

# Handoff

> Derived from [Matt Pocock's handoff](https://github.com/mattpocock/skills/tree/main/skills/productivity/handoff) (MIT). Matt's no-duplication discipline preserved verbatim. Additions: tools + references + cs-* wrapper (see [references/companion_tooling.md](references/companion_tooling.md)).

Write a handoff document summarising the current conversation so a fresh agent can continue the work. Save it to a path produced by `mktemp -t handoff-XXXXXX.md` (read the file before you write to it).

Suggest the skills to be used, if any, by the next session.

Do not duplicate content already captured in other artifacts (PRDs, plans, ADRs, issues, commits, diffs). Reference them by path or URL instead.

If the user passed arguments, treat them as a description of what the next session will focus on and tailor the doc accordingly.

## Sections

- **Goal of next session** (from user argument or inferred)
- **State of play** (what's done, what's blocking)
- **Open decisions** (what the next agent must decide)
- **Skills to use** (concrete list)
- **Artifacts** (paths/URLs to PRDs, plans, ADRs, issues, branches, PRs — do not duplicate)

## Tooling

See [references/companion_tooling.md](references/companion_tooling.md). Tools: template + dedup + recommender. Agent: `cs-handoff-author`. Command: `/cs:handoff`.

---

**Version:** 1.0.0
**Derived:** Matt Pocock (MIT) + this repo's wrapper

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills) (commit `aa8d778811a5`), licensed under **MIT**. The original licence text is in `LICENSES/alirezarezvani__claude-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
