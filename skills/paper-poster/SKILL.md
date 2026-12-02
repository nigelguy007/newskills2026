---
name: paper-poster
description: Deprecated redirect to paper-poster-html. Passes the user's paper directory or PDF arguments through to the HTML poster pipeline and does not run the retired LaTeX tcbposter flow. Use when the user types the old paper-poster command or asks for a poster out of habit.
argument-hint: '[paper-dir-or-pdf]'
allowed-tools: Read
license: MIT
---

## When to use

- User types the old paper-poster command
- User asks for a LaTeX or tcbposter conference poster
- New poster request from a paper directory or PDF

# Paper Poster (DEPRECATED → /paper-poster-html)

This skill is retired. The LaTeX/tcbposter pipeline it described produced posters with
unbounded color palettes, no real paper figures, and no print-canvas verification, and
has been replaced by the measurement-gated HTML/CSS pipeline.

**Immediately proceed with `/paper-poster-html`**, passing through all of the user's
arguments unchanged. Do not attempt the legacy LaTeX flow.

The full legacy implementation remains available in git history
(`git log -- skills/paper-poster/SKILL.md`) if a venue ever mandates LaTeX poster
source — none is known to.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [wanshuiyin/Auto-claude-code-research-in-sleep](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep) (commit `e12e07c7b85e`), licensed under **MIT**. The original licence text is in `LICENSES/wanshuiyin__Auto-claude-code-research-in-sleep.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
