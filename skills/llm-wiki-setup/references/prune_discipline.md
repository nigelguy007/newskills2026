# Prune Discipline for Derived Values (Vault Hygiene)

> This is mechanism-level hygiene and has nothing to do with the user's investment preferences. It applies to every LLM Wiki.
> It guards against drift after the same fact has been copied into several places, so the vault becomes more trustworthy with use instead of more self-contradictory.

## Derived values should never be persisted
Counts ("N companies covered"), thickness, summary status, a table of contents that restates the subheadings, and a "last updated on" date that can be derived from the body text are **not a deduplication problem. They should not be written at all**; compute them when needed. Writing one down plants a landmine that will eventually stop matching the facts.

## Pre-write drift test (stop at the first match)
1. **It can be computed from this page or from details elsewhere** → it is a derived value, **delete it, do not write it**
2. **It cannot be computed, but the same fact has an authoritative definition elsewhere** → use a plain `[[wikilink]]` reference, **do not write the value**
3. **It is neither derived nor copied, but is "what happened at some point in history"** → only then write down the fact as it was at that time

`[[wikilink]]` only solves case 2. Using a wikilink for case 1 is wrong (it creates reference scaffolding that goes stale, plus a false sense that things are "already aligned").

## Before changing a fact that can change, grep every copy first
Before changing a number / confidence label / definition / status / date, grep every occurrence of it across the whole vault (table cells, summaries, conclusions, index description columns and frontmatter all count) and **fix them all in one pass**. Consistency is backstopped by grep, not by memory.

## What lint cannot catch
Drift in derived values is a **semantic** class of problem that structural lint cannot catch. It relies on this discipline plus counter-review (see counter_review.md).
