---
name: wiki-log
description: Shows recent entries from an LLM wiki's wiki/log.md, filtered by operation type such as ingest, query, or lint and by date, using grep and tail with no model step. Use when user asks to show the wiki log, recent wiki changes, or ingests since a given date.
license: MIT
---

## When to use

- Reviewing what the wiki changed in the last few sessions
- Listing only lint passes or ingest entries from the log
- Checking which log entries fall after a given date

<!-- canonical copy: engineering/llm-wiki/commands/wiki-log.md — keep in sync -->

# /wiki-log

Show recent entries from `wiki/log.md`. Every LLM operation on the wiki leaves a standardized entry:

```
## [YYYY-MM-DD] <op> | <title>
<optional detail>
```

## Usage

```
/wiki-log                            # last 10 entries
/wiki-log --last 20
/wiki-log --op ingest --last 10      # only ingest entries
/wiki-log --op lint                  # recent lint passes
/wiki-log --since 2026-04-01
```

## What it does

Parses `wiki/log.md` and prints matching entries. No LLM involvement needed — this is essentially:

```bash
grep "^## \[" wiki/log.md | tail -N
```

…plus optional filters for op type and date range.

## Valid ops

- `ingest` — a source was read and integrated
- `query` — a question was answered (when filed back)
- `lint` — a health check ran
- `create` — a new page was created outside an ingest
- `update` — a page was updated outside an ingest
- `delete` — a page was removed
- `note` — freeform note (contradictions flagged, thesis revisions, etc.)

## Example output

```
## [2026-04-11] lint | weekly health check
3 contradictions, 12 orphans, 2 broken links. Fixed broken links; left contradictions for next session.

## [2026-04-10] ingest | Anthropic Monosemanticity
Added sources/monosemanticity.md. Updated concepts/sparse-autoencoder, concepts/polysemanticity, entities/anthropic.

## [2026-04-09] query | SAE vs probing
Filed back to comparisons/sae-vs-probing.md.
```

## Scripts

- Uses `grep` + `tail` directly on `wiki/log.md`. No dedicated script needed; that's the point of the standardized header format.

## Skill Reference

→ `engineering/llm-wiki/skills/llm-wiki/SKILL.md`

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills) (commit `aa8d778811a5`), licensed under **MIT**. The original licence text is in `LICENSES/alirezarezvani__claude-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
