# Skill Development Methodology

A complete methodology that combines Anthropic's official best practices, the skill-creator workflow, community experience and hard-won lessons from real use.

## Contents

- Phase 1 Solve the problem by hand first · Phase 2 Parallel research · Phase 3 Validate with real data (3.1 Completeness / 3.2 Record failures / 3.3 Isolated reproduction + disproof + authoritative source)
- Phase 4 Writing additions (4.1 What it cannot do / 4.2 What has failed / 4.3 Security / 4.4 Console example / 4.5 Script robustness / 4.6 Routing the three kinds of asset)
- Phase 5 Test and iterate (5.0 Risk tiering / 5.1 Delete competing old skills / 5.2 Quantified comparison / 5.3 grep assertion misjudgments / 5.4 Baseline reveals factual errors / 5.5 Zero increment / 5.6 Two completeness gates)
- Phase 6 Counter Review (6.1 Add reviewers by failure axis / 6.2 Final gate / 6.3 Common findings / 6.4 Filtering findings / 6.5 Layered verification)
- Phase 7 & 8 Description + Packaging · Phase 9 Case library (Cases 1-16) · Sources

This document covers only what is **not** covered in SKILL.md. Processes that SKILL.md already describes in detail (the 8-channel Prior Art table, the decision matrix, Inline vs Fork, the test case format, the description optimization loop, and so on) are not repeated here. Refer to the matching SKILL.md sections directly.

## Phase 1: Solve the problem by hand first, don't build a skill straight away

The "Capture Intent" section of SKILL.md covers the 4 intent-gathering questions and the skill type classification. This section adds a prerequisite step that people tend to overlook:

**Do not start by writing the skill.** First solve the user's problem the normal way with Claude Code, and build up experience as you go: which approaches work, which fail, and what the final working solution is. If you have not failed yourself, you cannot write a skill that keeps others from failing.

Many skills are born from "turn what we just did into a skill." First extract the verified patterns from the conversation history (already mentioned in the third paragraph of SKILL.md "Capture Intent"), and only then start planning the skill structure.

## Phase 2: Use an Agent Team for parallel research

The "Prior Art Research" section of SKILL.md covers the 8 search channels, the clone-and-verify checklist, and the Adopt/Extend/Build decision matrix. This section adds a **parallel research pattern** that SKILL.md does not mention:

When you hit an uncertain technical approach, don't try options one after another (too slow), and don't guess from experience (too risky). Launch 3+ research agents at the same time, each responsible for one line of investigation:

| Agent | Responsibility | Search scope |
|-------|----------------|--------------|
| Tool research | Find existing mature tools | GitHub stars, npm/PyPI, community skill registries |
| API research | Find usable API endpoints | Official docs, reverse engineering, mobile APIs |
| Constraint research | Understand technical limits | Anti-scraping mechanisms, auth requirements, platform restrictions |

Each agent must verify independently (read the source, confirm the API is reachable, check the date of the latest commit). Reading the README alone is not enough.

**Example**: While building a data export skill, 3 agents ran in parallel for 5-20 minutes and found, respectively: a key tool was broken in its current version (605 stars but a fix PR was still pending), an undocumented mobile API (the only workable approach), and the target platform had upgraded to PoW (proof-of-work) anti-scraping, which broke all HTTP scraping. Without parallel research, getting this information would have taken 3+ hours of serial trial and error.

## Phase 3: Validate the prototype with real data

The Tier 3 full evaluation flow in SKILL.md covers "run the baseline first → build the eval → iterate." This section adds two validation principles that do not depend on the evaluation tier:

### 3.1 Data completeness validation

"It runs without errors" ≠ "it exported all items correctly". You must:
- Compare the total the API reports with the number of rows actually exported
- Check field formats (ratings, dates, encodings match expectations)
- Test with data of different sizes (0 items, 100 items, 1000+ items)

**Common silent bugs**:
- Pagination logic: some pages return fewer items than requested (for example, 48 returned for a request of 50), which gets mistaken for the last page and ends the loop early. Fix: check `total`, not `page_size`
- Data conversion: the API returns `{value: 2, max: 5}` meaning 2 out of 5 stars, but the code treats it as `max: 10` and produces 1 star. Fix: read the `max` field to determine the scale

### 3.2 Record failures

Record in detail the method, failure mode and root cause of every failed approach. These become the content of the "Do NOT attempt" section of the skill, which is the most distinctive value a skill offers: it stops future agents from retracing the same detours.

Structure for a failure record:

| Approach | Result | Root cause |
|----------|--------|------------|
| Name of the approach | Concrete failure (HTTP status code, error message) | Architecture-level analysis of the cause |

### 3.3 Isolated reproduction + disproof + going to the authoritative source

"Runs without errors" ≠ "fixed", and also ≠ "verified". Three reinforcements:

**Isolated reproduction**: After locating a bug, build a minimal, throwaway, isolated environment that reproduces exactly that fault, then confirm the fix makes it disappear. That is what verifying a fix means (not "I changed the code and it looks right"). Example: suppose you suspect a skill creates a new backup directory endlessly when "no installed content exists". Set up an empty environment and run it twice, then confirm the second run no longer creates a new one. The old logic does; after the fix it doesn't. The bug is confirmed and the fix is proven.

**Disproof**: Before declaring a root cause, ask yourself "what evidence would make me drop this hypothesis immediately?" and then go looking for it. N sources "confirming" a hypothesis ≠ the hypothesis being true; a single piece of "disconfirming" evidence is what actually pins down the root cause. Example: we once assumed "unifying on one canonical path would satisfy every scenario". One experiment refuted it outright, which forced out the real root cause.

**Go to the authoritative source, don't guess how a dependency behaves**: When a tool or dependency behaves strangely, don't guess its implementation from the docs or intuition. Get evidence from the source: read the source code, run `strings` on or decompile the binary, read its validator. Example: running `strings` on a 225MB compiled binary revealed that its validation logic uses `path.resolve()` (which does not resolve symlinks) rather than `realpath()`. That single fact both refuted the path assumption above and pointed to the correct design. (The same dump is both "disproof" and "going to the authoritative source"; they are two sides of one thing.)

## Phase 4: Additional skill writing principles

The "Skill Writing Guide" in SKILL.md already covers frontmatter, progressive disclosure, bundled resources, naming conventions and so on. This section adds content-level principles that SKILL.md does not mention:

**For knowledge skills (those whose body is mostly facts about an external system: API endpoints, parameters, fields, platform behavior), read [knowledge-skill-grounding.md](knowledge-skill-grounding.md) first**: the authority ladder (actual observation > machine-readable spec > running code > official docs > memory), labeling the bounds of evidence, smoke-testing doc examples before release, grepping the whole directory when a fact changes, declaring the audience environment, a Windows compatibility checklist, and a menu of review angles. For an abstract case where source-grounding was not done, see Case 9 in Phase 9.

### 4.1 State clearly what the skill cannot do

This keeps agents from attempting impossible operations. For example:
- "Cannot export reviews (long-form reviews) — different API endpoint, not implemented"
- "Cannot filter by single category — exports all 4 types together"

### 4.2 State clearly what has failed

Keep a summary of failed approaches in SKILL.md or in references (see Phase 3.2 for details), together with an explicit "Do NOT attempt" warning. This is more effective than positive instructions: after an agent sees the failure record of 7 approaches, it won't try an 8th similar one.

### 4.3 Security notes

If a script contains an API key, an HMAC secret or other credentials, you must explain where they come from and why they are safe. For example: "These are the app's public credentials extracted from the APK, shared by all users. No personal credentials are used."

### 4.4 Console output example

Show the complete console output of one successful run. This lets the agent know what a "correct run" looks like and makes verification easier (the self-verification in SKILL.md Phase 5).

### 4.5 Script robustness

Beyond basic error handling, here are omissions that keep getting hit in practice.

**Error handling / input:**
- Catching only HTTPError and missing URLError / socket.timeout / JSONDecodeError
- Unbounded pagination loops (when the API misbehaves) — you need a max-page safety valve
- Newlines / carriage returns in CSV — `csvEscape` must handle `\r`
- The user's input is a full URL rather than an ID — the script should extract it automatically

**State / concurrency / data safety (especially important for skills that handle local state files or may run as multiple concurrent instances):**
- **Fail fast, never overwrite an authoritative file with incomplete data**: When an authoritative input cannot be read (corrupted / truncated / odd encoding), report an error and exit rather than silently skipping it and then overwriting the original file with "the result minus that input", which amounts to deleting the user's data. Either the value exists and is correct, or you raise an error; there is no middle ground.
- **Atomic writes**: Write shared / state files with "write a temp file + `os.replace()`" rather than a direct `open(path,"w")`. When two instances run concurrently, a non-atomic write lets a reader see a half-written or empty file.
- **Don't make the idempotency check too strict**: If the criterion for "already processed" depends on an unstable signal (such as whether an optional subdirectory exists), it will misjudge "processed" as "not processed", so the heavy work is redone on every run. This once created a new backup directory on every startup, growing without bound. Choose a stable marker that is always present.
- **Narrow the scope of the operation**: When you only need to handle one target, don't rebuild all targets in full every time (it wastes work and widens the surface for concurrent write conflicts). Give the script an "only process X" parameter.
- **Clean up dangling references**: When a source disappears (for example, a marketplace is removed), proactively clear the dangling symlinks / dead references that point to it. Otherwise they linger in every copy and trigger later errors.

**Packaging pitfalls:**
- **A single-file `uv run --script` (PEP-723 inline dependencies) cannot be modularized midway**: it is import-coupled. Splitting a 2600+ line single-file script into a package breaks every test and triggers well over a hundred rounds of back-and-forth (create directory / rename / delete / `git stash` conflicts / even a background refactor failed), and in the end it could only be reverted. When the script grows: either change the dependency model from the start (build a real package plus pyproject), or keep it as a single file with a navigation comment block that indexes the line numbers of each section. **Don't split it midway.**

### 4.6 Routing the three kinds of asset: knowledge goes to references, code that gets rewritten goes to scripts, patterns from approved artifacts go to principles

When distilling a skill from a conversation or a real-world session, take stock of **three kinds of asset**. They belong in different places:

- **Knowledge** (endpoints, parameters, pitfalls, decision rules) → pointers in SKILL.md or `references/`
- **Code the session had no choice but to write** (helper scripts, injected snippets, renderers, templates) → candidates for `scripts/`: this session wrote it once, and every future invocation would have to rewrite it
- **Patterns recurring across user-approved artifacts** (style / structure / language conventions shared by ≥3 approved samples) → the **principles layer** (decision rules in a principles reference); the samples themselves go only into the corpus as an index and calibration material

A distillation that extracts only knowledge produces a skill that "explains everything yet makes every future session rewrite the same helpers". The root cause is that the framework has only a knowledge→references channel and no code→scripts channel. The test (ask yourself at wrap-up): *What code did this conversation write that every future invocation would necessarily rewrite?* Parameterize it, sanitize it, put it into `scripts/`, and turn the docs into a pointer. **Scripts handle execution; docs handle understanding.**

The third channel has a symmetric failure mode (Case 15): only **registering** approved samples in the corpus (name × path × component list) without changing any decision rule in the skill. **Registering ≠ distilling.** The test is the same in shape: *Among these approved artifacts, which patterns should be followed in every future generation but still live only in the samples?* Extract them quantitatively, generalize them into rules backed by evidence, and write them into the principles layer. **The corpus handles calibration material; the principles handle what to do next time.** For the complete operating sequence, see `workflows/artifact-corpus-distillation/workflow.md`.

## Phase 5: Test and iterate additions

The validation-depth routing in SKILL.md is the single source of truth (SSOT) for choosing a tier. The full A/B testing, assertions, scoring and viewer run only at Tier 3. This section explains why the tiering exists and adds practical lessons from the full evaluation path.

### 5.0 Evaluation depth is determined by the failure surface, not by "the skill was changed"

The cost of a full paired eval is not just tokens. It brings in N sets of prompt design, 2N execution samples, a grader, aggregation and a viewer, and each layer has its own surface for misjudgment. Run it only when those extra observations can change your next action. Otherwise you are using process scale as a substitute for discriminating power.

Ask three questions before tiering:

1. **How can this change fail?** A pure typo or formatting fix that doesn't change behavior, or a factual correction in docs/config that a direct authoritative source can settle, goes to Tier 1. A local fix to an implementation file goes to Tier 1 only if "it restores an explicit existing contract" and "deterministic regression coverage exercises the fixed behavior" both hold; you cannot use the factual-correction path as a loophole for it. A single-rule clarification goes to Tier 2 whenever it changes agent behavior and cannot be settled deterministically. Any new skill, any added or substantively changed capability, anything that broadly changes agent behavior or trigger routing, and anything that requires comparing subjective output quality across several prompt categories enters Tier 3. Subjective judgment alone does not escalate a narrow change, coverable by 1-2 named samples, to Tier 3.
2. **Is there an independent judge that can decide it directly?** If CLI help, a real API response, a schema validator or a narrow test can settle it, having several agents restate the same evidence adds no information.
3. **What are the external consequences of failure?** Changes that write to external systems, destroy state, or spread to a large number of users escalate. "The tool happens to be available", "the workspace already exists" and "that's how it has always been run" are not reasons to escalate.

A real failure: a single-paragraph factual correction to an existing skill already had three layers of direct evidence (GUI, config and runtime), yet the executor followed the old main loop and launched 6 agents, with-skill plus baseline for 3 cases. The user stopped it on the spot and pointed out it wasn't worth it. The problem was not the case design; the process treated Tier 3 as the default for every edit. From then on, SKILL.md's routing governs: pick the lowest falsifiable tier first. When the user stops a heavy evaluation, abort the paired eval, baseline, grader, aggregation and viewer immediately, and don't argue back with "the process requires it". But stopping execution does not change the original classification: Tier 3 is still recorded as Tier 3, its heavy evidence is marked as waived by the user or not completed, and lower-tier evidence cannot pose as having passed it. If a rule, contract or number has changed substantively, the single fresh-context reviewer required by discipline #5 stays, and safety gates are likewise not cancelled by "stopping the eval".

### 5.1 Delete competing old skills

If an old version of the skill exists in the system (with conflicting keywords), the eval agent will be hijacked by the old skill and the test results will be completely invalid. You must delete the old skill before testing.

**Signal**: the eval agent used a script or method different from what you expected → check whether an old skill with the same name or in the same domain was loaded.

### 5.2 Quantified iteration comparison

SKILL.md mentions timing.json and the benchmark but does not say which metrics to track. Recommended:

| Metric | Why it matters |
|--------|----------------|
| Data completeness (actual/expected) | Core correctness |
| Execution time | User experience |
| Token consumption | Cost |
| Number of tool calls | How efficiently the skill guides the agent; fewer calls means clearer instructions |
| Error count | Must be 0 |

**Comparison example**: after one iteration of a skill, tool calls dropped from 31 to 8 (a 74% reduction) and tokens from 72K to 41K (a 43% reduction), showing that the skill's instructions meant the agent no longer had to feel its way around.

### 5.3 Objective grep assertions misjudge; the benchmark is a signal, not a conclusion

Scoring with grep/script-based objective assertions is convenient, but **grep assertions misjudge in both directions**: a word with the same form but a different meaning **falsely matches** (a term means A in with-skill and B in baseline, and grep counts both as hits), and a difference in wording **misses** (the skill says the same thing in different words and is judged a miss). So the benchmark's pass rate is a **signal, not a conclusion**.

- The real quality difference is often **not in the assertion counts**: in one case, with-skill gave "verified current information" while baseline gave "outdated information that would cause failure". Both can hit the same assertions, so the benchmark shows a tie even though one is right and one is wrong.
- **After you get the benchmark, you must spot-check what several assertions actually matched** to confirm grep judged correctly. Don't draw the conclusion "the skill is X% better" directly from the pass rate.
- War story: a skill's eval showed 90% vs 72%. A spot check found that grep treated the baseline's **old channel identifier** as the skill's **new identifier** (false match) and treated "available balance" as different from "available quota" (miss). The decisive difference (giving the correct information vs giving old information that would be refunded) was something grep could not catch at all.

### 5.4 The baseline is not just a control group — it can reveal factual errors in the skill

When the baseline (without-skill) runs the same prompt, if it **uses a method that with-skill did not, or discovers something the skill claims does not exist**, that is not "the baseline got lucky". It is a **signal of a latent factual error in the skill**, and you must verify it first-hand and fix the skill.

- **Negative assertions** hard-coded in the skill ("X is not in the API", "Y can only be done manually") are the most likely to be this kind of error. You didn't find it at the time, so you wrote it down as "doesn't exist".
- War story: a finance skill's iron rule said "credit card data is not in the API; it has to be exported manually from the web". In the eval, the baseline agent found a `/credit` endpoint on its own. A first-hand curl confirmed it → the iron rule was wrong → it became "credit cards are at `/credit`, pulled automatically by script", cutting half of the manual work from the skill.
- **This is one of the highest-value outputs of an eval**: not "proving the skill is good" but "catching errors in the skill that you hadn't noticed".

### 5.5 Honestly accept cases where the skill's increment is zero

In not every case does the skill crush the baseline. For **general engineering abilities** that a strong baseline agent already has (passing a date range, finding all data sources, reconciling), the skill's increment may be ≈0. For publicly searchable **mechanism knowledge**, the baseline can fill the gap too.

- **This is not a skill failure.** It honestly tells you **where the skill's real value is concentrated**: in encoding **unique knowledge / private SOPs** (things that can't be searched and that the baseline can't get), not in "helping the agent do what it already can".
- Use this to decide what the skill should **keep or strengthen** (unique knowledge) and which general abilities **need not be belabored in the skill**.
- Don't inflate the benchmark to justify the skill's existence. An honest "the skill didn't help in these cases, and was decisive in this one" is far more useful than "90% across the board".

### 5.6 Rewriting an existing skill: completeness is a before-and-after pair of gates, not a remedy after the user asks

SKILL.md Step 4 now holds the SSOT for the executable flow and the disposition enumeration. This section explains why tools can only **list candidates** and cannot make semantic judgments for you.

The earlier rule put the completeness review late in iteration, or only when the user asked "did anything get lost?", and it only looked back at the source conversation without comparing against the old skill bundle. As a result, a large visual-QA skill refactor, though more clearly structured, with stronger scripts and a fuller eval, squashed several old runtime contracts: a fixed projection canvas, a logged-in state with no role/tenant, chart units/source/time range, truthfulness of runtime status copy, and so on. The most misleading one still existed in the trigger eval, but the eval is not packaged by default: the test knew about the capability, and the runtime skill no longer did.

So every edit to an **existing** skill has two independent baselines:

- **Old bundle baseline**: the capabilities and interfaces that already exist in the old SKILL.md, references, scripts, assets, workflows and evals;
- **This change's intent baseline**: what the user explicitly asked for, the source conversation and the new evidence determine this change should add, migrate or explicitly retire.

The first gate saves the old bundle before the first edit. For non-Git / dirty sources, use `audit_skill_regression.py snapshot` to produce a copy with a provenance manifest; for Git sources, rebuild it from an explicit ref. Copying a directory arbitrarily and then calling it the old baseline doesn't count. The second gate uses `audit_skill_regression.py compare --baseline-origin ...` to first verify the snapshot manifest or Git commit tree, then generate exact-removal candidates and give each one a disposition. Shortening the text, splitting out references or unifying terminology is not authorization to delete. Only when the user explicitly asks to retire something can an old capability be closed out with a traceable approval.

After validation passes, the tool writes a `.skill-regression-reviewed` content-hash receipt. It does not enter the distribution package and does not count toward its own hash. The receipt is invalidated the moment the content changes, but even while the receipt is still valid it is only a change hint, not independent clearance: `package_skill.py` re-verifies the full review every time for a skill that already exists at Git HEAD. This way, committing to make the working tree clean, hand-writing a marker, or computing only the current tree hash cannot skip the old-capability audit.

**Do not use fuzzy similarity to wave things through automatically.** "Check permission-denied" and "verify with a genuinely role-less account that a logged-in user without permission does not see a privileged shell" are related in wording but are not equivalent contracts. The tool automatically proves only these: content moved verbatim to a runtime-reachable location, a CLI flag still present, or a file renamed verbatim. Moving something into an eval/tests/orphan reference not referenced directly or recursively from SKILL.md still counts as lost. Everything else needs human judgment, with the current file, line number and a locatable `contains` short quotation. When a script or asset changes as a whole file, it also needs a named semantic review; a file fingerprint can only prove which current file it is, not that the old behavior is still there. A runtime candidate cannot be retired with a single `not_reusable`, and moving something out to a boundary also requires user approval. Like counter-review findings, candidate results are risk hypotheses, not a command to "restore everything".

A new skill has no old bundle and does not trigger the migration gate. When Git cannot prove it is new, you must pass `--new-skill` explicitly; don't quietly guess from "the directory isn't in Git". Even for a new skill, when distilling from a source conversation you still need to look back at the source material at wrap-up. grep can only surface candidates: wrong keywords produce false gap reports, and the same word with a different meaning produces false "retained" judgments, so you must re-check the semantics.

## Phase 6: Counter Review — add independent perspectives by failure axis

This extends the independent-review discipline in SKILL.md. One fresh-context reviewer is the default when a rule, contract or number changes substantively. Multiple reviewers are used only for additional, orthogonal failure axes, and not fanned out automatically just because "this is a skill".

### 6.1 Only Tier 3 expands to multiple perspectives; each extra one must correspond to a new failure axis

Tier 1 relies on deterministic judges. Tier 2 usually needs only the single fresh-context reviewer from discipline #5. Tier 3 alone selects the necessary perspectives from the table below. Don't read the table as a fixed "3+1 agent" package: if two reviewers both just ask "is it self-consistent?", they are the same axis billed twice.

| Reviewer | Perspective | Focus |
|----------|-------------|-------|
| Skill quality | Benchmark against Anthropic best practices | Description quality, conciseness, progressive disclosure, actionability, error prevention, examples, terminology consistency |
| Code robustness | Senior engineer hunting bugs | Error handling, security, cross-platform, edge cases, dependencies, idempotency |
| User perspective | First-time user experience | First-run success rate, input tolerance, output expectations, privacy concerns, failure recovery |
| Old-capability fidelity (when modifying an existing skill) | old bundle vs edited bundle | Trigger scope, runtime contracts, commands/flags, edge cases, whether resources and evals were migrated, explicitly retired or wrongly deleted |

### 6.2 Final Gate after fixes

**Findings are hypotheses, not conclusions. Triage them one by one; don't blindly "fix all Critical/HIGH".** First run each Critical/HIGH through the 6.4 filter: fix the ones confirmed to be real, and record the ones judged fictional or over-defensive along with why you are not fixing them. When modifying an existing skill, you must still complete the mechanical fidelity audit against the immutable baseline; it cannot be replaced by the single-version judgment that "the new version looks more concise". When an independent review finding leads to a substantive change in a rule, contract or number, have a different fresh-context reviewer re-review it. Only when Tier 3 uses a multi-reviewer scoring gate must the affected axes meet the threshold again after the fix.

### 6.3 Common finding patterns

From practical experience, the kinds of problems reviewers often find:
- **Duplicate content between SKILL.md and references** (it happens every time, including in this document itself)
- **Missing exception types** (catching only HTTPError and missing URLError/socket.timeout)
- **Substring false matches** (`content.includes(url)` makes `/1234/` match `/12345/`)
- **Docstring inconsistent with actual behavior** (it says "4.5 → 5" but the actual behavior is "4.5 → 4")
- **Misleading comments** (a comment says "save immediately after each category is written" but the code writes only at the end)
- **Time-sensitive data** (test results for a specific date, version numbers — stale next week)

### 6.4 Findings are hypotheses, not conclusions (filtering discipline)

The value of counter-review is not to "list all risks" but to surface risks you hadn't thought of that are real. Agents are good at finding risks and bad at weighing them: they list every point that could theoretically go wrong, without distinguishing trigger probability, fix cost, or whether it would really occur in a real scenario. So every agent finding (whether positive "this is a bug" or negative "this is useless / should be deleted") is a **hypothesis**. It must be filtered before you act. Don't hand it to the user as is, and don't change everything outright either.

Run each one through four questions:

1. **Probability** — will this really happen? (a real scenario / an edge case / pure fiction)
2. **Cost** — what is the cost of fixing versus not fixing?
3. **Realistic scenario** — in this skill's real usage, would it trigger?
4. **Verifiability** — can a 5-minute command / script confirm or refute it? If so, go verify it instead of stopping at words.

Then grade: ✅ real problem (real + low cost → fix directly; real + high cost → tell the user the tradeoff) / ⚠️ partly right (state the boundary, then decide) / ❌ rejected (fictional, over-defensive, or a by-design choice treated as a bug). **The most dangerous kind**: an agent argues with full force, within the single framework you gave it, that "X should be deleted / has no value", and its conclusion holds only within that framework. Before deleting, confirm X is not in some audience's must-have list. If X is some audience's must-have, an agent's one-dimensional negation is not a reason to delete it.

When reporting to the user, classify by ✅ / ⚠️ / ❌. Don't dump M findings from N agents on the user and make them pick.

**The filtering discipline also applies to your own scoring scripts/grep, not just sub-agent findings**: the grep assertions, scoring scripts and benchmarks you write are also **tools**, and they also misjudge (false matches on same word with different meaning, misses on differing wording). Don't blindly trust your own script's output. After the benchmark numbers come out, spot-check the actual matched content to calibrate (see Phase 5.3). The discipline that "agent findings are hypotheses" holds equally for "my own tool output" (in one eval the grep assertions misjudged in both directions and scored a decisive difference as a tie; only spot-checking the content corrected it).

### 6.5 Layers of verification complement each other, but you don't buy them all every time

Adversarial counter-review catches engineering robustness and skill quality, but it is not the only layer. The three layers below each catch different problems and each has its own independent blind spot:

| Layer | What it catches | Independent blind spot |
|-------|-----------------|------------------------|
| **Adversarial review** (this Phase, internal multi-perspective agents) | Engineering robustness, skill quality, UX | Same-model multiple perspectives, so it **can't catch shared blind spots** |
| **External review** (a **different model**, such as Codex) | The **shared blind spots** of you and your review agents, especially collisions with the user's own iron rules (such as NO FALLBACK) | Depends on that tool being available |
| **Eval** (with/without-skill baseline) | **Factual errors** in the skill (revealed by the baseline, see 5.4) + the distribution of real value (see 5.5) | Objective assertions have water in them (see 5.3) |

Tier 3 can combine all three layers because its failure surface can pay for the cost. Tier 1/2 pick only the layer that can settle this particular change. War story: for one high-risk skill, adversarial review caught engineering robustness, external review caught a NO FALLBACK violation, and the eval caught the factual error that "the data is actually in the API". This shows the three layers have **complementary capabilities**; it does not show that every typo needs all three layers.

## Phase 7 & 8: Description Optimization + Packaging

SKILL.md fully covers the description optimization loop (20 eval queries, 60/40 train/test split, 5 iterations) and the packaging flow (prerequisites, security scan, marketplace.json). No additions.

## Phase 9: Case library of real incidents (the accident behind each rule)

Several line-level rules in SKILL.md come from the real incidents below. The rules themselves are in SKILL.md; only condensed war stories are kept here. Consult them when you wonder whether a rule is worth following and want to know what skipping it cost.

### Case 1: YAML frontmatter diverges across parsers (2026-06)

A PDF skill's description was an unquoted YAML plain scalar whose value contained `**Scope: markdown → PDF only.**`. Claude Code's lenient parser worked fine for months, but codex's strict parser failed outright with `invalid YAML: mapping values are not allowed`, so the same file behaved differently across runtimes. A more insidious finding of the same kind: another skill's description contained ` #`, which **raised no error at all**, and the description was silently truncated (985 characters cut to roughly a third), losing all the trigger keywords while every scan stayed green. After finding one instance, grepping the whole repo turned up 3 affected skills. Repo-wide fix: standardize descriptions on the block scalar `>` style and gate them through strict PyYAML parsing (62/62 passed).

→ Corresponding rule: SKILL.md Step 4 "Validate immediately after every SKILL.md edit" + the block scalar convention

### Case 2: Redaction follows the destination, not the content (2026-06)

When distilling a debugging skill from a real production incident report, the private repo's incident report and the public skill bundle were redacted together. This violated the private repo's audit transparency principle (the real hostnames/paths/timestamps in an incident report are exactly what gives it audit value), and it took three rounds of rework to restore files one by one. Two more pitfalls along the way: in the first round the placeholder encoded the very real domain being hidden into the placeholder name itself (in the form `<real-project-name-domain>`, so the replacement hid nothing), and the batch replacement script had no file allowlist and mistakenly modified the project's CLAUDE.md, which had to be restored from git.

→ Corresponding rule: SKILL.md Step 5 "Scope the pass by destination" + the two rules on placeholder naming and allowlists

### Case 3: A suite migration with zero loss of the user's dictionary (2026-05)

A transcription-correction skill was migrated from a standalone directory into a suite (the install path and the invocation name changed at the same time). What the user cared about most was whether their accumulated correction dictionary would be lost. The answer: zero risk. The dictionary's SSOT lives under `~/.<skill-name>/` and carries its own `.bak` backup, and all script paths are computed from `Path.home()`, fully decoupled from the install location. In the same incident: marketplace double registration (a standalone entry and the suite skills array coexisting) left two invocation names side by side and confused users; after the standalone entries were bulk-deleted, 19 plugin errors were reported. Claude Code has **no** mechanism that "automatically cleans up local installs when an entry is deleted", so dangling installs (16 entries × multiple profiles ≈ 900MB of cache) affected all external users, and the only recourse was the migration guidance in the CHANGELOG.

→ Corresponding rule: SKILL.md Scripts "User-mutable data lives outside the bundle" + the Step 8 breaking change paragraph + namespaced cross-skill references

### Case 4: History mining blows up the context (2026-06)

The task "optimize the skill based on all conversation history" was done directly in a main context that was already nearly full. When the delegation was issued, the tool_use input streamed out as an empty object (InputValidationError: required parameter missing), and the next request exceeded the token limit and crashed by **17 tokens**, wrecking the whole session. On retry, two parallel subagents each parsed the history line by line with python, truncated each field during extraction and returned only a condensed list of lessons, so the main context received only conclusions. It succeeded in one pass and the extraction quality was higher (every lesson came with an evidence pointer).

→ Corresponding rule: the past-transcripts delegation paragraph in SKILL.md Capture Intent

### Case 5: 64 review agents, and only part of it was worth changing (2026-06)

A root-cause fix was handed to a workflow-backed code review: 64 agents → 61 verified findings → 15 distinct after convergence. Under the old wording of 6.2, "fix all Critical/HIGH", all of it would have been copied wholesale. After running each through the 6.4 filter, it was handled by grade rather than changed wholesale. Most were real problems (fixed directly). One was **rejected**: the agent treated a by-design "unified collection" as a bug, but that judgment held only within the single framework of "this should be independent per instance", which was exactly not the design intent. Another was downgraded to a known limitation (already assessed proactively earlier and out of scope for now). Independent corroboration from another session in the same period: 4 review agents sat idle for half a day before returning, and about half of their findings turned out to be wrong when verified (a claimed bug measured out as correct). Conclusion: the output of counter-review is a "list of risk hypotheses", not a "to-do list".

→ Corresponding rule: Phase 6.4 "Findings are hypotheses, not conclusions" + the 6.2 triage rewrite

### Case 6: Leave a trace of negative judgments too — don't make a classification skill re-judge (2026-06)

A skill that classifies inputs into different destinations discarded inputs judged "belongs to no target (none)" outright, leaving no trace. Consequence: next time, in a different scenario or when re-running the same batch, those none inputs were fetched again, classified again and judged again, burning API calls and time. The fix: have a "judged no" also write a lightweight record (with the verdict and its basis), so next time it hits directly and skips re-judging.

**General principle**: in any **classification / filtering / judging** skill, **negative judgments (judged "irrelevant", "skip", "failed") must leave a trace just like positive ones**. A negative judgment without a trace is lost information, and it will certainly be re-judged next time. This is how "failure is also data" shows up in a skill's **runtime state** (Phase 3.2 is about recording failed approaches at development time; this one is about recording every negative judgment at runtime). Add an isolation dimension too (a domain/project label), so that "judged no in scenario A" does not pollute scenario B, and the "judged no" result can be safely reused across scenarios.

→ Corresponding rule: no existing rule; this case is the principle

### Case 7: Even with all the rules in place, it still happened — real names mixed into examples (2026-06)

While optimizing a skill in a PUBLIC repo, the real names (CJK) of a project the author had just worked on got casually written into an example `--add` command and the examples for dictionary rules, putting private information straight into open source. The irony is that the repo's privacy rules **already said**: "real CJK names in examples must also be redacted, gitleaks does not cover CJK, rely on an AI semantic read-through". The rules were complete, but when writing examples the author did not run the "examples" through the gate as sensitive content.

**Lessons**: ① **Examples are a privacy blind spot.** People instinctively take "the real data I just handled" as the most convenient example, and real data is exactly the private information. Before writing any example (a command, a dictionary rule, a war story), ask "is this name/path/project real or a placeholder?" ② **Complete rules ≠ enforced rules.** Relying purely on "remember to do the AI read-through" lets things slip. What truly backstops it is an **automatic deny-list** (add the rare personal names of active private projects to the pre-commit CJK fallback scan, so it is forcibly blocked when committing to a PUBLIC repo), independent of memory. ③ General secret scanners are useless against CJK real names (no secret signature, low entropy). Only a deny-list plus AI semantic review can prevent it.

→ Corresponding rule: all examples in SKILL.md use placeholders/fictional names; the prohibited list under "Privacy and Path Guidelines" in the claude-code-skills CLAUDE.md; the git-pii-guard `lib.sh` deny-list

### Case 8: Building a finance skill with skill-creator; the eval forced out a factual error in the skill (2026-07)

I ran the full skill-creator flow once (create → 3-perspective adversarial review → Codex review → formal eval → re-examination from scratch), and it exposed that skill-creator's eval/validation portion is **too optimistic**: by default it assumes "once you have a benchmark you know the quality". The reality:

- The benchmark 90% vs 72% **had water in it**: grep assertions falsely matched (the baseline's old channel identifier was counted as the new one) and missed ("available balance" ≠ "available quota"). The real quality difference (giving the correct information vs giving old information that would be refunded) could not be caught by grep → **Phase 5.3**
- **The baseline revealed a factual error in the skill**: the baseline agent found a `/credit` endpoint, overturning the skill's iron rule "credit cards are not in the API". After first-hand verification it was fixed, which cut half of the manual work from the skill → **Phase 5.4**
- **An honest distribution of increments**: on reconciliation / mechanism cases the strong baseline did well on its own (small increment), and only the "unique knowledge" case (a bank identifier that can't be searched) was decisive → **Phase 5.5**
- **The three verification layers complemented each other on this Tier 3 new skill**: adversarial review caught engineering robustness, Codex caught "collision with the user's own iron rule" (the NO FALLBACK fallback), and the eval caught the factual error. This is combined evidence for a high failure surface, and should not be extrapolated into a fixed package for every skill edit
- During the re-examination from scratch, **I did not blindly trust my own grep** (half of the initial gaps were just keywords that didn't line up) → **Phase 5.6 + extension of 6.4**

→ Corresponding rule: Phase 5.3 / 5.4 / 5.5 / 5.6 + 6.4 "the filtering discipline also applies to your own scoring scripts" + 6.5 "layers of verification complement each other"

### Case 9: A knowledge skill without source-grounding (project fingerprints removed)

A knowledge skill about an external system was transcribed from memory and passed a surface review, but a full evidence audit found multiple contract assertions that contradicted actual observation, the machine-readable spec and running code. The general conclusions from the postmortem:

- **Reconcile every contract item one by one**: paths, methods, parameters, fields and input bounds can't be proven by one another from the same memory.
- **Doc examples must be smoke-tested**: the first real execution can catch contract errors that static review missed.
- **When a fact changes, grep the whole skill**: script docstrings, `--help` and code comments drift just like Markdown.
- **"Verified" must carry a boundary**: an observation on one endpoint, version or branch cannot automatically be extrapolated to the whole family.
- **A diff-only review can't see pre-existing errors**: a knowledge skill needs at least one full contract audit before release.
- **A validator must be falsified with a known-bad sample**: a green mark does not mean the scan logic really covers the target files.
- **Accept against the target audience**: it running on the author's machine does not mean it runs on a clean machine, a different shell or a different operating system.

→ Corresponding rule: [knowledge-skill-grounding.md](knowledge-skill-grounding.md) in full (authority ladder / evidence bounds / example smoke tests / grep the whole directory / audience declaration / Windows checklist / review menu / validator self-falsification) + `scripts/selftest_validators.py`

### Case 10: Real-data happy path tested, yet control-flow / cross-context bugs were still missed (2026-07)

I ran what I thought was a thorough validation on a newly written Codex session parser: real sessions ran through every CLI mode (list / query / session / all-projects / default extraction), empty / garbage / minimal / all-None boundary inputs didn't crash, and the key functions had unit tests. Then I merged. A workflow-backed adversarial review (fan-out finders + independent verifiers) caught 2 bugs that **I had introduced myself** and that none of the above tests touched:

- **Control flow / unreachable branch**: I added an `in_progress` branch to the end-reason classification, placed before `error_cascade`. But a cascade also ends with tool_output/patch, so `error_cascade` became dead code that could never fire. Happy-path inputs never reach "the branch that was changed so it can no longer be hit", so it couldn't be tested.
- **Cross-context**: `get_git_state` ran in the calling directory, not in the cwd of the resumed session. The real-data tests all ran under the same cwd and never fed in the cross-context combination of "resume project B's session from project A", so that path was never exercised.

**Lesson**: **real-data happy-path coverage ≠ code-path coverage.** However "thorough" the happy-path testing is (real data + all modes + boundaries), what survives is exactly the paths your inputs never walked: a branch made unreachable by a change, a cross-context combination you didn't feed. These are essentially the **complement** of the happy path, and running "a few more sets of real data" won't catch them. Only an adversarial pass that **deliberately constructs failing inputs / reasons about branch reachability** can fill them in. This new parser is Tier 3: **your own happy-path tests cannot replace the adversarial failure axis it needs.** The findings from the same adversarial pass were still filtered under 6.4: 2 were rejected (one false "regression" and one deliberate design difference mistaken for a duplicate). Both positive and negative findings need first-hand verification.

→ Corresponding rule: Phase 6.5 "layers of verification complement each other" + 6.4 "findings are hypotheses"; an extension of Phase 3 "runs without errors ≠ verified" to control-flow coverage

### Case 11: Completeness of a corpus-distilled skill rests on an independent audit, not the author's self-review (2026-07)

I distilled a taste/methodology SSOT skill from a large private corpus. The author (the same model) **declared "the content is complete" twice, and both times new omissions showed up in the next round**: first 12 were added after self-checking, then 4 more, and it still didn't feel settled. Finally an **independent subagent** (fresh context, reading the entire source corpus plus the current skill, adversarially listing what's missing) caught **15 real omissions** in one go, including a load-bearing operational mechanism: the skill repeatedly asks to "pass reference screenshots" but never says how to pass them. General conclusions:

- **Compression means loss, and self-review uses the same compressing ruler**: the author's "complete" judgment and the cause of the omissions are the same model with the same blind spot. Self-checks (including your own grep) systematically let gaps of the same type through.
- **Modifying an existing skill has a regression gate (`audit_skill_regression`), but building from a large corpus has no corresponding completeness gate.** This is a hole in the methodology.
- **The fix is an independent perspective**: dispatch a subagent that does not share the author's context. Feed it all the primary sources and the finished skill, and ask it to "assume it's incomplete, check against the source item by item, find what's missing, cite sources, and grade by load-bearing weight". It steps outside the author's blind spot. And "omissions" differ from "AI flavor": completeness has an objective anchor (is it in the source or not), which suits a subagent, unlike AI flavor, which has to be judged by a human ear (this does not conflict with "don't use sub-agents to test AI flavor").

→ Corresponding rule: corpus-distilled / conversation-mining skills must pass an **independent completeness audit** before release (a subagent reads the full sources plus the finished skill and adversarially lists gaps). It shares a root with "don't blindly trust your own grep" (Case 8) and discipline #4 "preserve before compress"; those two govern editing a skill, and this one governs building one from a corpus.

### Case 12: The description optimization loop can produce "degenerate-empty" results; validate the harness with a known positive first (2026-07)

I ran the description-trigger optimization loop (`run_loop`) for 5 rounds, and **every round showed recall=0% / precision=100% / identical scores to the digit**, yet the script still picked a "best_description" (which was just the original description from round 1). I almost applied it as "optimized and verified". The truth:

- **precision=100% is a null value from zero predictions**: not a single positive triggered (recall=0), so the denominator is zero and the number is meaningless. Identical scores every round = the harness never actually distinguished between descriptions.
- **The harness was broken, not the description**: the root cause was that triggering was being hijacked by an installed competitor (see Case 13), which the harness couldn't reflect → the output was all noise.
- **The general iron rule "run a known-good baseline on the harness before validating new functionality" applies here**: before you trust the optimizer's "best", feed it one query that **definitely should trigger** and see whether recall is >0. If recall=0 or the rounds all score the same, stop and don't apply any "best".

→ Corresponding rule (upgraded from prose to code enforcement in 2026-08, see Case 20): `run_loop.py` now detects this signal in iteration 1 itself and aborts automatically, no longer relying on the executor remembering to run a known-good baseline by hand. The caveat in the SKILL.md Description Optimization section to "check again after the output" remains, as a second layer for persistent weak-signal cases the guard cannot cover (every round non-zero but consistently near zero).

### Case 13: Triggering competes with the "installed skill population"; prose doesn't necessarily win; decide by competitor ownership (2026-07)

The new skill's content was excellent and it was active, but **its automatic triggering couldn't win on a real machine**: three real queries were each hijacked by a different third-party skill (an infographic skill, a CLI delegation skill and a data visualization skill). Changing the description 4 times and naming a SUPERSEDES explicitly did not turn it around. General conclusions:

- **The Coexistence section only talks about overlap with "deliberate fork/hardened versions" and misses the more common kind**: a new skill competes for the same trigger slot with a pile of already-installed skills in the same domain, and silently loses.
- **Probe early; don't wait until delivery to find out**: right after building it, probe with a few real queries via `claude -p`. Does it really win? And **name** who it loses to (different queries may lose to different competitors).
- **Prose failing to win a crowded slot is the norm** (i.e. "prose is advice, structure is enforcement"). The escalation ladder: rename → description tiebreaker → manual invocation → SessionStart routing hook (structural enforcement, but it changes global config and needs the user's explicit consent).
- **The decision rule depends on who owns the competitor**: if the competitor is third-party → accept manual invocation / install a routing hook; if the competitor is something you wrote yourself → merge/converge into one, and don't keep two competing for the trigger.

→ Corresponding rule: Coexistence & Precedence gets a small subsection, "trigger competition with the installed skill population": probe early + name the competitor + prose may not win + ownership-based decision + the routing hook needs consent.

### Case 14: Proxy traps in trigger verification — calling the Skill tool ≠ the knowledge being used; hooks interfere with probes (2026-07)

I hand-wrote a trigger probe to check whether "the new skill gets invoked", and the probe **exited early on seeing the first Skill call**. An unrelated skill injected by a UserPromptSubmit hook triggered first, and the probe wrongly reported "not triggered". Only after changing it to "collect all Skill calls for the whole turn" did I get the true conclusion. One level deeper:

- **Hooks inject skills before the model chooses**: an early-exit probe treats the first skill injected by a hook as "the model's choice" and misjudges it. You have to collect the whole turn.
- **Calling the Skill tool is only a proxy metric**: what you actually need to verify is "whether the skill's knowledge made it into the output / whether the output is correct", not "whether that tool was called". Sometimes the model didn't call Skill explicitly but has already read the content into context.
- **Your own verification probe also becomes a hidden variable** (same as Case 8 "don't blindly trust your own scoring script"). A bug in the probe lets you keep tuning on a wrong conclusion.

→ Corresponding rule: add a caveat to the Description Optimization / triggering section: when verifying triggers with `claude -p`, collect all skill calls for the whole turn (to guard against hook-injection interference); a Skill call is a proxy, and the real signal is the output reflecting the skill's content.

### Case 15: Registering ≠ distilling — after adding 8 approved samples, the user pointed out "you can't just add examples" (2026-07, project fingerprints removed)

The user pasted 13 HTML pages he had approved into a report-page generation skill (project fingerprints removed) and said "you work out what I actually want". In round one, the 8 new samples were **registered** in the corpus (register × path × component list, +17 component entries). The regression audit was all green and the version was bumped as usual, so it looked finished. The user cut in with one sentence: "**You can't just add examples. You have to extract what my real preferences are, and put that into the Skill.**" In retrospect, registering changes no decision on the skill's next run, and a corpus row has only a little passive value if paired with a trigger of "read the nearest register samples before starting". Round two was the real distillation: a script extracted, across all 13 pages, the CSS variables / fonts / dimensions / interaction counts / title copy layer → generalized them layer by layer (cognition / language / structure / visual semantics / quantitative parameters / interaction / honesty) → wrote them into the decision-rule layer of the principles file. The quantification also **corrected an existing principle**: "the skin changes with the register" was too broad. Across the 13 report pages the base was always the warm-paper family without exception, and only the accent hue truly varied with the audience. "One accent, used sparingly" turned out, when measured, to be a four-color semantic system of red, gold, green and blue. A subsequent independent completeness audit (discipline #5) caught another 7 blind spots of the same type, including a systematic correction to the rule written that very round (a decision page's title must stop at the question, otherwise it pre-answers for the person making the call).

→ Corresponding rule: the "Distill User Preferences from an Approved-Artifact Corpus" routing paragraph in SKILL.md + `workflows/artifact-corpus-distillation/workflow.md`; the third channel in §4.6 (the registering ≠ distilling test).

### Case 16: Multiple concurrent sessions editing the same skill repo — Write rejected, HEAD moved twice within an hour (2026-07, project fingerprints removed)

While optimizing the same report-page skill, a sibling session was working in the same repo. ① I had just taken the pre-edit snapshot and was about to write the corpus file when Write was rejected (file has been modified since read): the other session had just committed a wrap-up commit changing the same section of the same file. ② Halfway through, after I rebuilt the baseline, HEAD moved again because the sibling session committed a different skill. Three lessons: **a working-tree snapshot used as a baseline goes stale under concurrency by nature.** When the repo is clean, use `git archive <sha>` + `--baseline-origin git-ref:<sha>`. **A rejected Write is not a signal to retry**: first run `git show <new commit> --stat` to see what the other side changed, merge their intent into your own version, then write (in that case the other side's closing sentence matched the intent of this round's rewrite, so I absorbed it directly). **Check HEAD before committing**: if it moved, re-run compare against the new ref. Verify will reject a stale review anyway, so catching it yourself saves a round. This also settled the version cadence: when several consecutive rounds in the same session change the same skill, converge them into one bump, unless an intermediate state has already been consumed.

→ Corresponding rule: the five rules of "Concurrent sessions on the same skill repo" in SKILL.md.

### Case 17: A component shelf — correct interactions are turned into components on the spot, and "citation means embedding" gave rise to lightbox-gallery (2026-07, project fingerprints removed)

While reviewing a decision report page, the user corrected a jump-style reference "see X →": "You make me jump back and forth... **this kind of thing is absolutely forbidden.** If you need to cite something, put it right here so I can see the image directly." After fixing the page (the evidence thumbnail embedded in the decision card plus an in-place overlay for enlarging), the user went one level deeper: "I don't want you rewriting it every time... the interaction forms should be settled, reusable, compounding components that represent a consistent style of how my Agent and I interact." In the same session it landed at three levels: ① the page fix; ② the correction's **original wording** was written back into the skill's principles file, and the falsified old contract sentence was fixed (the old text taught exactly the goto anchor jump that had just been banned, and adding only a new rule without changing the old dogma guarantees a recurrence); ③ the fixed image overlay was extracted into the lightbox-gallery component on the components shelf under that skill's `assets/`, plus an interaction-components registry reference (contract + source page + approval date; **only approved items are collected**). The component's behavior is frozen and its skin adjustable: BEGIN/END verbatim embed block, ← → looping, ESC to close, in-place overlay, n·N counter, grouping. It was shelved only after being verified with injected automated click tests (open / count / switch / go back / close / grouping / loop edges all green). Three lessons: ① the real cost of hand-rolled interactions is **drift**: key bindings and close behavior differ slightly each time, and interaction consistency is itself part of the product experience; ② write the correction back **in the same session, at both layers** (artifact layer and skill layer), and check whether the skill's old text teaches the anti-pattern that was just banned; ③ the component shelf follows the same discipline as the approved-sample corpus. It is an instance, on the interaction dimension, of "taste in executable form", and a second channel of deposit (fragments embedded in the output) alongside the Scripts check (code the skill executes).

→ Corresponding rule: SKILL.md Step 4 "Component-shelf check" + "Improving the skill" item 5 (write back the original wording).

### Case 18: An independent review was wholly defeated because "the reference had been edited by the author" — a controlled experiment where three agents each saw or missed it (2026-07, project fingerprints removed)

The author spent two consecutive days fixing a multi-file deliverable. On the second day he dispatched three fresh-context agents to review from three angles: scenario walk-through / numeric timeline / change-regression reading the git diff. The third agent accurately caught "a clause overturns an existing record that has a date and a decision-maker", but **completely failed to mention a second overturning of the same type, a few clauses away**.

Looking back, the only difference between the two is this: the original decision record for the first one was untouched by the author; for the second, the author **had himself changed the record the day before to "this approach is withdrawn"**, with the reason "it conflicts with the current clause", and that conflict was exactly what he created by editing the clause. So the deliverable and the spec the reviewer read were already mutually consistent. It reported consistency, and that "consistency" carried no information.

This was a natural controlled experiment: **the same reviewers, the same audit, the same class of defect, one visible and one invisible, and the only variable was whether the author had written the evidence used as the criterion.**

Two generalizable conclusions:

1. **Independence has two sides.** The existing discipline only guaranteed the reviewer's **context** independence (no fork). The second side is that the **evidence it checks against** must also lie outside the author's writes in this change. A fork inherits the author's blind spots, and a fresh agent reading "records the author just edited" inherits the author's **conclusion**.
2. **Three agents covered three content domains but only one failure axis** ("is it internally consistent?"). The missing axis was "is it faithful to what was already decided?". Consistency and fidelity are orthogonal, and a perfectly self-consistent deliverable can be entirely unfaithful.

→ Corresponding rule: SKILL.md standing discipline #5 restructured: "independence has two sides" (context + the evidence it checks against), "enumerate failure axes, not content domains", and the requirement to leave behind an `independent-review.md` artifact. The full protocol (how to choose the anchor and the git criterion, the greenfield exit, the two ways to write the reader spec, the findings table template) is in `references/independent-review-protocol.md`. The "how to use" part of the global CLAUDE.md "self-review doesn't count" item expanded from four items to six.

### Case 19: A defense added after stepping on the same trap three times misfired on 33 healthy inputs — frustration itself is a risk signal (2026-07, project fingerprints removed)

The same format trap (a certain way of writing breaks the final artifact and can't be seen by eye in the source file) was hit three times in one day. After the third, the author added a regex check to the linter to stop it at the source stage. On the project's own real corpus that check **falsely flagged 33 healthy inputs**, and was rolled back on the spot.

He then switched to the idea of "render once with a real parser and see whether any markup remains in the output", only to find that the parser implementation available was **not the same one** as the production toolchain: it parsed all three real bad forms normally, so any precheck built on it would silently under-report. The honest final conclusion was that **this defect can only be detected after the artifact is generated and cannot be stopped at the source stage**. So no unreliable precheck was added. Instead, the existing gate at the artifact stage prints the specific location, and the writing notes give the correct form.

Three generalizable conclusions:

1. **Falsely flagging healthy input costs more than a miss**: a miss loses only that one instance, while a false flag trains executors to bypass reflexively (`--no-verify` / `SKIP=1`), after which the gate is dead for **all** inputs. When writing a fail-closed check, the priority of false positives is higher than that of false negatives.
2. **The frustration of "I keep stepping on this trap" is a risk signal**: it is exactly the state in which an author serves up a defense that was never calibrated on healthy corpus. Before going live, run it on a real known-good corpus and confirm zero false positives.
3. **A validation tool must share its implementation with production** (previously written only for renderers: Quick Look ≠ Word). This is a second data point on the parser side: a green light from a same-named but differently implemented parser means nothing. **When no available tool shares the production implementation, the correct answer is to admit that this stage cannot do this check, not to build one that only produces false greens.**

→ Corresponding rule: SKILL.md standing discipline #6 adds "A check that misfires on healthy input is worse than no check"; the "Match the engine" paragraph is generalized from renderers to parsers / linters / any validation tool.

### Case 20: The lesson of Case 12 upgraded from prose to code enforcement — two independent review rounds each found "the blind spot of the new guard itself" (2026-08)

Case 12 records "discovering that `run_loop` can produce degenerate-empty results". This case is the later process of upgrading that lesson from "the executor must remember to check by hand" to "`run_loop.py` detects it itself in iteration 1 and aborts". The upgrade itself was straightforward, and the real lesson is this: **when you automate a check, the boundary conditions of the check logic are more error-prone than the earlier prose reminder, because it now has to handle concrete input combinations that prose never had to face.**

The first independent review round (a fresh agent that built its own mock tests and did not trust the author's validation conclusions) constructed a counterexample: 0 triggers on the positive samples but heavy false triggering on the negative samples (the description direction was reversed while the probe was working normally). The original guard checked only the positive trigger count, so it would misjudge this case, where "there is a real gradient to iterate and improve on", as "the probe can measure nothing at all" and abort wrongly. The same round also found that execution-layer faults (the claude CLI not on PATH / timeout / network down) produce exactly the same data shape as "the probe is truly silent", yet the attribution text mentioned only content-level causes (competitor conflict / low-threshold domain), steering the reader toward the wrong troubleshooting direction.

The second review round specifically re-examined the first round's fix itself, rather than re-walking the first round's scope. This "review the reviewer" structure caught a new gap introduced by the first round's fix: if the negative-sample side is also "silent" because of exceptions (rather than genuinely silent), the first round's fix condition ("both positive and negative samples had 0 triggers") cannot tell that this data is bad, and would treat it as evidence that "the probe works". While testing this guard, the second round also incidentally found a pre-existing bug that is real but unrelated to this change (report generation crashes outright when `--holdout 0`).

Three generalizable conclusions:

1. **When upgrading a prose suggestion to a code check, you can't just translate "report whatever happens"; you must enumerate the check's behavior across input combinations one by one.** The original prose said only "if recall=0, don't trust it". Translating it to code, "look only at positive samples" was an implicit simplification until an adversarially constructed counterexample poked through it.
2. **Review the "fix" itself with the same independence as you reviewed the original code.** You can't lower the review intensity because "this is fixing an already-found problem". The first round's fix itself carried a new boundary hole, and only the second round, which was independent and did not presume "it should be fine this time", could catch it.
3. **The process of testing a fix will incidentally expose pre-existing defects unrelated to it.** When you meet one, decide whether to fix it in passing (low cost, clear scope, provably pre-existing) or just record it without fixing (scope/cost uncontrollable). Don't pretend not to have seen it just to "keep the PR clean".

→ Corresponding rule: the new guard in `run_loop.py` now checks the positive and negative trigger counts and the execution error count together (`daymade-skill/skill-creator/scripts/run_loop.py`), with the matching regression test in `tests/test_run_loop_degenerate_guard.py`. The full review record (including the original prompts from both rounds and the disposition reason for each finding) is in the private repo at `next/_meta/skill-reviews/skill-creator/independent-review-degenerate-harness-guard.md` (not placed in the public repo because it references real operational details).

## Sources

| Source | Unique contribution cited in this document |
|--------|--------------------------------------------|
| Anthropic Official | Evaluation-driven development, the conciseness imperative (already covered by SKILL.md, not repeated here) |
| skill-creator SKILL.md | The complete workflow and toolchain (referenced here but not copied; refer to SKILL.md directly) |
| Community experience | Activation rate data (20%→90%), Encoded Preference > Capability Uplift |
| Lessons from practice | Parallel research agents, the value of failure records, deleting competing skills, quantified iteration comparison, the Counter Review process, benchmarks have water and need content spot-checks, the baseline reveals factual errors in the skill, honest increment distribution, the old-vs-new completeness gate for existing skills + not blindly trusting your own scoring scripts (Case 8), corpus-distilled skills need an independent completeness audit (Case 11), run_loop degenerate-empty output requires validating the harness baseline first (Case 12), trigger competition with the installed skill population + ownership-based decisions (Case 13), proxy traps in trigger verification + hook interference with probes (Case 14), registering ≠ distilling for approved-artifact corpora (Case 15), baseline/write/commit discipline for concurrent multi-session edits to one repo (Case 16), interaction component shelf + two-layer write-back of the correction's original wording (Case 17), independent review must check against evidence the author has not edited (Case 18), falsely flagging healthy input costs more than a miss + validation tools must share an implementation with production (Case 19), Case 12 upgraded from prose to code enforcement + reviewing the fix itself needs equal independence (Case 20) |

Skipped: nothing. The translation is a single pass and I did not diff its structure against the source. I kept the Case 7 deny-list file name and the `CLAUDE.md` / `lib.sh` paths untouched.
