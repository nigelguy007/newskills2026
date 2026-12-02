<!--
⚠️ This is a [reference example], not a template. Do not copy it verbatim.
It shows what an "institutional investor who reads sell-side research" ended up with after writing his investment brain into a CLAUDE.md,
so you can see "what an investment research wiki can grow into". Its layers, dimensions and rules are all [that person's] preferences.
Your CLAUDE.md should be written in [your own language, around your own concerns] (see templates/CLAUDE-skeleton.md):
  · You don't read sell-side research? Delete the whole "analyst attribution" layer.
  · You only care about management tone? Add a "management sentiment" dimension that isn't here.
  · You want a three-line conclusion, not a long report? Then the rules should say so.
Pick what you actually care about, and cut whatever you can. Copying verbatim = turning it into "someone else's template" again, which betrays the principle that "everyone builds their own".
-->

# CLAUDE.md — Investment Research LLM Wiki (Reference Example · An Institutional Investor's Version)

This is a **financial investment research LLM Wiki**, instantiated from Karpathy's gist
(<https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f>).
Plain markdown + `[[wikilink]]` + grep, with no RAG/vector store/embeddings — that was Karpathy's original intent, so don't add a retrieval layer.

> H1-H11 below are the rules [this institutional investor] chose. They are **not the "standard" for an LLM Wiki**;
> they make explicit a way of working: "read sell-side research, track analysts, review on the quarterly-report cadence".
> If your way of working is different, your rules should be different — use templates/CLAUDE-skeleton.md to write your own.

- Coverage: the AI compute value chain (GPU/ASIC/optical communications/memory + hyperscaler buyers)
- Data sources: in-depth sell-side research reports / earnings calls / SEC filings / industry databases

---

## H1 — Three-tier skeleton hard rule

Every wiki page must belong to one of the following three tiers, **and only these**:

- `wiki/macro/` — Macro (monetary policy, interest rates, liquidity, FX, geopolitics, policy)
- `wiki/industries/` — Meso (industries, sectors, industry chains, supply and demand)
- `wiki/companies/` — Micro (individual stocks, listed companies, private companies)

Auxiliary layers (**not** part of the skeleton; they are cross-cutting concerns):
- `wiki/analysts/` — Analyst profiles + historical forecast accuracy
- `wiki/themes/` — Cross-industry themes (such as "AI compute" and "domestic substitution (国产替代)")
- `wiki/synthesis/` — Cross-source comparisons, cross-time-point comparisons, and contradiction archives

**Do not write macro content into companies/, or the reverse.** When a research report touches several tiers, you must update the corresponding pages **separately** and link them to each other with `[[wikilink]]`.

## H2 — Analyst attribution is a first-class citizen

Every **view / forecast / rating** must be attributed to an analyst. The frontmatter must contain an `analysts:` field, and every analyst must have a corresponding page under `wiki/analysts/` recording their historical forecast accuracy.

The "views" paragraph of any entity page (macro / industries / companies) must use the following format:

```markdown
- **[[analysts/<analyst-name>]] (<broker>, <YYYY-MM-DD>)**: Upgraded rating to "Buy", target price <currency><price> (currently <currency><price>, upside +<N>%). Rationale: Q1 revenue +<N>% YoY, beat expectations by <N>pp. [Source: [[raw/<source-file>#p3]]]
```

**No anonymous views** ("the market believes", "institutions generally expect"). If the source document doesn't say who said it, tag it `[[analysts/_anonymous]]` and down-weight it during lint.

> This is the core difference between this skill and a generic LLM Wiki: the generic version has only a single `sources` field, which can't record "who said it + how accurate they've been in the past". The alpha in investment research lies precisely in analysts' judgment and their historical hit rate.

## H3 — Point-in-time snapshots

The core time structure of the research-report world is **half-year reports / annual reports / quarterly cadence / ad hoc events**. Karpathy's default `created/updated` isn't enough. Every entity page must maintain a `## Point-in-Time View History` section, structured as follows:

```markdown
## Point-in-Time View History

### <YYYY-MM-DD> (after Q1 earnings)
- Consensus rating: Buy (<N> analysts covering)
- Consensus target price: <currency><price> ± <currency><price>
- Key changes vs prior period: EPS forecast raised +<N>%, mainly due to <driver>
- Key risks: <risk, e.g. customer concentration (top 3 customers account for <N>%)>

### <YYYY-MM-DD> (before Q1 preliminary results)
- Consensus rating: Overweight (<N> analysts covering)
- Consensus target price: <currency><price> ± <currency><price>
- Key changes vs prior period: industry beta raised
```

**Every wiki page must have this section, even if it has only one time point.** This makes "today vs a month ago" a zero-cost query.

## H4 — Document-type branching (ingest branching)

Source documents in the raw directory must be tagged with a `doc_type`. **Different doc_types trigger different ingest branches**:

| doc_type | Typical source | Ingest focus | Wiki updates triggered |
|----------|----------------|--------------|------------------------|
| `depth_report` | In-depth sell-side research report (30+ pages) | Complete views + numbers + valuation method | Update all of macro/industries/companies/analysts + synthesis comparison |
| `market_update` | Morning/evening notes, commentary (< 5 pages) | Extract only **new** views and number changes | Append a new time point only on the entity pages that changed |
| `expert_call` | Expert minutes, conference calls | Extract **expert identity + stance + numbers** | Mainly update industries and themes; leave analyst pages alone |
| `earnings_call` | Earnings briefings | Extract **management guidance** vs **analyst Q&A** | Companies pages + trigger analyst historical backtests |
| `regulatory` | Regulatory filings, original policy texts | Extract the provisions only, no commentary | Macro pages + affected industries |

**Do not process all documents with the same template.** If the doc_type is not in the table above, stop and ask the user.

## H5 — Numbers must keep the original text + unit + time point

Any number (revenue, target price, EPS, market share) must be recorded in the following format:

```
Revenue: <currency><value> (<YYYYQN>, YoY +<N>%, source: [[raw/<source>#p3]])
```

**Do not write numbers in isolation** ("revenue 1.23 billion"). Lint flags isolated numbers as `STALE_NUMBER`.

## H6 — Conflicting views must be explicitly archived

When two analysts / two reports give conflicting views on the same entity (conflicting ratings, target prices differing by more than ±20%, opposite industry judgments), you must create a dedicated comparison page under `wiki/synthesis/`. **Do not quietly list them side by side on the entity page** — a conflict is a signal and must be surfaced.

Format:

```markdown
# Synthesis: [[companies/<TICKER>]] rating divergence <YYYY-QN>

## Bull view
- [[analysts/<A>]] (<broker>): Buy, target price <currency><price>, rationale ...

## Bear view
- [[analysts/<B>]] (<broker>): Underweight, target price <currency><price>, rationale ...

## Key points of divergence
1. Judgment on the sustainability of <core driver> (A sees a <N>-month strong cycle, B sees <N> months already priced in)
2. ...

## Historical replay
- A's forecast in <previous similar situation>: ✅ accurate (hit the target price within +5%)
- B's forecast in <previous similar situation>: ❌ 15% too bearish
```

## H7 — Lint rules (finance-specific)

> **Automation**: the **structural checks** — broken links inside the wiki (`[[X]]` pointing to a nonexistent page) + valid frontmatter YAML + CROSS_LEVEL_LINK — are already scripted as `scripts/lint-vault.py` and hooked into the git pre-commit hook: **it runs automatically when a commit touches vault files, and a hard failure blocks the commit**, with no reliance on anyone's memory or discipline. The remaining **semantic** checks (STALE_NUMBER / MISSING_ANALYST / stale copies of derived values) can't be caught by lint and still need an LLM / counter-review.

After every ingest, the following checks must be run (structural ones are automated by the hook, semantic ones are done by the LLM):

**Hard errors (block the commit)**:
1. **BROKEN_WIKILINK**: `[[X]]` points to a page that doesn't exist in the vault
2. **INVALID_YAML**: frontmatter fails to parse (e.g. a value contains an unescaped colon)
3. **CROSS_LEVEL_LINK**: a companies page doesn't link to any industries or macro/themes page (isolated micro-level information has no value)

**Soft warnings (flag but don't block)**:
4. **STALE_NUMBER**: numbers not updated for more than 90 days are marked `⚠️ STALE`
5. **MISSING_ANALYST**: a view has no `[[analysts/...]]` link
6. **CONFLICT_UNARCHIVED**: conflicting views appear on the same entity page but no synthesis page was created
7. **ORPHAN_DOC**: a raw file isn't referenced by any wiki page
8. **TIMELINE_GAP**: an entity page's point-in-time view history hasn't been updated for more than 60 days
9. **OVERSIZED_PAGE**: a single page is too long (>200 lines); splitting is recommended

## H8 — HITL checkpoints (5 questions you must stop and ask during ingest)

When ingesting a new source, **do not do it all in one go**. You must confirm with the user at the following 5 checkpoints:

1. **doc_type confirmation**: `Is this a depth_report / market_update / expert_call / earnings_call / regulatory?`
2. **Core takeaways confirmation**: the LLM proposes 3-5 and lets the user choose which go into the wiki
3. **Create vs update entity decision**: `This company has no page under wiki/companies/. Should I create one, or merge it into [[companies/<parent-company>]]?`
   - **Page threshold**: create a standalone page only when an entity/concept appears in **2+ sources**, or is **central to a single source**; otherwise fold it into a section of an existing page to avoid page explosion.
4. **Conflict surfacing**: if you find a conflict with the existing wiki, you must stop and ask `Should this conflict go into synthesis, or should the old view be revised?`
5. **Point-in-time snapshot confirmation**: `Is the time-point label for this update "after Q1 earnings", "after the management call", or something else?`

## H9 — Query patterns (routing when querying)

When a user comes to query, first determine the query type:

| Query type | Entry file | Write back to wiki? |
|------------|-----------|---------------------|
| "What's the latest consensus on company X?" | The latest entry in "Point-in-Time View History" in `wiki/companies/X.md` | No (read-only) |
| "Is analyst Y accurate?" | The historical track record in `wiki/analysts/Y.md` | No |
| "Today vs a month ago?" | Compare two entries in the point-in-time view history of `wiki/companies/X.md` | No |
| "Who is most bullish on <theme>?" | The cross-entity overview in `wiki/themes/<theme>.md` | Yes (if a new connection is found) |
| "Why haven't I heard of company ZZZ?" | Trigger web search + ingest flow | Yes (create a new entity) |

**The last category is synthesis backfill** — the compounding of exploration.

## H10 — CLAUDE.md is a living document

After each ingest, if you find the existing schema insufficient, **proactively propose revisions to this CLAUDE.md**. But revisions must be confirmed by the user. **The LLM must not change H1-H10 on its own.** It may append new rules H11, H12, and so on.

## H11 — Post-earnings realization review SOP

For tickers whose pre-earnings calls have been ingested, do a realization review after the earnings release — this is the core evidence of vault compounding (prediction → realization → calibration). **This is the biggest difference between this skill and a generic LLM Wiki: the generic version's "compounding" is knowledge accumulation, whereas here the "compounding" is judgment calibration.**

**Trigger**: a ticker has a pre-earnings call at `synthesis/<TICKER>-<period>-pre-earnings`, and the earnings for that period have been released.

**Steps**:
1. **Fetch the real earnings**: fan out across multiple paths (core financials / segment margins / earnings call / expectations gap / peers / vault baseline); every number carries a primary-source citation (official filing / transcript) + cross-verification against ≥2 sources. **Do not fabricate post-earnings numbers from training memory** (earnings often come after the knowledge cutoff).
2. **Create the review page**: `synthesis/<TICKER>-<period>-results.md` (`doc_type: earnings_call`); do not reuse the pre-earnings page.
3. **Reconcile (the core)**: compare against the pre-earnings calls one by one, tiered by **direction / mechanism / threshold**, and mark each ✅ confirmed / ⚠️ deviation / ❌ refuted. **Always include line numbers** when quoting the pre-earnings original (so it can be clicked back on the spot, proving it is not hindsight).
4. **Backfill**: append a post-earnings entry to the company's point-in-time view (H3); append a datapoint to the relevant analyst's track record (mark it Pending; do not call the medium- or long-term winner or loser prematurely).

**Iron rules**:
- **Calling the direction right ≠ a precise hit**: honestly acknowledge the threshold deviation + identify which judgment framework was confirmed and which was refuted — this stands up better to a sophisticated buy-side's cross-examination than "a precise hit". Pretending to be a fortune-teller gets you stumped on the spot by a fund manager.
- **Falsification must be marked**: state clearly "what result would falsify the original call" (called a decline → a big rally means wrong); otherwise it is an unfalsifiable "right whatever happens".
- **n=1 ≠ statistical proof of alpha**: a single realization on a single ticker is a demonstration of the methodology loop; label it clearly and don't claim statistical significance.
- The review page's register is written for the sophisticated buy-side: let the data / reconciliation table speak for themselves, and don't push conclusions with phrases like "hard evidence / precise hit / X is A, Y is B parallelism".

---

## Investment preferences (fill in per your real preferences)

- **Value numbers** > adjectives. "Significant growth" has no value; "+32% YoY" does
- **Value views** > information roundups. The value of a research report is the analyst's judgment, not a pile of public information
- **Value comparison** > single-point description. "Today is more bullish than a month ago" is an order of magnitude denser in information than "today is bullish"
- **Analyst vs analyst**: when two analysts disagree on the same company, that is the source of alpha
- **Today vs a month ago**: when institutions' collective view drifts, that is the source of a trend

---

## Things not to do (iron rules)

- ❌ Don't write "the market believes" or "consensus expects" — you must attach an analyst's name
- ❌ Don't leave numbers isolated — they must carry unit + time point + source
- ❌ Don't quietly list conflicting views side by side — you must create a synthesis page
- ❌ Don't write across tiers — macro content does not go into companies pages
- ❌ Don't ingest a long research report in one pass without stopping to ask the 5 HITL questions
- ❌ Don't trust the doc extension — use `file` + user confirmation of the doc_type
- ❌ Don't add RAG / vector store / embeddings — plain markdown is the essence of this pattern, not a limitation
