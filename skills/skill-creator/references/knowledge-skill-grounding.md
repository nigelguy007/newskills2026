# Knowledge-Skill Grounding — Fact Anchoring and Pre-Release Acceptance

Applies to: **knowledge skills**, meaning skills whose main body is "facts about an external system" (API endpoints/parameters/fields, platform behavior, CLI usage, billing rules). The core value of this kind of skill is factual accuracy. One wrong contract makes users hit a wall at the first step, and makes them doubt the whole skill (and even their own key or network).

This document is the **operationalization** of "Verify before you write", one of the two core disciplines in SKILL.md. That discipline says "every technical assertion must trace to an observed execution". This document answers "how exactly to do it, in what order of priority, and how to run acceptance before release".

Background lesson (project details removed): a knowledge skill about an external API was transcribed from memory and passed a surface-level review without trouble. A later source-grounding audit then found multiple contract assertions that contradicted the actual evidence. The errors covered paths, parameters, field boundaries, HTTP methods and response structures. The authoritative material had been available all along, but nobody checked it item by item while writing. The core problem was not "which item was misremembered", but that **no traceable evidence was established for each fact**.

## 1. Authority-Source Ladder (before writing each contract, ask: which level am I copying from?)

From highest to lowest. Never use a lower level when a higher one is available:

| Level | Source | Why |
|---|---|---|
| L1 | **Observed actual runs** (successful requests/responses, packet captures, reproducible experiment artifacts) | Direct evidence that it "actually happened"; even parameter capitalization and field nesting depth can be checked |
| L2 | **Machine-readable specs** (OpenAPI/JSON Schema/proto, pulled from the service provider) | Complete, including required/enum values; one pull lets you reconcile all endpoints |
| L3 | **Production code that calls the API** (code that has really run) | Code doesn't lie, but it only covers the endpoints it uses |
| L4 | **Official docs/web pages** | May be outdated or inconsistent with the implementation |
| L5 | **Memory/conversation transcripts** | Must never go straight into the draft; must be upgraded to L1-L3 verification, or explicitly marked `unverified — from memory` |

Operating rules:
- **When writing endpoints/parameters/field names, copy and paste from L1/L2. Do not type them by hand.** Transcription is where errors get injected (singular vs plural, underscores and family prefixes all go wrong this way).
- **An OpenAPI spec is worth pulling specifically once**: `curl <base>/openapi.json` or similar is usually cheap, and once you have it you can reconcile **every** method, path, required parameter and enum value in the docs. Don't spot-check only the one you remember best.
- **Verify same-named concepts one by one across domains**: similar fields in neighboring platforms/versions (such as `created_at` vs `createdAt`) and same-named endpoints are the easiest to mix up from impression. When you write "both platform A and platform B have X", find one independent piece of evidence on each side.

## 2. Evidence-Boundary Labeling (keeps "verified" from being over-generalized)

When you write "verified", **state what was verified and what was not**. For example, a successful call to a top-level endpoint does not prove that nested endpoints in the same family use the same parameters. "Family X was verified" ≠ "every endpoint in family X was verified".

Example wording:
- Good: `parameter name resource_ids (plural; tested on the single-item endpoint on <verified-date>; batch endpoint not verified)`
- Bad: `parameter is resource_ids (verified)`. Which endpoint? When? Single or batch?

## 3. Before Release: Smoke-Test the Doc Examples (the cheapest correctness gate)

**Every executable example in the skill's docs must be actually run at least once before release** (or explicitly marked with the reason it can't be run). This is an order of magnitude cheaper than evals, yet it catches the most damaging errors. A parameter example that looks reasonable may be rejected by the schema on the very first real call, even if it had been "corroborated" across several documents before.

- Smoke-test cost for paid APIs is manageable: for each class of endpoint, pick the cheapest one and make one real call; run all free endpoints (balance/health). Record the number of calls and the actual cost, but do not write private billing data into a public skill.
- **Examples in `--help`/docstrings count as docs too**: the thing most easily missed when fixing docs is the example embedded in a script (see §4).
- For examples that can't be run (they need a specific environment or are dangerous), mark the prerequisites next to the example. Don't let users treat them as "copy and use".

## 4. When Changing a Fact, grep the Whole Skill Directory First (not just .md)

Copies of a fact hide in four places: markdown docs, **script docstrings**, **`--help`/argparse epilog**, and code comments. Incident example: a wrong parameter name was cleaned out of every `.md`, but the script's own docstring, the library usage example and the `--help` output still had the old wording. And the first entry point for non-engineer users is exactly `--help`. The second-round review also called out the pattern: "you fixed the example in file A and missed the same kind of anchor in file B".

Rule: before changing any contract/command/path, `grep -r` the **whole skill directory** to list every occurrence, and change them all in one pass. After fixing, grep again to confirm zero leftovers (excluding intentionally kept "⚠️ Don't write it as X" warning text).

## 5. Audience-Environment Declaration and Self-Contained Acceptance

Write these down at creation time (and check them one by one before packaging):

1. **Who uses it**: engineers or non-engineers? The latter need: a one-click diagnostic script, explicit "copy and it works" commands, and error messages that carry the next action.
2. **What machine**: if the audience may use Windows (non-engineers very likely do), check every piece of bash-only syntax. See §6.
3. **What dependencies**: if you claim "zero dependencies (standard library)", it must really be zero dependencies. If you claim "requires X", give the install/check command as the first step of getting started.
4. **How configuration is supplied**: for credential-type configuration, prefer a `.env` file approach first (put it next to the script, one line, no shell syntax to remember, naturally cross-OS), and only then environment variables with dual syntax.
5. **Consistent point of view**: the reader of the skill is the user themself. Use "you" throughout. Phrases like "configure a key for so-and-so" or "when she asks" are leftover author's-eye view (skills distilled from real conversations are the most likely to carry these in).
6. **Isolate environment-specific content**: content tied to a particular repository or intranet environment should be gathered into one reference with a clearly stated scope, and the main doc keeps only a pointer. Don't let external users get halfway through and discover that none of the commands run.

## 6. Windows Compatibility Cheat Sheet (check each item when the audience includes Windows)

| Pitfall | Symptom | Fix |
|---|---|---|
| Python `print` with emoji/Chinese while stdout is piped or redirected | On Chinese-locale Windows (cp936), a `UnicodeEncodeError` crash, often after the operation has already succeeded, which gets misread as the operation failing | At the script entry, `sys.stdout/stderr.reconfigure(encoding="utf-8", errors="replace")` (PEP 528 only protects a directly attached console, not pipes) |
| `export FOO=...` | PowerShell/cmd errors out immediately, stuck on the first line | Give dual syntax (`$env:FOO=...`) or recommend the `.env` file approach |
| `python3` command | The official Windows installer only installs `python`/`py`; the Store alias also pops up the Store | Note in the docs "on Windows use `python`" |
| JSON wrapped in single quotes `-j '{...}'` | cmd/PowerShell have different quoting rules, and the JSON gets split apart | Have the CLI support `-j @file.json` to read from a file, and give a Windows alternative in the docs |
| Trailing `\` line continuation | PowerShell/cmd don't recognize it, so copying the whole block becomes two broken commands | Note it next to the example, or provide a single-line version for Windows |
| Shell variables `$VAR` (e.g. in curl examples) | PowerShell expands them to an empty string, and cmd passes them through literally, producing silently wrong results (riskier than a syntax error) | Mark the curl fallback section "macOS/Linux only" |
| Windows user directory in a double-quoted string | `\U` is interpreted as a Unicode escape and triggers a SyntaxError | In Python examples use an `r""` raw string or `%USERPROFILE%` |

## 7. Guards carry the discipline (build the discipline into the tool's default behavior)

The division of labor in SKILL.md is "scripts carry the execution, docs carry the understanding". For skills involving **billing or irreversible operations**, add one more layer: **make the discipline the tool's default behavior, rather than an exhortation in the docs**. If a precondition can't be confirmed, fail closed. A failed result must not be persisted as a success state. Every state change leaves an auditable record. The test: for every "lesson" in a war story, ask "can this become a guard's default behavior?" If it can, don't just write it in the docs.

## 8. Pre-Release Multi-Angle Review Menu (for large knowledge skills)

A single review perspective can't catch everything, and a diff-scope review can't catch pre-existing errors in "lines that were never changed". For a large knowledge skill that will be released externally, pick finder angles by domain and run one full-scope review (each finding must have a falsifiable anchor: file:line + quoted original text + reproduction steps; then verify it independently and adversarially):

| Angle | What it catches |
|---|---|
| api-contract | Reconcile every endpoint/method/parameter/field one by one against the L1/L2 authority sources |
| standalone-acceptance | Simulate the target audience following the docs step by step on a clean machine, and find "the doc says it can be done but it can't" |
| Platform compatibility (e.g. windows-compat) | The §6 checklist + encoding/path/shell syntax |
| money-safety | Every path that could spend money without the user knowing (retry storms / cache holes / unbounded pagination / billing semantics) |
| doc-consistency | Broken cross-references, contradictory statements of the same fact in several places, leftover old context after a refactor |
| package-audit | Package contents vs source directory diff, whether old code was shipped (mtime), junk files, leftover secrets |
| script-deep | Concurrency races, tolerance of corrupted input, cwd sensitivity of relative paths, exit code semantics |

After fixing, **replay the same batch of findings as a fix re-check** (with the caching mechanism, only unfinished verifications are rerun): fixed ones will be judged "nonexistent" because their anchors are gone, while any still confirmed are the ones that slipped through.

## 9. The Validators Themselves Must Be Falsification-Tested

"The checker is green" only means something if the checker itself is correct. Incident example: a security scanner's integrity marker (a content hash) hashed **zero bytes** for a long time because of a path-check bug. The marker looked present, its format was correct, and the scan was all green, but it had never actually anchored any content, and changing the content would not have been detected. Only when someone asked "what is this hash a hash of?" did it turn out to equal the SHA-256 of the empty string.

Rule: every validator/scanner needs a **known-bad sample test**. Construct an input that "must be caught" (a file containing a fake secret, tampered content, bad frontmatter), and assert that the checker really raises an alarm. skill-creator ships `scripts/selftest_validators.py` to do this. When you write validation scripts for your own skill, equip them with a minimal self-test as well.
