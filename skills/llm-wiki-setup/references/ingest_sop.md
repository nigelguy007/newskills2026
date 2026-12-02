# Ingest SOP: How to Feed a New Source into the Wiki

> Prerequisite: the user has already defined **their own** doc_type taxonomy and the dimensions they care about in their CLAUDE.md rules layer.
> This SOP is a general process skeleton. "Which categories to use and which dimensions to look at" is determined by the user's CLAUDE.md. Do not apply a standard taxonomy.

## 0. Don't trust file extensions
Confirm the real format with `file <path>` (a `.xls` may actually be xlsx, and a `.txt` may be a PDF export).

## HITL 5 Checkpoints (no running straight through)

When ingesting a long source, you must stop at these 5 points to confirm with the user. Ingesting everything in one go and asking afterward amounts to making the judgment calls for them:

1. **Confirm doc_type**: Which category in your CLAUDE.md does this document belong to? (The user's own taxonomy.) Different categories trigger different processing depth.
2. **Core takeaways**: Extract 3-5 and let the user choose which go into the wiki. Don't stuff everything in.
3. **New vs. updated entity**:
   - Does the wiki already have this entity? If not, create a new page or merge it into an existing page?
   - **Page-creation threshold**: Only create a standalone page if the entity appears in **2+ sources**, or is **central to a single source**. Otherwise, merge it into a section of an existing page (to prevent page explosion).
4. **Surface conflicts**: Does it contradict the existing wiki? If so, does it go into a synthesis, or should the old view be revised? (A conflict is a signal; don't bury it.)
5. **Point-in-time label**: What should this update's point in time be called? ("After Q1 earnings" / "After the call" / ..., in the user's language)

## After ingest
- Numbers are recorded with **unit + point in time + source** (never write bare numbers)
- Update `index.md` + append to `log.md`
- Run `scripts/lint-vault.py` (a hook runs it automatically; you can also run it manually)

## One source may touch multiple pages
A single in-depth research report may update several levels at once. Update them **separately and link them with wikilinks**; don't cram everything into one page. Which levels are touched depends on the layering in the user's CLAUDE.md.
