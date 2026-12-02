---
name: ppt-creator
description: Deprecated stub for the former ppt-creator deck workflow (intake questions, pyramid storyline, assertion-evidence slides, chart selection). Its method moved into deck-creator, and this copy gets no updates. Use when an older install invokes ppt-creator and the user should be pointed to deck-creator.
license: MIT
---

## When to use

- An environment with ppt-creator still installed is asked for a slide deck
- Checking whether deck-creator should replace this skill
- Removing a legacy ppt-creator install during a skill cleanup

# ppt-creator: DEPRECATED (2026-08-07)

**This skill is deprecated and no longer maintained.** This stub is kept only as a compatibility notice for environments where it is already installed.

## What happened

The PPT toolchain was merged on 2026-08-07: ppt-creator / slides-creator / html-to-ppt / the project-embedded pptx_builder
were four separate tools, now merged into a single entry point, **deck-creator**. This skill's methodology (the INTAKE 10 questions / Pyramid Principle workflow /
assertion-evidence template / VIS-GUIDE chart selection / STYLE-GUIDE / RUBRIC scoring) has been merged in full into
deck-creator's **Route B · draft**.

## What to do, by user

| Who you are | What to do |
|---|---|
| daymade's local environment | Use `deck-creator` (private repo daymade-skills-pro, Route B). Do not call this skill any more |
| External user (installed from the public marketplace) | This version is final. You may keep using it, but it will not be updated; deck-creator lives in the private repo and is not distributed publicly. v2.0.0 will physically remove this directory |

## Why the merge

Fragmentation (five PPT tools) had already caused real routing failures: when the agent knew only some of the candidates, it proposed a solution the client had previously rejected.
The full reasoning for the merge is in the author's private knowledge base (ppt-tools-guide.md, 2026-08-07).

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [daymade/claude-code-skills](https://github.com/daymade/claude-code-skills) (commit `af064841b5b2`), licensed under **MIT**. The original licence text is in `LICENSES/daymade__claude-code-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
