# CLAUDE.md — <your vault name>

This is my **personal investment research LLM Wiki**, instantiated from Karpathy's gist
(<https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f>).
Plain markdown + `[[wikilink]]` + grep, with no RAG / vector store / embeddings. That is the pattern itself, so don't add a retrieval layer.

> **This CLAUDE.md is "your investing brain."** It has two parts:
> - **Mechanism layer** = the engineering structure common to every LLM Wiki. Keep it as is.
> - **Rules layer** = written in **your own words, with your own investment preferences**. Don't copy any template.
>
> Each `[ ]` is a question for you to think through (the skill's interview walks you through them). Leave the ones you haven't figured out blank
> and fill them in as you go. This is a living document. If you get stuck, look in `examples/` for inspiration, but **pick only what you truly care about, and cut whatever you can**.

---

## Mechanism layer (common engineering structure · keep as is)

### Three-layer file structure (Karpathy)
- `raw/` — raw source material, **read-only, never edited** (research reports / earnings calls / meeting notes / original news articles)
- `wiki/` — knowledge pages compiled by the LLM, organized in **your own** hierarchy
- `wiki/index.md` — global table of contents (one-line summary per page); `wiki/log.md` — append-only operation log

### Rot prevention (mechanical gates, not self-discipline)
- `scripts/lint-vault.py` is wired into the git pre-commit hook: before each commit it automatically checks for broken links / YAML / orphan pages, and a hard fail blocks the commit
- Numbers must carry a **unit + point in time + source**; no orphan numbers
- Install the hook: `git config core.hooksPath .githooks` (hooksPath is a local config and does not travel with the repo, so set it again when you switch machines or re-clone)

---

## Rules layer (your investing brain · write in your own words)

> Each item below is a question, not an answer. During the interview we go through them one by one; write one down as soon as you've thought it through.

### What markets and what securities I look at
[ Institutional or individual investor? Buy-side / sell-side / prime brokerage (PB)? A-shares (A股) / Hong Kong stocks / US stocks? Which securities or sectors do you cover? ]

### When I make a judgment, which points do I actually look at
[ **This is the most important item.** Write down the dimensions you care about, in your own words, without forcing them into a terminology template.
  Examples (don't copy; they only show how much people differ):
    - Some people look at: whether next quarter's revenue can beat market expectations / the pace of large-customer order ramp-up / how far key products are delivering
    - Some people look at: management's tone and confidence on earnings calls / how tight or loose the wording on the outlook is / whether they dodge questions
  These items decide what the reports the LLM generates for you will look like. ]

### How my knowledge is tiered
[ Do you want three levels: macro / industry / company? Or a different split (e.g. by theme only, or by security only)?
  What are the cross-cutting themes you care about? ]

### How I record views: do I want to track "who said it, and were they right"
[ Do you read sell-side research reports? Do you care about an analyst's historical hit rate?
  If you do, build an `analysts/` layer and attach an analyst name to every view (can be paired with an analyst-track-record backtest).
  If you don't (e.g. you only read original financial statements), delete this entire item and don't let the template force it on you. ]

### How I look at time: do I want a "today vs. last month" comparison
[ Do you care about how institutional views drift over time? Do you care about the quarterly / annual report cadence?
  If you do, keep a "point-in-time view history" on each page, so that "today vs. a month ago" becomes a zero-cost comparison.
  If you don't, Karpathy's default created/updated is enough. ]

### What kind of output I want
[ A hundred-thousand-word report, or a three-line conclusion? Do you want an explicit "what to buy / what to sell / why"?
  A long report you can't finish reading has no value to you, so write it at the granularity you can actually use. ]

### How I review: looking back after earnings to see whether my judgments were right
[ Do you go back and check your earlier forecasts against results?
  If yes, enable the "post-earnings fulfillment review SOP" (see references/fulfillment_sop.md): forecast → fulfillment → calibration, so your judgment compounds.
  If no, leave it blank. ]

### What types of sources I have, and how to handle them differently
[ Research report PDFs / earnings calls / expert interview notes / news... How do you want to ingest each type differently?
  This is **your own** doc_type taxonomy, not a standard set of 5 types handed to you by someone else. ]

---

## Things not to do (universal baseline)
- ❌ Don't add RAG / a vector store / embeddings. Plain markdown is the essence of this pattern, not a limitation
- ❌ Don't use numbers without a source
- ❌ Don't ingest a long document in one go without stopping to confirm the key points with yourself (HITL, human-in-the-loop)
- ❌ Don't copy examples/ wholesale. That is someone else's brain, not yours

Skipped: nothing; the whole file is translated. Note that "PB" is rendered as "prime brokerage", which is my reading of the abbreviation in context.
