---
name: claude-md-progressive-disclosurer
description: Restructures a CLAUDE.md or AGENTS.md by moving low-frequency detail into referenced files while keeping one source of truth, verifying pointers and content, and avoiding cuts to high-signal rules. Use when the user asks to slim down or restructure CLAUDE.md, or when the agent ignores rules in a long file.
license: MIT
---

## When to use

- A CLAUDE.md repeats the same information across sections or files
- Rules in a long memory file are being ignored by the agent
- Moving detail into reference files without losing any information

# CLAUDE.md Progressive Disclosure Optimizer

## Core Philosophy

> "Find the smallest set of high-signal tokens that maximizes the likelihood of the desired outcome." — Anthropic

**The goal is to maximize information efficiency, readability, and maintainability.**

> This skill follows progressive disclosure itself: new methodology stays in SKILL.md as "distilled rules + trigger conditions", while deep case studies and quotations sink into references/. The line count of SKILL.md is set by information density and is **not a hard target** (on the order of 500 lines; new high-value rules may run slightly over, but depth always sinks into references) — the skill demonstrates what it teaches: **line count is not a KPI**, and it consistently refuses to bind itself to a "≤N lines" constraint.

### Iron Rule: Line count must never be a KPI, but may serve as a diagnostic symptom

**Forbidden as an optimization goal / success metric** (non-negotiable — the defense line of Cases 7/8/9 is this rule):

- Fewer lines does not mean better, and more lines does not mean worse
- The criteria are: **single source of truth** (the same information is not maintained in multiple places), **cognitive relevance** (information the current task does not need does not distract attention), **maintenance consistency** (changing one place does not require syncing another) — not line count
- Do not write "trimmed from X lines to Y lines" or "reduced by Z%" as an achievement in an optimization plan / summary
- Do not use "reduce line count" as the reason to move or delete anything
- A long, well-structured file with no duplicated information beats a short file that has cut critical information

**May serve as a diagnostic symptom** (official basis: Claude Code docs, "file too long → rules get drowned out → Claude doesn't follow them"):

- It is allowed to treat "abnormally large line count + Claude repeatedly not following some rule" as a **signal that triggers investigation**, not as a conclusion
- The investigation action is still signal triage (Step 2.1) + layering, **not "cut down to N lines"**
- One-sentence distinction: line count can make you **start to suspect**, but it must not become your **optimization target** or your **reported achievement**

#### Reframe on trigger (when the user says "too big / too long / slim down / trim" — the easiest place to go off the rails)

These words trigger the instinct to "cut line count". **Reframe first, then act**: ① state on the spot that "line count is not the goal; single source of truth / cognitive relevance is"; ② go straight into Step 2.1 signal triage, deciding what stays by "does this paragraph have a canonical source duplicating it / is it an anti-signal", **not** by "how long the file is"; ③ treat "is it too big?" as the **starting point of an investigation**, not **permission to cut**. When the user keeps asking "it's still too big", the response is the same: "do another triage pass to find duplicates / anti-signals"; if triage comes up empty, honestly say "what remains is all high-frequency core, cutting more would lose signal" — **not** keep cutting content that carries information. (Real-world case: turning "is it too big?" into a line-reduction task, reporting "saved 39%" as the result all along, and being dragged by repeated follow-ups into cutting more and more → Cases 15, 16.)

### Two-Layer Architecture

```
Level 1 (CLAUDE.md) - loaded in every conversation
├── Information recording principles   ← self-constraint against future bloat
├── Reference index (at the top)       ← Entry 1: look here when you hit a problem
├── Core command table
├── Iron rules / prohibitions (with code examples)
├── Common error diagnosis (symptom → cause → fix)
├── Code patterns (directly copyable)
├── Directory map (feature → file)
├── Must-read before modifying code    ← Entry 2: look here before changing code
└── Reference trigger index (at the end) ← Entry 3: recap after a long conversation

Level 2 (references/) - loaded on demand, just in time
├── Detailed SOP procedures
├── Edge-case handling
├── Complete configuration examples
└── Historical decision records
```

### But "two layers" is only the file layer — pick the carrier first, then the layer

Progressive disclosure is not something that happens inside a single file; it happens at **multiple layers** at once: MCP lazy-loaded tools, RAG fetching knowledge on demand,
Skills with resident descriptions and on-demand bodies, and **Claude Code's dynamic tool selection (progressive disclosure at the tool-index layer)**.
Only shuffling L1↔L2 inside CLAUDE.md treats two of the **four carriers in the table below** (resident L1 / reference) as if they were all there is.

**Ask about the carrier first, then about the layer.** The criterion in one sentence: **can the model know it needs this rule before it violates it?**

|  | **Violation is recoverable** | **Violation is unrecoverable** |
|---|---|---|
| **Trigger self-announces** (I know I'm about to do X) | → **Skill** (loaded by trigger words) | → **Hook interceptor** (prose can't stop it, see below) |
| **Trigger doesn't self-announce, but the "moment" is an observable tool event** | → **reference** (consulted in retrospect) | → **Hook injector** (100% deterministic, zero resident cost) |
| **Trigger doesn't self-announce, and there is no observable moment** | → **reference** | → **Resident L1** (the only cell that truly must stay resident) |

**Definitions of the two axes**:
- **Trigger self-announces** = at the moment just before acting, the command / filename / keyword itself says "I'm about to do this" —
  `aliyun ...`, writing a `.tf`, running a packaging step. A skill's description matching can catch this kind.
- **The "moment" is observable** ≠ trigger self-announces. **This is the whole reason the third row exists**:
  "I'm fixing a test" does not announce "I'm about to delete a feature", but `Write`-ing a `.py` file **is a tool event**,
  and a hook can fire at that moment. **A hook can't judge a rule's semantics, but it can see the moment** — so
  the hook only reports the moment and puts the rule in front of the model; the judgment still belongs to the model.
- Only rules for which **not even one mountable tool event can be found** (e.g. "how to communicate with this user", "his view of resources")
  truly must stay resident.

**Two forms of hook**: an **interceptor** exits 2 to block the decidable form; an **injector** exits 0 but outputs
`hookSpecificOutput` on stdout, sending text into the model's context. The injector **decouples determinism from residency** —
a rule can appear 100% of the time with zero resident cost.

**⚠️ Don't treat the injector as a universal substitute**: it exits 0 and **does not block**; the model can read it and violate anyway —
what it buys is "the rule is guaranteed to be present", not "the rule is guaranteed to be obeyed". So: **unrecoverable + decidable form → interceptor**;
**unrecoverable + only semantic judgment possible → injector plus a resident rule sentence, both together** (the injector guarantees presence, the resident sentence guarantees
it appears in the position where it matters most). Attaching one rule to two carriers does not violate SSOT, provided that
**the rule body is written in only one place and the other points to it**.

**New official carrier (checked against the official code.claude.com docs, 2026-08)**: `~/.claude/rules/` (user level) and project-level `.claude/rules/` let you split rules into multiple topic files; a rule with a `paths:` frontmatter **loads only when Claude operates on matching files** — the official on-demand carrier. ⚠️ Boundary: paths triggers on **file reads/writes**, not on Bash commands — proxy / git-style "Bash moment" rules can't use it, while file-type rules (`*.py` / `*.docx` / test files) can. Three more official facts to keep handy: target **<200 lines** per file (official wording: "Longer files consume more context and reduce adherence"); `/doctor` ships a CLAUDE.md trim check (v2.1.206+, usable as an independent second opinion); **block-level HTML comments are stripped before injection** — maintainer notes cost zero tokens. Auto memory's MEMORY.md loads only the first 200 lines / 25KB, so stale entries stuffed into it eat into live quota.

**🚫 Before shrinking a body, verify empirically that "another mechanism really is enforcing it" — inference is forbidden.**
Before shrinking an L1 body into "enforced by X + pointer", construct a real violating command, feed it to X, and see whether it actually blocks:

```bash
# ① The list comes from the "registry", not from a directory (see the two pitfalls below)
python3 - <<'PY' > /tmp/registered-hooks.txt
import json, os
s = json.load(open(os.path.expanduser('~/.claude/settings.json')))
for ev, groups in (s.get('hooks') or {}).items():
    for g in groups:
        for h in g.get('hooks', []):
            print(ev, g.get('matcher', '*'), h.get('command', ''))
PY

# ② Pick one from the list above and fill it in. Use variables rather than <placeholders> — in a shell `<` is the redirect operator,
#    and pasting the whole block gives a baffling redirect error instead of "fill this in here"
# ⚠️ HOOK_CMD must be an **array**: writing it as a string and expanding an unquoted `$HOOK_CMD`
#    gets word-split into "interpreter + path" in bash, but **zsh does not** (the whole string is treated as one command name → exit 127).
#    Measured: the first version of this very block fell into this, the same trap as REFDIRS in Appendix C.
HOOK_CMD=(bash /absolute/path/to/that/hook.sh)      # ← replace with the entry from registered-hooks.txt (note its own interpreter)
BAD_CMD='a real violating command'                  # ← replace with the one you want to probe

# The payload must be complete — missing fields flip the verdict (see the first pitfall below)
# ⚠️ It must be built with json.dumps, **never as a hand-rolled string**: if BAD_CMD contains `"` / `\` / a newline,
#    the hand-rolled result is not valid JSON, a fail-open hook answers 0 → you conclude "nobody enforces this" and delete the rule,
#    when it had been blocking all along. Measured on the same violating command with quotes: hand-rolled → exit 0, json.dumps → exit 2.
#    **And the most typical probe shape, `git commit -m "msg" --no-verify`, carries quotes.**
# ⚠️ The three preflight checks below cannot be skipped. **Every failure mode of this probe points to a "false pass"** —
#    and a false pass is exactly the direction that makes you delete a rule that actually works (three measured cases):
#    ① no python3 → the first stage of the pipe crashes, the hook receives empty stdin → fail-open answers 0 → prints "exit=0"
#    ② only the probe line was pasted, missing the two assignment lines above → prints "exit=0" as well (`set -u` can't save you either,
#       since the unbound variable occurs in the pipeline's first-stage subshell, and the script doesn't die)
#    ③ pasted into a `set -euo pipefail` script, **the hook block (exit 2 = a positive result) kills the script first**,
#       and `echo` is never reached → in a strict host this probe can only ever print the single verdict "passed"
command -v python3 >/dev/null || { echo "Probe unavailable: no python3 (switch machines or install it first)" >&2; exit 9; }
: "${BAD_CMD:?Probe unavailable: BAD_CMD is unset — you probably pasted only the lower half}"
[ "${#HOOK_CMD[@]}" -gt 0 ] || { echo "Probe unavailable: HOOK_CMD is unset" >&2; exit 9; }

# Wrap in if: the condition position of `if` is exempt from set -e, so the positive result "blocked" can still be printed
if BAD_CMD="$BAD_CMD" python3 -c 'import json,os,sys; sys.stdout.write(json.dumps({
  "hook_event_name":"PreToolUse","tool_name":"Bash",
  "tool_input":{"command":os.environ["BAD_CMD"]},
  "cwd":os.getcwd(),"session_id":"probe","transcript_path":"/dev/null"}))' \
  | "${HOOK_CMD[@]}" >/dev/null 2>&1
then ec=0; else ec=$?; fi
echo "exit=$ec   # 2 = blocked (someone enforces this rule), 0 = allowed"
```

**This probe has two pitfalls that can lead you to the opposite conclusion; both were hit in practice:**

- **Missing payload fields → the verdict flips.** Real events also carry `cwd`/`session_id`/`transcript_path`/`hook_event_name`,
  and many hooks read them. Measured on the same `rm -rf important-data`: **without `cwd` → exit 0** (that guard is designed so that
  "relative path + no cwd = can't tell, allow"), **with `cwd` → exit 2**. Probe with a stripped-down payload and you will rule a rule
  that **really is protected** as "nobody enforces it", then go dismantle its body.
- **Enumerating a directory ≠ enumerating the registry, and both directions are wrong.** Measured on one machine: 28 registered, of which **1 lives outside the hooks directory
  and is a `.py`** (running it with `bash` → syntax error → non-2 → recorded as "didn't block" = a **miss**); the directory, conversely, holds a
  `.json` config and a stale `*.sh.bak-*` (mistaken for a hook and run, giving exit 2 → recorded as "someone enforces it" = a **false hit**,
  which then authorizes you to delete the body that was actually doing the work). Besides, project-level `.claude/settings.json` and hooks bundled with plugins
  are not in that directory either, and `matcher` determines that a given hook never fires for this tool at all. **The authoritative source is the `hooks` block of settings.json
  (together with `claude --debug`), not `ls` on a directory.**

(For the full description of the hook event schema / registration / exit semantics, see the `daymade-claude-code:claude-code-hooks` skill.)
**Inferring "this one is covered" from "N hooks are installed" is the most dangerous step** — if X in fact doesn't exist, you
have personally torn down the only defense that was working, and left behind a sentence that makes later readers think protection exists. Measuring is far cheaper than inferring (see
`references/progressive_disclosure_principles.md` Case 18).

### Multi-entry principle (important!)

The same Level 2 resource can have **multiple entry points**, serving different lookup paths:

| Entry | Position | Trigger scenario | User mindset |
|------|------|----------|----------|
| Reference index | Top | Hit an error / problem | "A bug — which doc do I look up?" |
| Must-read before modifying code | Middle | About to change code | "I'm changing X — what should I watch for?" |
| Reference trigger index | End | Locating things in a long conversation | "Which doc was that one we just mentioned?" |

**This is not duplication; it is multiple entry points.** Like a book with a table of contents (by chapter), an index (by keyword), and a quick-reference card (by task).

**Boundary (tension with SSOT, must be held)**: multiple entries are valid **only if** each entry is keyed differently (error index / task index / end-of-file recap) and all merely **point to** the same Level 2 resource, **without copying its body**. If you paste the same rule body into 3 places, that is duplication that violates SSOT (each copy will drift), not multi-entry. One-sentence test: an entry stores "a signpost + trigger condition", not "a copy of the content".

---

## Optimization Workflow

### Step 1: Back up

```bash
cp CLAUDE.md CLAUDE.md.bak.$(date +%Y%m%d_%H%M%S)
```

### Step 2: Classify the content

Three phases. **Measure first, then triage, then layer** — skipping measurement spends your effort on the small stuff; skipping triage faithfully moves noise into Level 2 and turns the reference into a dumping ground.

#### 2.0 Hotspot measurement (before any proposal — the first lesson of performance optimization)

**Quantify first, act later; rank by contribution and hit the largest first.** Proposing fixes that land on the 3% tail while the 70% hotspot sits right next to them untouched is a real failure from this skill's field use, one the user interrupted on the spot (Case 19: a 168KB global CLAUDE.md took up 69% of every session's startup context, yet the executor first served up a plate of extension cleanups — the user's words: "You didn't go after the hotspot first, you went after a pile of tiny, tiny things"). Four measurement steps (`scripts/profile_claude_md.py` produces steps 2/3; step 1 is an in-session command, step 4 is a manual check of each consumer's configuration):

1. **Global share**: use `/context` to see how large this file is within the whole startup context — confirm whether it is the hotspot, or whether another category is
2. **Per-section byte table**: tally bytes/lines per heading and sort descending — **working order = the descending order of this table** (⚠️ a parent section's bytes include all its subsections: compare **within the same level**; skip container sections and go to their largest subsection); before a proposal goes out, ask yourself: is this the current largest contributor? If not, why isn't the largest one first?
3. **Line-length distribution**: giant lines >1KB are the signature of "a rule plus a war story welded into one bullet" (real case: 4.4% of lines carried 35.6% of the bytes)
4. **Consumer limits**: if the file is consumed by other tools (e.g. Codex reading the same file via the `~/.codex/AGENTS.md` symlink), check each one's truncation limit — Codex `project_doc_max_bytes` defaults to 32 KiB, and the **tail beyond it is silently invisible with no error whatsoever** (real case: the limit had been raised to 96 KiB and was enough at the time; after the file grew to 164KB, 41% of the body was invisible to Codex for weeks, and an entire cluster of collaboration rules sat in the blind spot). The fix = raise the limit + slim the file, both together; then wire "file size vs limit" into a SessionStart health-check sentinel — without mechanical force watching that number, it will inevitably fail silently again

⚠️ Two pitfalls in the measuring instrument itself (both hit in practice; the script has built-in workarounds; calibrate on a sample with a known answer first, see Cases 17/19):
- **The heading regex must be code-fence aware** — a `# comment` inside a fence gets taken as a heading, conjuring a large section that doesn't exist (measured: it fabricated a fake 45.9KB section and the whole hotspot ranking was distorted)
- **Do not estimate tokens as chars/4 for CJK files** — dense Chinese text measures ~0.42 token/byte (≈2.4 bytes/token), and chars/4 underestimates by more than 2x; if you have a measured `/context` value, convert using the measured ratio, and always label it "est."

#### 2.1 Signal triage (necessity gate, takes precedence)

For each section, first ask Anthropic's official litmus test: **"If I delete this line, will Claude make a mistake?"**

- **It will make a mistake** → it is signal; go on to 2.2 layering
- **It won't make a mistake**, and it falls into any of the following → it is an **anti-signal**, to be put on the "deletion candidates" list:
  - Can be inferred from code / project structure / filenames (e.g. "this project uses TypeScript")
  - A standard convention of the language / framework (e.g. "follow PEP 8")
  - Self-evident common sense (e.g. "write clean code", "test before committing")
  - Already covered by a separate canonical source (note where the source is)
  - An outdated one-off fix (won't recur)
  - **Must happen deterministically every time** (e.g. "always run lint before committing") → mark "suggest converting to a hook" and do not implement it for the user (prose can't guarantee determinism). **First look up which cell it falls into in the carrier table above**, and write that cell's conclusion into the candidate list — the deliverable is a **recommendation with a carrier verdict**, not writing the hook for the user. ⚠️ **Don't presume the answer is a hook**: this example, "always run lint before committing", is a **self-announcing trigger** (`git commit` announces itself) and **recoverable on violation** (run it after the fact), so the table puts it in the **Skill** cell, not in any kind of hook. "Must happen deterministically every time" only says prose is insufficient; it **does not say a hook is required** — the carrier is decided by the table

**Safety rail (as strict as moving, not to be weakened)**: a deletion candidate ≠ immediate deletion. Each item must be listed in advance + labeled with which category above it belongs to + confirmed with the user. If you can't state the reason, it is not an anti-signal; go back to 2.2 and treat it as signal.

> Boundary with Cases 8/9: 8/9 are about compressing away **real signal** (debug hints, code patterns) while moving = always wrong; this step is about removing **confirmed anti-signal** (inferable / self-evident) = correct. The difference is "whether what you delete is signal", not "whether you delete". See `references/progressive_disclosure_principles.md` Case 10.

#### 2.2 Layered classification

Classify the **signals that passed triage**:

| Question | Yes | No |
|------|----|-----|
| Used frequently? | Level 1 | ↓ |
| Severe consequence if violated? | Level 1 | ↓ |
| Has a code pattern that needs to be copied directly? | Keep the pattern in Level 1 | ↓ |
| Has a clear trigger condition? | Level 2 + trigger condition | ↓ |
| History / reference material? | Level 2 | Consider deleting |

### Step 3: Create Reference files

Naming: `docs/references/{topic}-sop.md`

**Iron rule: move verbatim, never compress**

When moving content to Level 2, you must **preserve the original content in full**. Do not "tidy it up" while moving.

```
✅ Correct: move 100 lines untouched to Level 2 (100 lines → 100 lines in Level 2)
❌ Wrong: "trim" 100 lines down to 60 and move them to Level 2 (100 lines → 60 lines in Level 2, 40 lines vanish)
```

**Why**: compression = deletion in disguise. Content you cut as "unimportant" may be the key clue of some future debug session. The goal of optimization is to **change where information lives** (Level 1 → Level 2), not **whether it exists**.

**How**:
1. Copy the paragraphs to be moved exactly from the original CLAUDE.md
2. Paste them verbatim into the Level 2 file
3. You may add structure in Level 2 (headings, dividers), but **do not cut, rewrite, or merge** the original content
4. If there is genuine redundancy (the same passage appears multiple times in the original), keep one complete copy in Level 2 and note in a comment that it was deduplicated

#### Mechanical procedure for bulk section sinking (script it at ≥3 sections; no hand-moving)

Hand copy-pasting 10 sections is bound to go wrong. Use `scripts/sink_sections.py` (spec-driven; in practice it passed 10 sections / 119KB in one run, with whole-string verification 10/10 and zero loss): **extract the original by exact heading line boundaries (fence-aware) → append verbatim to the target reference (with a dated provenance header, and an intro for new files) → replace with the L1 compressed version bottom-up (so line numbers don't go stale) → verify each section by whole-string substring (grep matches a multi-line original line by line with OR and lets through a move that lost half a section; python `in` whole-string judgment is required) → any verification failure automatically rolls back the source file**. Two hard rules:

- **Refuse to write to a symlink target (including parent directories)**: if any link in the target path is a symlink (the file itself, or a **parent directory** — a file-level `islink` check is silently bypassed by a directory-level symlink, and an independent review actually broke through it), then the "local append" is really editing the repo the link points to (triggering that repo's version bump / commit obligations, and that repo may be public). The script decides by `realpath ≠ abspath` and aborts; to deliberately cross a link (e.g. macOS `/tmp`) use `--allow-symlinked-target` to explicitly allow it; the correct action is to drop a local sibling file + note in the provenance "to be merged with the symlink source later"
- **Extract everything first, replace everything after**: extraction is done in one pass by original line number, and replacement goes bottom-up — interleaving the two makes the line numbers of unprocessed sections drift. The compressed-version snippet **must keep the original start_heading line** (the verifier checks each heading survives; renaming it is a FAIL and rolls back); the heading used as a boundary must be unique in the source file (duplicates abort)

### Step 4: Update Level 1

1. **Add an "information recording principles" section at the top** (after the project overview, before the Reference index)
2. **Add the Reference index** (right after the information recording principles)
3. Replace detailed content with trigger-condition format
4. Keep code patterns and error diagnosis
5. **Add a "must-read before modifying code" table** (indexed by "what you're changing")
6. **Put another copy of the trigger index table at the end**

**⚠️ Hard gate before writing a pointer (in-process verification, the easiest to skip, the biggest pitfall this time)**: before writing each "→ some reference / see X" pointer, **confirm on the spot that the target file really has that content**.
⚠️ **How you verify depends on what you are verifying** (the Step 5.0 table has been measured): to verify only "is this passage there" → pick 3–5 **distinctive strings** and check with `grep -F`;
to verify "**the whole passage was moved over completely**" → **you cannot use grep** — when the original sentence spans multiple lines, `grep -F` ORs by line,
**and a half-lost passage still reports a hit**; you must use python3 whole-string substring judgment. Three outcomes: ① target already has the full content → write the pointer; ② target lacks it / unsure whether complete → first cut the original verbatim into the target (back to Step 3), then write the pointer; ③ **never write a "pointer to a file that doesn't actually have that content"**. A fake pointer is harder to notice than lost content — it makes 5a "file exists" pass, and the reader only discovers it's empty after clicking through. Why: 5a/5b are **after-the-fact** verification, and the moment a fake pointer is written it is already in the file; only an in-process gate can stop it at the source. (Real case: writing "see anti-patterns" while there were 0 hits for the Stripe endpoint there → Case 15.)

### Step 5: Verify (all three must pass to count as done)

#### 5.0 Calibrate the criterion itself first — validators will lie to you, and in both directions

5a/5b below are all built on `grep`/`find`. **A wrong criterion reports its result just as confidently as a right one**,
and what this step produces ("this passage has been sunk", "this pointer is real") will be written into the deliverable as fact.
So: **first run the criterion on a sample whose answer you already know, confirm it really does hit, and only then use it to check what you don't know.** The cost of that one line
turns "I checked" into "I checked with a calibrated criterion".

The forms measured in practice follow. **Note that they fail in different ways** — most are silent false negatives (0 hits read as "content lost"),
but one gives a **false positive** (clearing a lossy move, the most dangerous), and one is a **loud error** (exit 2, which in a script with `2>/dev/null`
is likewise swallowed into "not found"). So when calibrating, **don't only look at whether there's output; look at the exit code**:

| Pitfall | Symptom | Fix |
|---|---|---|
| **Recursive search silently skips symlinks** | As soon as the reference directory contains a single symlink (**very common with skill installs and externalized SSOT**), the whole stretch of content becomes invisible to the validator → "already sunk" is misreported as "not sunk" | **Don't go picking recursive flags — resolve the path to the real file first, then read it**: `readlink -f <path>` to get the real file, or `find -L <dir> -type f -name '*.md'` to enumerate and read each one (neither depends on any implementation; measured identical across three greps + BSD/GNU find). ⚠️ **Recursive flags' symlink semantics differ by implementation, and there is no portable combination** — whichever you pick will burn some readers; for the three-implementation measured matrix see Case 17 ①, whose values are not repeated here (they would drift) |
| **Proxy criterion** (using the existence of A to prove B is done) | Using "does the date anchor appear in the reference" to decide whether something was sunk — but **a date in the reference's section heading** makes the whole passage appear sunk, when not one sub-finding is actually in that section | The criterion must land on **the judged object itself**: pick 3–5 **distinctive strings** (concrete values / commands / proper nouns) from that passage and check each |
| **Line-level metrics overestimate the workload** | "The whole line containing that anchor" includes lots of rule body that **doesn't need moving**, so what you measure is "the total length of lines that contain it" rather than the content itself | Measure by **paragraph**, not by the bytes of lines that contain the keyword |
| **`grep -F` degenerates to "OR by line" on multi-line original sentences** (the only one that gives a **false positive**, the most dangerous) | When verifying a verbatim move whose original sentence spans multiple lines: `grep -F` treats it as **multiple independent patterns**, and a hit on any single line reports success. **Lose half a paragraph in the move and the criterion still reports "still there"** — it issues a certificate of innocence for a lossy move, which is exactly why 5b exists | Save the original sentence to a temp file and use `python3 - <<'PY'` for **whole-string substring judgment** (`required original text in target file contents`) — it demands a contiguous complete match, so dropping a single line gives False. **Must be `python3`**: bare `python` has been removed from stock macOS (since 12.3). ⚠️ Slim Linux images (e.g. `debian:*-slim`) have **neither**; measured, `python3` is ABSENT there too — in such environments install it first, don't assume switching to `python3` will necessarily run |
| **Probe string contains regex metacharacters** (**three** ways to break, and the same character breaks differently in a different position) | Measured (BSD 2.6.0 / GNU 3.11): ① a mid-string `*` (`use * wildcard`) → both **silently** exit 1, looking just like "content lost"; ② a leading `**` (markdown bold — the most common probe shape in CLAUDE.md) → BSD **errors loudly** with exit 2 `repetition-operator operand invalid`, while GNU **hits with exit 0** — the same string, hard error on one side and success on the other; ③ a bracketed date `[2026-07-26]` → exit 2 on both (BSD `invalid character range` / GNU `Invalid range end`). **In a script with `2>/dev/null` an error looks exactly like "not found".** | Always use `grep -F` (fixed string), or the python3 substring judgment. **Don't discard stderr in scripts** — exit 2 (the criterion is broken) and exit 1 (genuinely no hit) must be handled separately |

**⚠️ Don't count "re-wrapping lines" under row 4 above**: re-wrapping lines during a move **is itself a violation of anti-pattern 6, "copy verbatim, change not a word"**,
and the criterion is **right** to judge it a failure, not a false positive. The python3 substring judgment likewise returns False in that case (measured) —
it is not there to excuse re-wrapping, and **no criterion should excuse re-wrapping**.

**Full case study (how criterion pitfalls chain-misled the same executor) → `references/progressive_disclosure_principles.md` Case 17**
(that case covers the first three rows of the table above; rows 4 and 5 come from measurements of the criterion itself done around the same time and have no standalone case).

**The criterion pitfall has a second layer, more hidden than the first**: it is not only the **criterion** that lies to you, the **fix** does too.
A fix that depends on a specific implementation (switching a flag, adding an option) passes verification on your machine and silently fails on another —
and you receive no signal. **Prefer implementation-independent approaches** (resolve the path rather than tweak a recursive flag,
substring judgment rather than line-level matching); if you must use a flag, re-verify it once on the **standard implementation** (`/usr/bin/<tool>`).

> **This item was hit while writing it**, so it is not theoretical. To fix the symlink problem in row 1 of the table above, the author wrote a `find -L` replacement script —
> **completely correct under bash, and under zsh it reported 4 really-existing sections all as "NOT FOUND"**. The cause: `for d in $REFDIRS` relies on word splitting;
> bash has it, **zsh doesn't**, and zsh is the default login shell of modern macOS. After switching to an array `"${ARR[@]}"` both shells gave identical output.
> **Lesson**: "the fix also lies to you" applies not only across *tool implementations* (BSD/GNU) but across ***shells***, locales, and versions.
> So the bar for finalizing is not "I got it running", but "**I got it running in the environment the reader is most likely to use**" —
> for macOS readers, that means at least one run each in bash and zsh.

**Meta-rule**: what these items have in common is not "be careful with grep usage", but that
**whenever there is a layer of proxy between the criterion and the object being judged, things can slip through the gap**.
When writing any verification command, ask yourself: *is what it measures really the thing I want to know?*

#### 5a. Referenced files exist

```bash
# Grab every backtick-quoted .md path in the body (don't hard-code docs/references/ — the user-level layout is
# ~/.claude/references/, and hard-coding it catches none)
# The tail can't be omitted, but **it also can't be written as `|| true`**:
#   · Why it's needed: when there are no pointers at all, grep exits 1. With **both `set -e` and `pipefail` on**
#     (either alone doesn't do it) the whole pipeline is fatal, and the entire block dies before printing anything — yet
#     "0 pointers" is exactly the situation to be reported below. Measured: `set -o pipefail` alone ran through, `set -e` alone ran through,
#     `set -eo pipefail` gave empty output exit 1.
#   · Why it can't be `|| true`: it swallows grep's **exit 2 (criterion broken, e.g. there is no CLAUDE.md in cwd at all)**
#     together with **exit 1 (genuinely 0 hits)**, so it misreports "0 captured + 🚨 pattern didn't match" and still exits 0 —
#     which violates row 5 of table 5.0 in this very file: "exit 2 and exit 1 must be handled separately".
#   · `|| [ $? -eq 1 ]` lets through only exit 1; exit 2 still dies loudly (measured in both shells).
grep -oh '`[^`]*\.md`' CLAUDE.md | tr -d '`' | sort -u > /tmp/pointers.txt || [ $? -eq 1 ]

# ⚠️ Calibrate first: 0 captured ≠ all passed, it means "this pattern didn't match how you wrote it"
n=$(wc -l < /tmp/pointers.txt | tr -d ' ')     # BSD wc pads with spaces; strip them
echo "Captured $n pointers"
# Use if rather than `[ … ] && echo`: the latter makes the whole line rc=1 when n>0.
# ⚠️ Don't say that "interrupts a set -e script" — measured, neither bash nor zsh does
# (POSIX exempts non-final failures in an AND list). What actually causes trouble is it being the **last line**, where it leaks rc=1 as the whole script's exit code.
# Using if is rc-neutral hygiene, not a fix for an "interrupt" bug.
if [ "$n" -eq 0 ]; then
  echo "🚨 0 = pattern didn't match, not 'no problem' — first manually confirm how the body actually writes its references"
fi

while read -r f; do
  # ⚠️ Split into "decidable / undecidable"; don't report everything in prose as a broken link (see the real-corpus measurement below)
  case "$f" in
    *\**|*\?*)   echo "– skipped (glob):      $f"; continue ;;
    *\<*|*\>*)   echo "– skipped (template placeholder):  $f"; continue ;;
    *" "*)       echo "– skipped (contains space, prose): $f"; continue ;;
    */*)         ;;
    *)           echo "– skipped (bare filename, no root): $f"; continue ;;
  esac
  case "$f" in
    /*|\~/*|./*) p="${f/#\~/$HOME}" ;;   # absolute / home / explicit relative → decidable
    *)  # Relative path: decidable only if the first segment exists in cwd. **This can't be omitted** —
        # the naming Step 3 prescribes is `docs/references/{topic}-sop.md` (no ./ prefix),
        # and skipping everything as "unknown root" means 5a checks none of this skill's own prescribed layout
        first="${f%%/*}"
        if [ -d "$first" ]; then p="$f"
        else echo "– skipped (relative, unknown root): $f"; continue; fi ;;
  esac
  [ -e "$p" ] && echo "✓ $f" || echo "✗ MISSING: $f"
done < /tmp/pointers.txt
```

> **Why that calibration step**: the original version hard-coded `docs/references/` in the pattern. Run on the user-level layout this skill itself defines
> (`~/.claude/references/`), it matched 0 → the while loop never entered →
> **zero output, exit 0**, **exactly identical** to the output for "all references exist". Measured: a CLAUDE.md containing a genuinely broken link
> was judged clean by it. This is the very "`0 hits` must be read both ways" from 5.0, which 5a itself failed to do.
>
> **Why split into "decidable / undecidable"**: the first version of this block **was verified only on synthetic fixtures** and was all green.
> Run on a **real corpus** (a 120KB global CLAUDE.md), **10 of the 32 candidates reported "MISSING" were false positives** —
> bare filenames mentioned in prose (`incident-2026-04-18-*.md`), globs (`*/memory/*.md`),
> templates with placeholders (`<config>/…`), and a pair of paths joined by backticks with an arrow between them. By this skill's own rule:
> **mis-flagging healthy input is worse than a miss** — a 31% false-positive rate would train readers to ignore this check.
> After classification: all 21 decidable ones correct, the 11 undecidable ones listed separately for manual confirmation, **0 false positives**.
> And that round **did catch 1 real broken link** (the memory file it pointed to had been moved into a `.memory-archive-*` dot directory,
> with the path's capitalization changed too) — a shape synthetic fixtures can never produce.
>
> This block has been run **under both bash and zsh with byte-identical output**.
> **Why verify across shells**: see the "string + word splitting" trap in Appendix C — the same script
> was all correct in bash and all wrong in zsh, and zsh is the default shell of modern macOS.

#### 5b. Content integrity (most critical)

For each section moved out of the original CLAUDE.md, check one by one:

1. **Get the "pre-change" original file** as the reference. **Prefer the backup from Step 1** —
   `CLAUDE.md.bak.<timestamp>` was made before any edit and never written to afterwards,
   so it naturally satisfies corollary ② "the reference must be outside your write scope", **and doesn't depend on any git**:

   ```bash
   ORIG=$(command ls -1t CLAUDE.md.bak.* 2>/dev/null | tail -1)   # the earliest one = before you started
   echo "Reference: $ORIG"
   ```

   ⚠️ **Don't assume the target is in git.** The most common optimization target is the global `~/.claude/CLAUDE.md`,
   and `~/.claude` is **usually not a git repository at all** (`fatal: not a git repository`) —
   both of this skill's new case studies come from that scenario. The backup method is the **only** viable one there,
   and the git method dies at the first step.

   When the target is indeed in a git repo, the git method can serve as cross-validation, but it has two pitfalls:
   - **Don't use `HEAD`**: if you committed mid-way, HEAD is already inside your write scope,
     which amounts to vouching for yourself. First `git log --oneline -- <file>` to find the ref from **before** this work.
   - **`git show <ref>:CLAUDE.md` resolves from the repo root, not the current directory**. When optimizing
     `packages/x/CLAUDE.md` in a monorepo, it silently returns **the repo-root one** (exit 0, no warning),
     and every 5b verdict afterwards is noise. To get the current directory's copy you must write **`<ref>:./CLAUDE.md`** (measured to differ).
2. **Compare section by section**: for each `##` section of the original file, confirm its content exists in full in one of these places:
   - In the new CLAUDE.md (kept in Level 1)
   - In some Level 2 reference file (moved in full)

   **📖 A helper script for quickly exposing wholly-missing sections is in Appendix C of `references/progressive_disclosure_principles.md`**: trigger scenario — the first screening pass before the section-by-section comparison below (the script doesn't replace manual section-by-section comparison; it only checks that section headings exist).

3. **Flag all differences**:
   - If a passage was shortened in the new file → **the cut portion must be restored**
   - If a passage exists in neither place → **must be restored**
   - The only case where deletion is allowed: **the information already has a separate canonical source** (e.g. `docs/README.md` is already the canonical source for the doc index), and Level 1 has a clear pointer to it

**Do not use "intentional deletion" as a category to cover up information loss.** Every "intentional deletion" must state where the canonical source is. If you can't say, it is not an "intentional deletion" but an "omission".

**Fidelity audit of compressed restatements (required whenever L1 keeps a compressed version)**: what compression most easily loses is not whole paragraphs — it's **qualifiers**. Real case (Case 19): the original "public + 0 stars/forks and the user explicitly authorized" was compressed to "0 stars and explicitly authorized", 6 characters vanished, and the conditions of a gate were literally loosened by half; the same audit also caught a mismatch in the declared scope, "claimed to omit only the war stories, but actually also omitted 4 executable criteria". Two audit actions: ① for each compressed restatement, diff its **operational clauses** (conditions / numeric values / enumerations / hook names / negations) against the original word by word — 5b can catch the loss of a whole paragraph, but only a clause-level diff can catch a "/forks"; ② run an expected-hunks-only check over the whole text — compare against the baseline with difflib, every non-equal hunk must be attributable to a declared change, and anything that can't be attributed is an unplanned difference.

**An independent agent doing 5b is the default action, not "only when compressing heavily"**: self-review by the executor has an "optimism bias" — a tendency to believe that everything it cut has a home. Launch an **independent sub-agent** (**an ordinary subagent, fork forbidden** — a fork inherits your blind spots and merely stamps "reviewed") to do the full section-by-section 5b (reads the original file + the current file + all references, verifies the home of each information point one by one, and returns only a list of "truly lost / pointer inaccurate"). It has none of your sunk cost and can catch what your spot check lets through. Prompt template + batch content-point grep script are in Appendix D of `references/progressive_disclosure_principles.md`.

**Why it was upgraded from "strongly recommended" to default**: in real use of this skill, the executor spot-checked 5 points and "felt good", while an independent agent checking 55 points section by section exposed the real problems. A harder instance (2026-07-26): **Anti-pattern 6's rule was complete, and even the criterion "grep the original sentence, still hits byte-for-byte" was written in the file; the executor read it, agreed with it, believed it was complying, and still deleted a constraint during the rewrite** — and that constraint existed only in the place that was deleted, with no copy in a reference. **This is not a lack of rules; it is that prose rules are naturally ineffective when executed by the very source of the defect** (poka-yoke's control vs warning: a warning depends on vigilance, and vigilance is exactly what completion drive runs over). The only thing that caught it was a second round of independent review by a different person.

**Corollaries (same root, don't do only half)**: ① **Changes made after the review have not been reviewed either** — if you applied the review's conclusions and reproduced each one, write the reason for "no further round" into the **review record**: an `independent-review.md` containing the **reviewer's prompt verbatim** (so later readers can judge whether you asked a leading question), **each finding with its disposition and rationale** (this is the sole dividing line between "legitimate triage" and "discarding the unfavorable ones"), and **what could not be checked**.
   **Where to put it** (don't make readers invent a path): put it in **your own version-controlled private knowledge repo**, at the path `skill-reviews/<optimized object>/independent-review.md`. Three no-go zones: **not in the project repo being optimized** (the record inevitably carries private paths / real names / project details, and that repo may be public or become public); **not in `/tmp` or any scratch directory that gets cleaned** (this is cross-session evidence and must survive a reboot); **especially when optimizing `~/.claude/CLAUDE.md`, remember `~/.claude` is usually not a git repo**, and putting the record there is as good as having no version control. If you don't know which your private knowledge repo is → **ask the user, don't guess**. ② **The reference must be outside your write scope**: using a reference you just modified yourself to prove "the content is still there" amounts to vouching for yourself. Prefer a git ref that predates this work.

#### 5c. Line count is not part of verification

Verification **does not use line count as a pass condition** and does not compute "original X lines vs new Y lines = Z% reduction" — that kind of reconciliation pulls you back into KPI thinking.

There are only three verification criteria:
- Every piece of information has a home (Level 1, Level 2, or a canonical source)
- No signal is lost (anti-signals deleted after confirmation don't count as loss)
- Level 2 references all have trigger conditions

(Note: during the diagnostic phase you may look at line count as a suspicion signal, see the "Iron Rule" at the top; but **in the verification phase** line count is no criterion — the attitude toward line count differs between the two phases, don't mix them up.)

---

## Level 1 Content Classification

### 🔴 Absolutely must not be moved out

| Content type | Reason |
|---------|------|
| **Core commands** | Used frequently |
| **Iron rules / prohibitions** | Severe consequences if violated, must always be visible |
| **Code patterns** | The LLM needs to copy them directly, avoiding re-derivation |
| **Error diagnosis** | The complete symptom → cause → fix flow |
| **Directory map** | Helps the LLM locate files quickly |
| **Trigger index table** | Helps the LLM locate Level 2 in long conversations |

### 🟡 Keep a summary + trigger condition

| Content type | Level 1 | Level 2 |
|---------|---------|---------|
| SOP procedures | Trigger condition + key pitfalls | Complete steps |
| Config examples | The 1-2 most commonly used | Complete configuration |
| API docs | Common method signatures | Complete parameter descriptions |

### 🟢 Can be moved out entirely

| Content type | Reason |
|---------|------|
| Historical decision records | Low-frequency access |
| Performance data | Reference in nature |
| Technical debt lists | Viewed on demand |
| Edge cases | Load when there is a clear trigger condition |

---

## Reference Formats (four kinds)

The four reference formats serve different scenarios; the canonical way to write a "trigger condition" is under `Principle 2` below (it already includes a copyable example).

| Format | Use | Trigger scenario |
|---|---|---|
| Detailed format | Important references in the body | A single reference needs expanding on when to read it |
| Problem-trigger table | Reference index at the top / end | Lookup by "error / problem" |
| Task-trigger table | "Must-read before modifying code" | Lookup by "what you're changing" |
| Inline format | Short references | Mentioned in one sentence in the body |

**📖 The full copyable templates for the four formats are in Appendix B of `references/progressive_disclosure_principles.md`**: trigger scenario — when producing a Reference index / task table / inline / detailed reference.

**Variety principle**: don't use the same format for every reference.

### ⚠️ @import doesn't save context (technical correctness, the easiest trap)

An `@path` import is **fully expanded and loaded at startup** — splitting into `@import`s only improves organization and **does not reduce any context** (the official *memory* doc, verbatim). "I split the content into `@import`s so it's optimized" is a fake optimization.

For the global `~/.claude/CLAUDE.md`, the only levers that genuinely save context are three:

1. **Move non-universal content to the project-level CLAUDE.md** (the global file gets loaded by unrelated projects)
2. Leave a **plain-text pointer** ("Read `references/xxx.md` when needed", **not `@`**) so the model pulls on demand
3. Convert to a **skill** (description resident, body on demand)

References produced by this skill always use backtick paths, and **using `@import` for offloading is forbidden**. See `references/progressive_disclosure_principles.md` Case 11.

---

## Core Principles

### Principle 0: Add an "information recording principles" section (prevents future bloat)

**Problem**: after optimization finishes, the user keeps asking Claude to "record this information in CLAUDE.md", and without rules to guide it, CLAUDE.md bloats again.

**Solution**: inject an "information recording principles" passage at the top of the target CLAUDE.md (after the project overview) — stating that Level 1 records only core commands / iron rules / code patterns / trigger index, Level 2 records detailed SOPs / edge cases / historical decisions, and defining the judgment flow for "when the user asks to record information" (high-frequency → L1, low-frequency → L2; references to L2 must carry a trigger condition).

**📖 The full injectable template is in Appendix A of `references/progressive_disclosure_principles.md`**: trigger scenario — when executing Step 4, updating Level 1; the appendix contains markdown that can be copied wholesale into the target CLAUDE.md.

**Reason**: this rule lets Claude itself know what to record where, achieving "self-constraint" and preventing CLAUDE.md from bloating again in later conversations.

### Principle 1: Put the trigger index table at the beginning and the end

**Reason**: LLM attention follows a U-shaped distribution — strong at the beginning and end, weak in the middle.

| Position | Role |
|------|------|
| **Beginning** | Builds global awareness at conversation start: "which Level 2 files are available" |
| **End** | Recap-reminds once the conversation grows long: "which Level 2 should I read now" |

**📖 Full examples of writing the top/bottom index tables are in Case 4 of `references/progressive_disclosure_principles.md`**: trigger scenario — when deciding where to put the trigger index table and in what format.

### Principle 2: References must have trigger conditions

**Wrong**: `See native-modules-sop.md`

**Right**:
```markdown
**📖 When to read `native-modules-sop.md`**:
- You hit an `ERR_DLOPEN_FAILED` error
- You need to add a new native module

> Contains: ABI mechanism, lazy-loading pattern, manual fix commands
```

**Reason**: without a trigger condition, the LLM doesn't know when to go read it.

### Principle 3: Code patterns must stay in Level 1

**Wrong**: move the code example to Level 2 and write only "use the lazy-loading pattern" in Level 1.

**Right**: Level 1 keeps the complete copyable code:
```javascript
// ✅ Correct: lazy loading, load only when needed
let _Database = null;
function getDatabase() {
  if (!_Database) {
    _Database = require("better-sqlite3");
  }
  return _Database;
}
```

**Reason**: the LLM needs to copy code directly; once it's moved out, every time it has to re-derive it or read Level 2.

### Principle 4: Use three-state priority; don't "mark everything an iron rule"

**Problem**: marking every rule "iron rule / HIGHEST / global" = no priority at all. The model can't triage, attention is spread thin, and the most critical irreversible rules get drowned out instead. Instruction following has a ceiling of roughly 150–200 items, and going far beyond it degrades everything.

**A second mechanism, more hidden than attention dilution: instructions interfere with each other.** When a context piles up instructions for 20 workflows,
they conflict with one another ("always output JSON" collides with a customer-facing workflow where JSON is completely wrong).
**The model doesn't raise an error; it just quietly makes worse decisions.** So "one more rule can't hurt" is wrong —
each additional rule raises the probability of conflicting with an existing one, and this degradation has **no error signal**;
all you see is "it seems a bit dumber lately". This is also why layering doesn't merely save tokens:
moving instructions the current task doesn't need out of the context itself reduces sources of interference.

**Diagnostic signal**: the same file contains two rules that give opposite advice in some scenario,
and no rule says "which to follow in which case" — that is not two rules, it is an unresolved conflict.

> **Provenance**: this phenomenon has names in the literature — **context pollution** (redundant / conflicting information distorts reasoning)
> and **context confusion** (the model can't tell instructions, data, and structural markers apart, especially when the system instructions **contradict themselves**).
> It is two sides of the same root cause as Anthropic's "limited attention budget → find the smallest high-signal token set"
> (see `references/progressive_disclosure_principles.md` §Research backing).

**Solution** (the most effective structure per GitHub's 2500-repo empirical study): when outputting Level 1 rules use three states instead of "iron rule" across the board:

| Marker | Meaning | Example |
|------|------|----|
| ✅ | Always do this | ✅ Run the test suite before committing |
| ⚠️ | Stop and ask first / be cautious | ⚠️ Confirm the migration script before changing the schema |
| 🚫 | Never | 🚫 Never commit secrets |

**Position is priority** (Lost-in-the-Middle, TACL 2024): LLM attention is U-shaped, so put the highest-risk irreversible rules at the **beginning or end** of the file, not buried in the middle. Rules where "violation causes irreversible harm" should be a minority (5–7); demote the rest to ordinary rules — scarcity is what makes signal.

### Principle 5: Every retained rule carries a one-line Why

**Problem**: a rule without its reason gets ignored once the scenario changes (Builder.io empirical). Rules with a Why generalize across scenarios.

**Solution**: every iron rule / prohibition retained in Level 1 is followed by a `Why:` line stating the concrete bad thing that happens on violation.

**Wrong**: `🚫 No fallback default values`

**Right**: `🚫 No fallback default values. Why: a || 'sk-xxx' fallback silently reverts to a plaintext key when .env is missing, and the quota was used up by a public-repo scanner within 48h.`

> ⚠️ Hard boundary when restating a rule: if the original sentence is embedded in a case-study mixed paragraph, Principles 4/5 must not rewrite the original sentence directly — see Anti-pattern 6 (move the whole paragraph verbatim to L2 first, Case 14).

---

## Anti-pattern Warnings

### ⚠️ Anti-pattern 1: Over-trimming driven by line count

**Case**: to "reduce line count", code patterns, diagnostic flows, and directory maps were moved out

**Result**:
- Lost code patterns, so the LLM re-derives them every time
- Lost diagnostic flows, so on an error it doesn't know where to look
- Lost the directory map, so finding files is less efficient

**Right**: keep everything used frequently. The criterion for optimization is whether information is maintained redundantly and whether it is irrelevant to the current task, not "the file is too long".

### ⚠️ Anti-pattern 2: References without trigger conditions

**Case**: `See xxx.md`

**Problem**: the LLM doesn't know when to load it; it either ignores it or reads it every time.

**Right**: trigger condition + content summary.

### ⚠️ Anti-pattern 3: Moving out code patterns

**Case**: moving commonly used code examples to Level 2

**Problem**: the LLM has to read Level 2 every time it writes code, adding latency and token cost.

**Right**: keep frequently used code patterns in Level 1.

### ⚠️ Anti-pattern 4: Deleting instead of moving

**Case**: deleting "unimportant" sections

**Problem**: information is lost, and there is nowhere to look it up when needed in the future.

**Right**: move it to Level 2, keeping the trigger condition.

### ⚠️ Anti-pattern 5: Using line count as a KPI

**Case**: the optimization plan says "trimmed from 2000 lines to 500 lines, a 75% reduction"

**Problem**: treating line count as the success metric drives wrong decisions — cutting useful information just to hit the number.

**Right**: evaluate the optimization by information quality — is there duplicated information? Has the maintenance burden dropped? Can the LLM find what it needs faster?

### ⚠️ Anti-pattern 6: Compressing while moving (deletion in disguise)

**Rule**: moving is moving, and trimming is trimming. They are two independent operations, **do not perform them at the same time**.

- When moving content to Level 2, you must **copy verbatim, changing not a word**
- If you find redundancy that needs trimming: do it as a **separate follow-up step**, list each item to delete and the reason, and ask the user to confirm
- "Since I'm editing anyway, let me trim a bit while I'm at it" is the most hidden kind of deletion — it wears the coat of "optimization" while doing the work of "deleting"
- **Hard boundary for mixed paragraphs (rule sentence + case study/narrative)**: Principles 4/5 and Anti-pattern 8 want to restate rules as ✅/🚫 + Why, but mixed paragraphs conflict with this anti-pattern — **the whole paragraph must first be moved verbatim to L2** (the rule sentence's original wording unchanged by a single word); the L1 restatement is a **derived copy that coexists with the L2 original, not a replacement for it**. Criterion: after optimization, the **byte-for-byte text** of the original rule sentence still exists in full in the L2 verbatim block.
  ⚠️ **Don't verify this criterion with grep** (Step 5.0 table row 4, measured): when the original sentence spans multiple lines, `grep -F` splits it into multiple patterns and ORs by line,
  **and a half-lost paragraph still reports a hit**. Use whole-string substring judgment:
  save the original sentence to a temp file, `python3 -c "print(open('orig').read() in open('target').read())"`, requiring a contiguous complete match.
  Principles 4/5 govern *how L1 presents* things, and do not authorize destroying the original sentence of a signal

> Full case analysis in `references/progressive_disclosure_principles.md` Case 8 and Case 14

### ⚠️ Anti-pattern 7: Using "intentional deletion" to cover up information loss

**Rule**: any "deletion" must be an **up-front decision** (with user confirmation), not an **after-the-fact classification** (discovering something is missing and then inventing a reason).

- For each item planned for deletion, you must state where its canonical source is
- If you can't point to a canonical source → it is not "intentional deletion", it is "information loss" and must be restored
- Grading the lost content by "severity" (high/low risk) is making excuses for your own mistake. The right attitude: any loss is a bug, fix it

> Full case analysis in `references/progressive_disclosure_principles.md` Case 9

### ⚠️ Anti-pattern 8: Pure negative rules (no alternative given)

**Case**: `🚫 Don't use X` — with no mention of what to use instead.

**Problem**: a pure negative paralyzes the agent — it knows it can't take this path but doesn't know which to take, so it either gets stuck or tries randomly (both Shankar and GitHub's 2500-repo study confirm this empirically).

**Right**: every `🚫` must be paired with a `✅ Use Y instead`.

```
🚫 Don't use a global mutable singleton to store request state
✅ Use explicit parameter passing or a request-scoped context instead
```

When you meet an isolated prohibition during optimization, add the positive alternative before keeping it; a prohibition for which no alternative can be supplied means the rule itself hasn't been thought through.

> ⚠️ But if the prohibition's original sentence is embedded in a case-study mixed paragraph, first move the whole paragraph verbatim to L2 per Anti-pattern 6, then restate it as a derived copy in L1 — do not rewrite the original sentence (Case 14).

### ⚠️ Anti-pattern 9: Fake pointers (pointing to content that doesn't exist)

**Case**: after moving a passage out, writing "see `X.md`", but `X.md` doesn't actually have that passage — the pointer points at nothing.

**Problem**: harder to notice than outright losing content. `5a` "file exists" passes (`X.md` really does exist), but the content isn't there; the reader finds out only after clicking through, and by then there is no way to know what the original said. In essence it is Anti-pattern 6 (compressing while moving) + Anti-pattern 7 (covering up loss) combined: the content was cut + a compliant-looking pointer covers it up.

**Right**: before writing a pointer, verify on the spot that the target really has the content (Step 4 hard gate; **to verify "is it there" use `grep -F` on distinctive strings; to verify "the whole passage is complete" you must use python3 substring judgment — grep gives false positives, see the Step 5.0 table**). A pointer to the wrong file (content is in A but you wrote "see B") is the same class of problem, fixed by correcting it to where the content actually is, not by deleting the pointer.

> Full case analysis in `references/progressive_disclosure_principles.md` Case 15

---

## Information Volume Check

### ✅ The right amount of information

| Check item | Pass criterion |
|--------|---------|
| Daily commands | No need to read Level 2 |
| Common errors | Have a complete diagnostic flow |
| Writing code | Have copyable patterns |
| A specific problem | Know which Level 2 to read |
| Trigger index | At the end of the document, in table form |

### ❌ Signs of too little

- The LLM keeps asking the same questions
- The LLM re-derives code patterns every time
- The user has to keep repeating rules

### ❌ Signs of too much

- Large low-frequency detailed procedures in Level 1
- **Exactly identical content** in multiple places (note: multi-entry pointing to the same resource ≠ duplication)
- Edge cases mixed in with common cases

---

## Project-level vs User-level

| Dimension | User-level | Project-level |
|------|--------|--------|
| Location | `~/.claude/CLAUDE.md` | `project/CLAUDE.md` |
| References | `~/.claude/references/` | `docs/references/` |
| Scope of information | Personal preferences, global rules | Project architecture, team conventions |

### Hard check: scope misplacement (ruled by the official hierarchy docs)

The user-level `~/.claude/CLAUDE.md` is loaded by **all projects**, and **may contain only universally applicable** things. During optimization, run a scope check on every section:

| Content trait | Belongs in | Consequence of not doing so |
|---|---|---|
| Project names / deploy targets / per-project paths / project credentials | **Project level**, never global | Unrelated projects get polluted; nobody maintains it per project → paths/state rot (typical staleness) |
| Personal preferences, cross-project behavior rules | User level | — |
| Team conventions, project architecture | Project level (into VCS) | — |

Add one item to the workflow: **during Step 2.1 triage, project-specific content in a user-level file = automatically judged "move to project level"**, not move to Level 2, and certainly not fix the paths in place. See `references/progressive_disclosure_principles.md` Case 13.

---

## Canary Detection (optional, for long-term maintenance)

> Source: single-source from the HN community ("Mr Tinkleberry"); the methodology holds up and costs very little — use it as a diagnostic, not a guarantee.

After optimization, to know when CLAUDE.md will once again bloat to the point where "rules start being ignored" — plant a **harmless named instruction** in the file (e.g. "when mentioning temporary variables, name them `tinkle_tmp`"). Watch in day-to-day conversation: Claude still obeys = the file is still within the compliance threshold; Claude starts ignoring this one = the file has crossed the threshold and should be re-triaged. Cheaper and more objective than judging by feel whether "it's too long".

---

## Quick Checklist

After optimization, **check each item one by one** (may not be skipped):

### Information integrity (most important)
- [ ] **Every section of the original file has a home** — in the new Level 1, Level 2, or a clear canonical source
- [ ] **Level 2 file content is fully identical to the original** — not "trimmed" during the move
- [ ] **No signal was silently deleted** — each deletion is an anti-signal with user confirmation / a canonical source (deleting anti-signals is legitimate, see Step 2.1)
- [ ] **Line count was not treated as an achievement/KPI/reason for moving/reporting metric** (diagnostic observations are exempt, see "Iron Rule")
- [ ] **Every "→ reference" pointer was verified to have the content in its target**, and **with the right tool**: to verify "is it there" = `grep -F` on distinctive strings; to verify "the whole passage moved over" = python3 whole-string substring judgment (grep gives false positives on multi-line originals) (no fake pointers / inaccurate pointers, Step 4 hard gate; Anti-pattern 9; Step 5.0 table)
- [ ] **Ran the independent-agent 5b audit** (a default action, not "only when compressing heavily"; no fork; Step 5b)
- [ ] **If anything was changed after the review**: either write the reasoning into the review record, or dispatch another round (Step 5b corollary ①)

### Structural quality
- [ ] "Information recording principles" is at the start of the document (prevents future bloat)
- [ ] Reference index is at the start of the document (Entry 1: look here when you hit a problem)
- [ ] Core command table is complete
- [ ] Iron rules / prohibitions have code examples
- [ ] Common errors have a complete diagnostic flow (symptom → cause → fix)
- [ ] Code patterns are directly copyable
- [ ] Directory map (feature → file)
- [ ] "Must-read before modifying code" table (Entry 2: indexed by "what you're changing")
- [ ] Reference trigger index is at the end of the document (Entry 3: recap after a long conversation)
- [ ] Every Level 2 reference has a trigger condition
- [ ] All referenced files exist
- [ ] Signal triage has been executed: anti-signals have a deletion-candidate list + user confirmation (Step 2.1)
- [ ] Every iron rule / prohibition carries a one-line `Why:` (Principle 5)
- [ ] Priority uses the ✅/⚠️/🚫 three states, not "iron rule" across the board (Principle 4)
- [ ] Every 🚫 is paired with a ✅ alternative (Anti-pattern 8)
- [ ] Project-specific content was not left in the user-level file (scope hard check)
- [ ] References do not use `@import` for offloading (@import doesn't save context)

Skipped / not checked: I translated from the text as given and did not verify any commands, script behavior, or the referenced `references/` and `scripts/` files. Chinese phrases embedded in the description (e.g. 精简, 瘦身, 先打热点) were rendered in English only, with no original kept in parentheses; Chinese-language trigger words in the frontmatter that real users might type are therefore no longer present, which may weaken skill matching for Chinese-speaking users.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [daymade/claude-code-skills](https://github.com/daymade/claude-code-skills) (commit `af064841b5b2`), licensed under **MIT**. The original licence text is in `LICENSES/daymade__claude-code-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
