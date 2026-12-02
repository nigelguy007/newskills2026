---
name: slides-creator
description: 'Deprecated stub, no longer maintained since 2026-08-07: its slide methodology has moved into the deck-creator skill, and this copy only points there. Use when a deck or slides request lands here and deck-creator is installed; prefer deck-creator instead.'
license: MIT
---

## When to use

- A deck or slides request routes here while deck-creator is installed
- An older prompt names slides-creator and needs the current replacement
- Checking where the narrative and directory-governance rules now live

# slides-creator: DEPRECATED (2026-08-07)

**This skill is deprecated and no longer maintained.** This stub is kept only as a compatibility notice for environments where it is already installed.

## What happened

The PPT toolchain was merged on 2026-08-07: the four tools ppt-creator, slides-creator, html-to-ppt and the project-embedded pptx_builder were merged into a single entry point, **deck-creator**. This skill's methodology has been merged in full into deck-creator's **Route A · narrative** (First Law: the user's exact words take priority + ABCDEFG narrative discussion + the baoyu image-track delegation protocol + the editable code track + four-layer directory governance).

## What to do, by user

| Who you are | What to do |
|---|---|
| daymade's own machine | Use `deck-creator` (private repo daymade-skills-pro, Route A). Do not call this skill any more |
| External user (installed from the public marketplace) | This version is final. You can keep using it, but it will not be updated; deck-creator lives in the private repo and is not distributed publicly |

## Why the merge

Fragmentation (5 PPT tools) caused real routing failures: when an agent knew only some of the candidates, it proposed a plan the client had already rejected.
This skill's First Law and directory governance remain the core of deck-creator Route A. The capability has not gone away; it has moved.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [daymade/claude-code-skills](https://github.com/daymade/claude-code-skills) (commit `af064841b5b2`), licensed under **MIT**. The original licence text is in `LICENSES/daymade__claude-code-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
