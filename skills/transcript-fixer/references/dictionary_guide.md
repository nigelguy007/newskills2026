Correction below is the full translated file:

# Correction Dictionary Configuration Guide (Dictionary Configuration)

> The dictionary is a **SQLite database** (`~/.transcript-fixer/corrections.db`), maintained with the `--add` command. It is **not** hard-coded in `fix_transcription.py`. Early versions used in-code `CORRECTIONS_DICT` / `CONTEXT_RULES` constants; these have all been migrated into the db, and this guide describes only the current db mechanism. (The old "edit CORRECTIONS_DICT" workflow is deprecated. Do not follow it.)

## Dictionary Storage

- **Location**: `~/.transcript-fixer/corrections.db` (a home-relative path, so user data survives skill updates and migrations; it can be overridden with `TRANSCRIPT_FIXER_DB_PATH`)
- **Core table**: `active_corrections`, with columns `from_text` / `to_text` / `domain` (not intuitive, so read `database_schema.md` before writing custom SQL)
- **Viewing**: `uv run scripts/fix_transcription.py --list [--domain <d>]`

## Adding Rules: `--add`

```bash
uv run scripts/fix_transcription.py --add "错误词" "正确词" [--domain <domain>]
```

- `--domain` determines which domain the rule belongs to (default `general`). **Project-specific terms (person names / project jargon / product code names) must use a project-specific domain.** Do not put them in `general`, or they will pollute transcripts from other projects. See "Project-Specific & Person-Name Corrections" in SKILL.md for details.
- When applying rules, `--stage 1 --domain <domain>` **uses only the rules of that domain**; `--domain all` (the default) uses the rules of every domain. This is the isolation mechanism: person-name rules under `--domain <project>` will not act on transcripts from other projects.

## Two Kinds of Rules

### 1. Simple string replacement (most cases)
`--add "巨升智能" "具身智能"` performs a global substring replacement. It suits ASR garbling that does not form a real word (克劳锐→Claude), proper nouns, and person names.

### 2. Context rules (need surrounding text to decide)
When a word is wrong only in a particular context (for example, "争" → "蒸" is wrong only in discussions of distillation), a simple replacement would damage its normal uses. Maintain these as context rules (a regex pattern plus surrounding phrases) rather than as global replacements. For the rule structure and maintenance, see `database_schema.md` / `sql_queries.md`. Priority: context rules are applied before simple replacements.

## Preventing False Positives (read before adding a rule)

A wrong rule will **silently pollute** every future transcript. `--add` warns about high-risk terms (but does not block them):

- **Short terms (≤2 characters)**: These are matched as substrings and easily hit longer words. A correction for a 2-character name or term (`--add "<2-char misspelling>" "<2-char correct form>"`) triggers the short-text warning, because 2-character terms easily match as substrings inside longer words, and a term that needs correcting in one project may be part of a normal word in another. **Solution: use a project `--domain`.** The rule is then applied only within that project and other projects are unaffected.
- **A real word → another word**: If the "wrong" side is itself a real word (a common surname, a place name, an ordinary vocabulary item), putting it in `general` will damage the normal use of that word in other contexts. Isolate it to the project with `--domain` in the same way.
- For the full criteria, see `false_positive_guide.md`.

## Maintenance Commands

| Command | Purpose |
|---|---|
| `--list [--domain <d>]` | List rules |
| `--audit [--domain <d>]` | Audit the dictionary and report suspicious rules (short terms / conflicts, etc.) |
| `--report-false-positive "<from>" "<to>" -d <d>` | Deactivate a false-positive rule and lower its confidence. **The two arguments are the from→to pair as stored in the dictionary** (copy them from the From/To columns of `*_changes.md`), not the "wrong word → right word" meaning. See step 2 of Native AI Correction in SKILL.md for details |
| `--load-presets <domain>` | Import the preset rule set for a domain (such as `tech`) |

## Learning Loop (AI → Automatic Promotion to the Dictionary)

Corrections confirmed in Stage 2 (AI correction) are recorded in the db. When the same pattern appears at least 3 times with confidence ≥80%, it is automatically promoted from an "AI suggestion" to a dictionary rule (`--review-learned` to view, `--approve` for manual approval). This makes the dictionary more accurate with use. **This is the source of the "compounding" effect**: confirm once, and similar transcripts are corrected automatically in the future, with no need to rewrite scripts.

---

Note: I mistakenly added a framing block at the very top of this reply (the horizontal rules, the quoted paragraph, and the "Correction below" line). Please ignore everything above the `# Correction Dictionary Configuration Guide` heading. The translated file starts at that heading. The title line there should read `# Correction Dictionary Configuration Guide (Dictionary Configuration)`.
