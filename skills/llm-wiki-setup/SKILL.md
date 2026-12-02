---
name: llm-wiki-setup
description: Co-creates an investment-research LLM wiki in plain markdown with wikilinks. It interviews the user so their own analysis framework lands in CLAUDE.md, not a template, then scaffolds the vault and walks through a first ingest. Use when the user wants a personal stock or sector research wiki or to ingest earnings notes into one.
license: MIT
---

## When to use

- Setting up a personal stock or sector research wiki in Obsidian
- Ingesting an earnings call or analyst report into an existing research vault
- Running a post-earnings review that checks a prediction against what happened

# LLM Wiki Setup (Co-Creating an Investment-Research Second Brain)

Help the user build a **finance-focused investment-research LLM Wiki** (Karpathy pattern): plain markdown files + `[[wikilink]]` cross-links + LLM maintenance, so knowledge compounds with use.

**But the core is not handing the user an investment-research template. It is guiding them to distill their own way of making investment judgments into their own CLAUDE.md.**

## ★ Read This First (the Soul of This Skill)

**Everyone builds their own CLAUDE.md, in their own words, from their own investment preferences.**

Two investors looking at the same company may care about completely different things. One watches "whether next quarter's orders will beat market expectations"; the other watches "management's tone and confidence on the earnings call." **Give them the same template and you erase the very thing that makes a wiki useful.**

- ✅ Your job = interview the user → distill the dimensions they care about → write them into CLAUDE.md in **their words**
- ❌ Your failure = imposing a "standard investment-research schema" for them to fill in, or letting them copy `examples/` verbatim

`examples/investment-research-CLAUDE.md` is **what one person's wiki grew into**. It shows the user what is possible; **copying it is forbidden**. If it gets carried off like a template, this skill has failed.

## Red Lines (Karpathy's Original Intent — Don't Over-Engineer)

Plain markdown + wikilink + grep. **No RAG / vector DB / embeddings.** Knowledge "compounds" by being precompiled into structured pages, not by re-retrieving raw documents on every query. This is the fundamental difference between this pattern and RAG, and it is Karpathy's core idea. Do not add any retrieval layer back, and do not add a knowledge graph, automatic health-check mechanisms, or the like (some community versions added these; that is over-engineering).

## Mechanism Layer vs. Rule Layer (The Distinction That Runs Through Everything)

| | Content | Handling |
|---|---|---|
| **Mechanism layer** | Three-layer directories + wikilink + lint + git hook | ✅ Generic engineering structure, installed directly by `scripts/init_vault.py` |
| **Rule layer** | Which dimensions to watch / how to record views / whether to attribute to analysts / how to review / long reports or three-line summaries | ❌ The user's investing brain; **grown through the interview**, never given as a template |

Copying the mechanism layer is fine (it is engineering hygiene for the Karpathy pattern and has nothing to do with "how you invest"). Copying the rule layer betrays the methodology.

## Workflow

### Phase 0 — Determine Intent
- **Create a new vault** → Phase 1
- Existing vault, **ingest a source** → go straight to `references/ingest_sop.md`
- Existing vault, **post-earnings review of a ticker** → `references/fulfillment_sop.md`
- **Query** → read the vault's `index.md` + relevant pages, synthesize an answer with citations; write good answers back into synthesis

### Phase 1 — Scaffold the Mechanism Layer
```bash
python scripts/init_vault.py <target directory>
```
Builds the empty skeleton (three-layer directories + lint + hook placeholder + empty index/log + CLAUDE skeleton). **This step installs only the mechanism layer and writes no schema.**

### Phase 2 — Interview to Co-Create CLAUDE.md ★ Core Step
**Read `references/interview.md` and interview the user through its 8 dimensions, one by one**, writing their answers in **their own words** into the rule-layer placeholders of `<vault>/CLAUDE.md`.

- Ask one dimension at a time; don't dump them all at once
- **Cut outright** any dimension the user doesn't care about (minimal > comprehensive)
- Only when stuck, look at `examples/` for inspiration, and say plainly: "Don't copy it, pick what resonates with you"
- Self-check: does the finished CLAUDE.md sound like "this person"? **If it reads like a generic template, start over**

### Phase 3 — Enable Anti-Rot Protections
```bash
cd <vault> && git init
git config core.hooksPath .githooks   # local config; must be reset when switching machines or re-cloning
PYTHONUTF8=1 uv run --no-project --with pyyaml python3 scripts/lint-vault.py wiki  # confirm it passes (green)
```

### Existing Vault — Refresh the Mechanism-Layer Tooling

After updating this skill, explicitly refresh the linter and hook that were copied into the vault:

```bash
python scripts/init_vault.py --refresh-tools <vault>
```

This updates only `scripts/lint-vault.py` and `.githooks/pre-commit`, and does not touch `wiki/`, `raw/`, or the user's `CLAUDE.md`. If a file has changed, a `.before-refresh` backup is kept first; if a backup already exists, it fails fast — review and move the old backup away, then rerun.

### Phase 4 — First Ingest Demo
Take **one real source from the user** (research report / earnings call / meeting notes) and walk through the 5 HITL checkpoints in `references/ingest_sop.md`, so they can see with their own eyes how the wiki grows from a source. **Use the user's own material, not examples.**

## Ongoing Operations (Read the References as Needed)

| Scenario | Read |
|---|---|
| Ingest a new source | `references/ingest_sop.md` (doc_type uses the taxonomy the user defined) |
| Post-earnings review | `references/fulfillment_sop.md` (for analyst backtesting call the `analyst-track-record` skill; don't reinvent it) |
| Vault hygiene (derived-value drift) | `references/prune_discipline.md` |
| Adversarial review of review pages | `references/counter_review.md` |
| How to interview and distill the user's investing brain | `references/interview.md` (the full method for Phase 2) |

## Why This Skill Is Inline (No `context: fork`)

It needs to call the `analyst-track-record` skill (review backtesting), run Bash (scaffold / lint), and possibly run parallel Tasks to fetch earnings data. A subagent cannot call skills or spawn subagents, so it must run inline.

## Next Step

Once the vault is set up and the user starts ingesting sell-side research reports, if they want to backtest how accurate a particular analyst has been → suggest chaining into the `analyst-track-record` skill (dual-dimension hit rate, with a validated script).

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [daymade/claude-code-skills](https://github.com/daymade/claude-code-skills) (commit `af064841b5b2`), licensed under **MIT**. The original licence text is in `LICENSES/daymade__claude-code-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
