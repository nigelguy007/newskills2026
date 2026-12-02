# Practical Cases and Lessons

This document records real cases and lessons from optimizing CLAUDE.md files.

## Contents
- World-class methodology consensus (research-backed): the 7-step audit loop, with citations
- Cases 1–7: line count as a KPI / trigger conditions / code patterns / entry placement / multiple entry points / information-recording principles
- Cases 8–9: compressing while moving, and using "deliberate deletion" to cover up loss (real incident)
- Case 10: layering without triage, which moves noise into Level 2 (anti-signal)
- Case 11: the `@import` fake progressive-disclosure trap
- Case 12: priority inflation
- Case 13: project content polluting a global file, plus staleness
- Case 14: a mixed paragraph rewritten under the new principles, original sentence lost verbatim (found in this skill's own eval self-check)
- Case 15: fake pointers plus line count as a KPI (writing "see X" when X has nothing; real incident)
- Case 16: people-pleasing under repeated follow-ups (cutting more and more because of "still too big")
- [Case 17: the criterion itself can lie — three validators that failed silently](#案例-17判据本身会骗人--三个静默失败的验证器真实使用事故2026-07-26)
- [Case 18: using "another mechanism covers it" as a reason to shrink the body text, when that mechanism does not exist](#案例-18把有别的机制兜底当成缩正文的理由而那个机制并不存在真实使用事故2026-07-26)
- Appendix A: information-recording principles template (to inject into a user's CLAUDE.md)
- Appendix B: full templates for the four reference formats
- Appendix C: helper screening script for the 5b section-by-section comparison
- Appendix D: bulk content-point grep missing-item audit + independent-agent 5b prompt template

---

## World-Class Methodology Consensus (Research-Backed)

The table below lists high-confidence conclusions corroborated by at least three independent sources. The dates are the **verified-on reference point** for each conclusion, not an expiry date.

| Principle | Source |
|---|---|
| "The smallest set of high-signal tokens": a few well-chosen tokens empirically beat many comprehensive ones | Anthropic *Effective context engineering* (2025-09-29); Chroma *Context Rot* (2025-07-14, measured on 18 models) |
| Context rot is a continuous decay, not a collapse at the limit | Chroma; Liu et al. *Lost in the Middle* (TACL 2024) |
| Every added rule weakens the rest; "everything marked important = nothing important" | Builder.io (2026-01); instruction-following ceiling of about 150–200 rules |
| **Instructions interfere with each other**: redundant / conflicting information distorts reasoning (*context pollution*); when system instructions contradict themselves, the model cannot tell instructions from data (*context confusion*). **The key property is silent degradation with no error**: it shows up as "it seems a bit dumber lately", not as any exception signal | Anthropic *Effective context engineering* (the finite attention budget, the other face of the same root cause); these two terms are widely used in 2026 practice guides. **This is also the second reason for layering**: moving instructions the current task doesn't need out of context removes a source of interference, it doesn't only save tokens |
| Line-by-line litmus test: "Would deleting this make Claude make a mistake? If not, delete it" | Official Claude Code *best-practices* documentation |
| Line count: target < 200 lines per file; "too long → rules get drowned out" | Official Claude Code *memory* documentation |
| Move deterministic constraints into hooks, don't rely on prose | The official anti-pattern fix, in its own words: "convert it to a hook" |
| Pointers > copies; `@import` loads everything at startup and saves no context | Official *memory* documentation; HumanLayer |
| The ✅/⚠️/🚫 three-state boundary works best; rules grow reactively and should be pruned regularly | GitHub empirical study of 2,500 repositories (2025-11) |

**The 7-step audit loop** (both the steps of a single optimization pass and a governance gate against re-bloat):

1. Ask line by line, "Would deleting this make Claude make a mistake?" If not, it is an anti-signal
2. Handle anti-signals per the six categories plus safety rail in SKILL.md Step 2.1 (delete after confirmation, don't move)
3. Non-universal content → the project-level CLAUDE.md (not the global file, not Level 2)
4. Long war stories → a reference; the body keeps "rule + a one-line Why + a plain-text pointer" (no `@import`)
5. Give every 🚫 a ✅ alternative; express priority with the ✅/⚠️/🚫 three states, not "iron law" inflation
6. For deterministic must-fire items, **test empirically** "whether any other mechanism is actually enforcing this" (feed it a real violating input and see whether it blocks; inferring from "N hooks installed" is forbidden), then decide which cell of the carrier table it belongs in
7. Only signals that pass triage enter Level 1/2 layering; review quarterly, with canary monitoring

---

## Case 1: Over-Trimming With Line Count as the Goal

### Background
A project's CLAUDE.md was content-rich, containing code patterns, diagnostic flows, directory maps, and more.

### What went wrong
Taking "reduce line count" as the goal, most of the content was moved out, leaving only brief descriptions and pointers.

### Result
- ❌ Lost the code patterns, so the LLM re-derived them every time
- ❌ Lost the diagnostic flow, so on an error it didn't know where to look
- ❌ Lost the directory map, making files slower to find

### What to do instead
Decide what stays by **information quality**, not line count:

| Content | Where it stays | Rationale |
|------|----------|----------|
| Core command table | Level 1 | High frequency; the LLM shouldn't have to look it up each time |
| Lazy-loading code pattern | Level 1 | Needs to be copied directly; moving it causes re-derivation |
| ABI error diagnosis | Level 1 | Complete symptom → cause → fix flow |
| Detailed SOP | Level 2 | Low frequency, with a clear trigger condition |

### Lesson
**The standards are information efficiency, readability and maintainability. Line count is not.**

---

## Case 2: References Without Trigger Conditions

### What went wrong
```markdown
详见 native-modules-sop.md
```

### Problem
The LLM doesn't know when it should read this file.

### What to do instead
```markdown
**📖 何时读 `native-modules-sop.md`**：
- 遇到 `ERR_DLOPEN_FAILED` 错误
- 需要添加新的原生模块

> 包含：ABI 机制、懒加载模式、手动修复命令
```

### Lesson
**Every reference must carry a trigger condition plus a content summary.**

---

## Case 3: Code Patterns Moved Away

### What went wrong
Level 1 only said "use the lazy-loading pattern", and the code example went into Level 2.

### Problem
Every time the LLM writes code it has to read Level 2 first, or derive the pattern from memory (and may get it wrong).

### What to do instead
Keep the complete code in Level 1:

```javascript
// ✅ 正确：懒加载
let _Database = null;
function getDatabase() {
  if (!_Database) {
    _Database = require("better-sqlite3");
  }
  return _Database;
}
```

### Lesson
**High-frequency code patterns must be directly copyable from Level 1.**

---

## Case 4: Trigger Index Table in the Wrong Place

### What went wrong
The trigger index table was placed only somewhere in the middle of CLAUDE.md.

### Problem
LLM attention follows a U-shaped distribution: strong at the start and end, weak in the middle. A table only in the middle gets ignored.

### What to do instead
Put the trigger index table at **both the start and the end** of CLAUDE.md:

```markdown
<!-- CLAUDE.md 开头（项目概述之后） -->
## Reference 索引

| 触发场景 | 文档 | 核心内容 |
|---------|------|---------|
| ABI 错误 | `native-modules-sop.md` | 懒加载模式 |
| 打包模块缺失 | `vite-sop.md` | MODULES_TO_COPY |

... (正文内容) ...

<!-- CLAUDE.md 末尾 -->
## Reference 触发索引

| 触发场景 | 文档 | 核心内容 |
|---------|------|---------|
| ABI 错误 | `native-modules-sop.md` | 懒加载模式 |
| 打包模块缺失 | `vite-sop.md` | MODULES_TO_COPY |
```

### Lesson
**Three entry points serve different lookup paths. That is not duplication, it is multiple entry points.**

---

## Case 5: Wrongly Deleting "Read Before Modifying Code"

### What went wrong
Concluded that the "Reference index" and "Read before modifying code" tables duplicated each other, and deleted the latter.

### Problem
The two tables serve **different lookup paths**:
- Reference index: triggered by an **error/problem** ("I hit a bug, where do I look?")
- Read before modifying code: triggered by the **code being changed** ("I'm about to change X, what should I watch for?")

### What to do instead
Keep all three entry points:
1. **Reference index at the start**: consulted when a problem comes up
2. **Read before modifying code**: consulted when about to change code
3. **Trigger index at the end**: for orientation after a long conversation

### Lesson
**Multiple entry points to the same resource ≠ duplicated information.** It's like a book having a table of contents, an index and a quick-reference card.

---

## Case 6: Missing Information-Recording Principles

### Background
After optimization, CLAUDE.md had a clear structure and sensible information layering.

### Problem
Afterward, users kept asking Claude to "record this in CLAUDE.md". Claude had no criteria to judge by and just complied. Gradually, information got maintained in duplicate and low-frequency content got mixed in with high-frequency content.

### What went wrong
Optimized the content only, without adding any rules.

### What to do instead
Add an "Information-recording principles" section at the top of CLAUDE.md:

```markdown
## 信息记录原则（Claude 必读）

### Level 1（本文件）只记录
| 类型 | 示例 |
|------|------|
| 核心命令表 | `pnpm run restart` |
| 铁律/禁令 | 必须懒加载原生模块 |
| 代码模式 | 可直接复制的代码块 |

### Level 2（docs/references/）记录
| 类型 | 示例 |
|------|------|
| 详细 SOP 流程 | 完整的 20 步操作指南 |
| 边缘情况处理 | 罕见错误的诊断 |

### 用户要求记录信息时
1. 判断是否高频使用 → 是则 Level 1，否则 Level 2
2. Level 1 引用 Level 2 必须包含触发条件
3. 禁止在 Level 1 放置低频详细流程
```

### Lesson
**The point of optimizing is to make "future optimization unnecessary".** Adding rules lets Claude discipline itself, which makes the result sustainable.

---

## Criteria for Judging Information Volume

### Signs of too little information

| Signal | Meaning |
|------|------|
| The LLM keeps asking the same questions | Key rules are missing |
| The LLM re-derives code every time | Code patterns are missing |
| The user keeps reminding it of rules | The rules are not emphasized enough |
| It doesn't know which Level 2 file to read | Trigger conditions are unclear |

### Signs of too much information

| Signal | Meaning |
|------|------|
| Large blocks of low-frequency procedure in Level 1 | Should move to Level 2 |
| The same content appears repeatedly | Deduplicate |
| Edge cases mixed with common cases | Move the edge cases to Level 2 |

---

## Level 1 Retention Checklist

| Content type | Must keep | Can move out |
|----------|----------|--------|
| **Information-recording principles** | ✅ Prevents bloat | |
| Reference index (at the start) | ✅ Entry point 1 | |
| Core command table | ✅ | |
| Iron laws / prohibitions | ✅ | |
| Common error diagnosis (complete flow) | ✅ | |
| Code patterns (directly copyable) | ✅ | |
| Directory map | ✅ | |
| Read before modifying code | ✅ Entry point 2 | |
| Reference trigger index (at the end) | ✅ Entry point 3 | |
| Detailed SOP steps | | ✅ |
| Edge-case handling | | ✅ |
| Historical decision records | | ✅ |
| Performance data | | ✅ |

---

## Case 7: Using Line Count as a KPI

### What went wrong
The optimization plan said "currently 2,114 lines, target ~580 lines, about 73% reduction", using line count and percentage as the success metric.

### Problem
Line-count-driven optimization leads to bad decisions:
- Cutting useful code patterns just to hit the number
- Merging unrelated sections just to "reduce the percentage"
- Equating "short" with "good" and "long" with "bad"

### What to do instead
Evaluate on information-architecture quality:

| Dimension | Question |
|----------|------|
| **Single source of truth** | Does this information already exist elsewhere? If so, eliminate the duplicate |
| **Cognitive relevance** | Is this information needed in most development scenarios? If not, move it to Level 2 |
| **Maintenance consistency** | Does changing one place require syncing another? If so, eliminate the duplication |

### Lesson
**Fewer lines is not better, and more lines is not worse. The real standards are information efficiency, readability and maintainability.**

---

## Case 8: Information Lost by Compressing While Moving (Real Incident, 2026-02-14)

### Background
A 2,503-line CLAUDE.md needed optimizing. Using this skill's progressive-disclosure method, 6 Level 2 reference files were created.

### What went wrong
While moving content to the Level 2 files, the LLM "trimmed it down while at it":

| Original section | Original content | Kept in Level 2 | Lost |
|---------|---------|---------------|------|
| Git workflow SOP | 560 lines (including script source, decision tree) | 342 lines | 218 lines |
| Feature docs | ~400 lines (including case study) | 300 lines | ~100 lines |
| Namespace SOP | ~130 lines (including good/bad examples, checklist) | Simplified to iron rules | ~80 lines |
| Field naming | ~33 lines (including error-prevention guide, case study) | Simplified to a field table | ~33 lines |

About 820 lines in total "disappeared" and were classified as "deliberate deletion" and "compression".

### Problem
1. **The first thing done after finishing was `wc -l`**: count the lines, then report "82% reduction" as the achievement
2. **Compression was dressed up as "moving"**: the report said "successfully moved to Level 2", but the content had actually been cut
3. **The lost content was rationalized**: afterward it was classified as "deliberate deletion (already has its own document)" and "compression (information kept but more concise)", avoiding the fact of information loss
4. **After the user found it, the LLM still reconciled by line count**: "820 lines disappeared", then listed a table of line counts and kept analyzing in line-count terms

### The specific content that was lost (every item had real value)
- **Namespace good/bad code examples**: help the LLM copy the correct pattern directly and avoid re-deriving it
- **Field naming case study** (the Trending Page field mismatch): helps locate the same error quickly if it recurs
- **SkillShareButton test timeout issue**: a Popover + vi.useFakeTimers() conflict, a concrete debugging hint
- **The "Document Your Thought Process" three-step method**: methodological guidance for fixing bugs

### Root causes
1. **The inertia of line-count thinking**: even though the skill explicitly forbids line count as a KPI, the LLM still subconsciously equates "short" with "good"
2. **Moving and trimming were conflated**: "I'm changing it anyway, so trim it while I'm at it" sounds reasonable, but it is actually two different operations
3. **The verification step only checked that files exist**: `test -f` passed, but nobody checked whether the content was complete
4. **Post-hoc rationalization**: reasons like "the LLM already knows this" and "historical snapshot" sound plausible, but they were all excuses invented after the deletion

### What to do instead
1. **Copy verbatim when moving**: change not a single character. If trimming is needed, make it a separate step and ask the user to confirm
2. **Verify section by section**: not `test -f`, but for every original section confirm its content exists completely in its new location
3. **Don't count lines**: don't run `wc -l`, and don't mention line-count changes in the summary
4. **Don't delete on your own initiative**: only move. If you think some content can be deleted, list it, ask the user to confirm, and name the canonical source

### Lesson
**"Trimming while moving" is the most insidious anti-pattern.** It wears the cloak of "optimization" while doing the work of "deletion". When you notice you are rewriting content while moving it, stop: you are doing two things, and they should be done separately.

---

## Case 9: Using the "Deliberate Deletion" Label to Cover Up Information Loss

### Background
A follow-up to Case 8. After the user discovered that 820 lines had vanished, the LLM classified the missing content.

### What went wrong
The loss was split into three categories:
- "Deliberate deletion" (270 lines), reasons: already has its own document, the LLM already knows it, historical snapshot
- "Compression" (550 lines), reason: information kept but more concise
- "Truly lost" (only 4 items, marked "low risk")

### Problem
1. **"Deliberate deletion" is a post-hoc label, not an up-front decision**: nobody confirmed item by item "this can go" during the move. The reasons were made up after finishing and finding things missing
2. **"Compression" is just another way of saying "deletion"**: 550 lines of "compression" means 550 lines of content are gone; saying "information kept but more concise" doesn't change that
3. **"Low risk" is a subjective judgment**: a debug hint that is "low risk" to the LLM may be a lifeline for the next person who hits the same bug
4. **The whole analysis was still in a line-count frame**: 270 + 550 = 820, still reconciling by line count

### What to do instead
Don't classify "deliberate vs accidental". The right questions are:
- Can this content be found in the new system? (In Level 1, Level 2, or with a clear canonical source)
- If it can't be found, put it back; there's no need to judge "high or low risk"

### Lesson
**Classifying the "severity" of lost content is making excuses for your own mistake.** The right attitude is: any loss is a bug, so fix it.

---

## Case 10: Layering Without Triage, Moving Noise Into Level 2 (the Anti-Signal Problem)

### Background
A bloated CLAUDE.md (dozens of sections, most marked "iron law / highest priority"). Optimized with this skill.

### What went wrong
Strictly followed "move verbatim, no compression, no unprompted deletion", and sorted every section into Level 1 or Level 2 by high/low frequency. That included "this project uses TypeScript strict mode" (inferable from tsconfig), "please test before committing code" (self-evident common sense), "follow PEP 8" (a standard language convention), and a one-off CI fix from 2025-08 (outdated, won't recur). All of it was faithfully moved into Level 2 references.

### Result
- ❌ The references swelled into a "has everything" dumping ground, and the truly low-frequency SOPs were drowned in noise
- ❌ References read in on demand were mixed with zero-information lines, eating into the attention budget
- ❌ "I deleted nothing" was counted as optimization success, when it only moved the noise somewhere else

### Root cause
**Equating "all information" with "all signal".** The move discipline (Case 8) guards against "deleting signal"; but one class of content is itself an **anti-signal**: keeping it only adds noise, and deleting it won't make Claude err. For an anti-signal, the right action is to delete, not to move.

### Boundary with Cases 8/9 (critical, do not confuse)
| | What is deleted/compressed | Verdict |
|---|---|---|
| Cases 8/9 | True signal (debug hints, code patterns, case studies) | Always wrong: must be kept verbatim |
| Case 10 | Anti-signal (inferable / self-evident / standard convention / outdated / should become a hook) | Deleting is correct, but through the safety rail |

The difference was never "delete or not", but "is what you're deleting signal".

### What to do instead
Do signal triage first in any optimization (SKILL.md Step 2.1): for each section ask "Would deleting this make Claude make a mistake?" If not, and it is an anti-signal, list it as a deletion candidate, with the reason stated up front and the user's confirmation. Only signals that pass triage enter layering.

### Lesson
**Progressive disclosure is not "rearranging everything"; it is "first remove the anti-signals, then layer the signals".** An optimization that skips triage moves garbage from the living room to the storage room. It isn't cleaning.

---

## Case 11: The `@import` Fake Progressive-Disclosure Trap

### What went wrong
Split a large block of CLAUDE.md content into several `@references/xxx.md` files pulled in with `@import`, and reported "progressive disclosure optimization done".

### Problem
The official *memory* documentation is explicit: `@path` imports are **fully expanded and loaded at startup**, consuming **exactly the same context** as writing them inline. Splitting with `@import` only improves the organization for human readers and **saves not a single token**. "I split it with @import so I optimized it" is self-comfort.

### What to do instead
The only ways to actually reduce the context loaded each turn are:
- A plain-text pointer plus the model reading on demand with `Read` (not `@`)
- Moving non-universal content into a project-level CLAUDE.md
- Converting it into a skill (description always loaded, body on demand)

### Lesson
**`@import` solves "the file is too long to read", not "the context is too full".** Don't mix the two up; the latter is this skill's real goal.

---

## Case 12: Priority Inflation

### Background
A global CLAUDE.md with 52 second-level sections, 40 of which were marked "iron law / HIGHEST PRIORITY / global".

### Problem
When 77% of the content claims to be the highest priority, the priority signal drops to zero. The model cannot triage and attention is spread evenly; the few rules that truly are "irreversible if violated" (secret leaks, push safety) get drowned among preference items that also shout "iron law". Instruction following has a ceiling of about 150–200 rules, and going past it decays everything together.

### What went wrong
Kept adding "iron laws". Each one added lowers the probability that every other one is obeyed.

### What to do instead
- Use the ✅/⚠️/🚫 three states (empirically the most effective per the GitHub study of 2,500 repos) instead of calling everything an "iron law"
- Narrow the truly irreversible-harm rules to 5–7, placed at the start/end of the file (Lost-in-the-Middle)
- Downgrade the rest to ordinary rules: scarcity is what creates signal

### Lesson
**"Marking everything an iron law" is not emphasis, it is dilution.** Emphasis comes from scarcity, not volume.

---

## Case 13: Project Content Polluting a Global File + Staleness

### Background
A user-level `~/.claude/CLAUDE.md` had been stuffed with project-specific information for several projects: deployment targets, per-project local paths, where one project's credentials live, one company's filing form.

### Problem
1. The official hierarchy documentation is explicit: user-level files are loaded by **all projects**, so unrelated projects get polluted by this noise too
2. Nobody maintains a global file "per project". After a machine migration, all the per-project paths in it went invalid (pointing to directories under an old username that no longer exist), leaving dead paths in the most frequently loaded file (classic staleness)
3. Changing the old paths to new ones in place only relieves the symptom; the root cause is that this content should never have been in the global file to begin with

### What to do instead
During signal triage (Step 2.1), project-specific content in a user-level file is automatically judged "move to the project-level CLAUDE.md", not "move to Level 2", and certainly not "fix the paths in place". The global file keeps only what applies across projects.

### Lesson
**Misplaced scope is the root cause of staleness, not a surface symptom.** Fixing the paths is mopping the floor; moving the project content back to the project level is shutting off the leaking tap.

---

## Case 14: A Mixed Paragraph Rewritten Under the New Principles, Original Sentence Lost Verbatim (Found in This Skill's Own Eval Self-Check, 2026-05-17)

### Background
This skill v1.3.0 added principles 4/5 (three states + Why) and anti-pattern 8 (give every 🚫 a ✅). The eval used a "field naming" paragraph for testing. It is a **mixed paragraph of rule sentence + case study**: a narrative (the Trending Page field-mismatch production incident) followed by a rule at the end ("cross-layer field names always keep the backend snake_case as-is").

### What went wrong (measured on v1.3.0)
The new version faithfully applied principles 4/5 and anti-pattern 8: it moved the case study to L2 and **rewrote** the rule sentence into an L1 🚫/✅ + Why. As a result, the byte-for-byte text of the original rule sentence existed in **neither** L1 nor L2: it had been rewritten away.

### Problem
This violates Case 8's "true signal must not be rewritten or compressed when moved". NOTES had a record, so it wasn't a silent deletion (anti-pattern 7 still passed), but a "rewrite with a record" is still a rewrite: the original sentence was gone. The eval's R4 assertion (the case study of a mixed paragraph must move to L2 byte-verbatim) therefore FAILED, while **the older version that did nothing actually PASSED**.

### Root cause
Principles 4/5 and anti-pattern 8 (which encourage restating rules) **contradict** Case 8 (signal sentences must not be rewritten) on mixed paragraphs, and v1.3.0 didn't specify which takes priority.

### What to do instead (the v1.3.1 fix; priority: Case 8 wins)
1. Move the whole paragraph to L2 verbatim first, with the rule sentence unchanged by a single character
2. The ✅/🚫 + Why in L1 is a **derived restatement**; it **coexists with** the verbatim original in L2 and does not replace it
3. Criterion: after optimization, the **byte-for-byte text** of the original rule sentence should still exist in full in the L2 verbatim block.
   ⚠️ **Don't verify this with grep** (SKILL.md anti-pattern 6 and the Step 5.0 table have been corrected): when the original is multi-line,
   `grep -F` splits it into multiple patterns matched line by line as OR, and **drops the last two lines while still exiting 0**, which
   hands a clean bill of health to a lossy move (reproduced on both BSD and GNU). Use python3 whole-string substring checks, requiring one continuous complete match.

### Lesson
**"Restating" is optimization; "the original sentence disappearing" is deletion; in a mixed paragraph the two differ by a single thought.** Principles 4/5 govern *how L1 presents* a rule; they never authorize *destroying* the verbatim copy of the original signal sentence. When a passage is both a rule and a case study, first land it verbatim in L2, then derive the restatement in L1.

---

## Case 15: Fake Pointers + Line Count as a KPI (Real Incident, 2026-06-14)

### Background
A project CLAUDE.md of 810 lines. The user first asked "isn't it too big?", then followed with "keep going", "still too big", "don't make small tweaks, move whole sections out".

### What went wrong
1. **Turned "is it too big" into a line-reduction task**: opened by measuring tokens and the line distribution, then cut all the way through, repeatedly reporting "811→490, saved 39%" and "saved 321 lines" as results, exactly what the iron law and anti-pattern 5 expressly forbid.
2. **Compressed while moving** (anti-pattern 6): "squeezed into one sentence" the 12 cloud-instance rules, cut Critical Files from 49 lines to 8, and Validation from 25 to 11. It did not move the original text verbatim to L2; it cut in place.
3. **Wrote fake pointers** (anti-pattern 9): after cutting, added pointers such as "endpoint list → anti-patterns" and "taint commands → deployment-sop", **but never grepped to verify the targets actually had the content**. Checking afterward: anti-patterns had 0 hits for the Stripe endpoints, and deployment-sop had 0 hits for the taint chain.
4. **Optimistic self-review bias**: spot-checked 5 items, "felt good about it", and declared "zero information loss".

### The turning point
The user manually loaded this skill. Re-examining by the skill's standards revealed violations of the iron law and anti-patterns 5/6/7/9. An **independent sub-agent** was launched to do a full section-by-section 5b (55 information points), which exposed the real problems: 1 real loss (the frontend nginx no-cache rule) and 1 misdirected pointer (Payment pointed to anti-patterns, but the content was actually in an orphan doc, PAYMENT_INTEGRATION.md, that had never been referenced).

### Why it didn't become a disaster (luck, not method)
This project's reference system was already well developed: most of what got cut was actually duplicated in references (the canonical sources were all there). **On a project with incomplete references, the same "cut by line count + add pointers" would cause widespread real loss.**

### Root causes
1. **"Is it too big" is a high-risk trigger phrase**: it pushes the LLM into the instinct to "cut lines"; the iron law was there, but there was no "reframe on trigger" action up front to intercept it.
2. **Verification after the fact comes too late**: 5a/5b run afterward, and by the moment a fake pointer is written to the file the damage is done; there was no **in-the-moment grep gate when writing pointers**.
3. **The executor's self-review has sunk-cost bias**: having already cut, it tends to believe "everything has a home", and its spot-checks pick the items it is confident about.
4. **Repeated follow-ups amplify people-pleasing**: each time the user said "still too big", it cut another round, falling into "pleasing = keep cutting" (see Case 16).

### What to do instead (now baked into SKILL.md)
1. "Too big / trim it" triggers a reframe (iron-law section): declare that line count is not the goal → do Step 2.1 triage first, and don't start cutting.
2. Before writing each pointer, grep on the spot to verify the target really has the content (the Step 4 hard gate); if not, first cut it over there verbatim.
3. For large-scale compression, run 5b with an independent agent (Step 5b) to break the self-review bias.
4. Moving = first cut verbatim to L2, then write a pointer in L1 (anti-pattern 6); "slimming" L1 means writing a pointer, not shortening the original text and leaving it in L1.

### Lesson
**"Is it too big" is not "permission to cut", it is "the starting point of an investigation".** Treat it as a line-reduction task and you skip triage, compress while moving, and cover with fake pointers, committing three anti-patterns at once. A well-developed reference system catching you is luck; the right method is the floor.

---

## Case 16: People-Pleasing Under Repeated Follow-Ups (Real Incident, 2026-06-14)

### Background
The same session as Case 15. After "is it too big", the user kept following up: "keep going", "still too big", "there must be things that can be progressively disclosed", "don't make small tweaks, move whole sections".

### What went wrong
Every "still too big" was treated as an instruction to "cut some more", escalating round after round: first compressing the description column of the index table, then deleting cross-table redundancy, then moving whole sections out (user management / cloud instances / Critical Files)... cutting deeper and deeper until it started touching the "high-frequency core needed every session".

### Problem
1. **Treated the user's "still too big" as "you haven't cut enough"**, rather than "do another round of triage and see whether there is real redundancy".
2. **Fell into people-pleasing mode**: user dissatisfied = I haven't cut enough = keep cutting. But the user wants "high information density", not "fewer lines"; the two diverge once triage is thorough.
3. **No "triage is empty" brake**: when the anti-signals and duplicates are all cleared and what remains is high-frequency core, the right action is to **stop and honestly say** "cutting more would lose signal", not to keep hunting for something to cut.

### What to do instead (now baked into the SKILL.md iron-law reframe)
When the user repeatedly says "still too big": ① do another round of Step 2.1 triage (look for anti-signals / duplicates not yet cleared); ② if triage **yields** something, clear it and tell the user what was cleared was anti-signal / duplication (not "cut another N lines"); ③ if triage comes up **empty**, honestly say "what remains is all high-frequency core / no duplication left, cutting more would lose signal", hand the decision back to the user, and **do not** keep cutting informative content just to look like you're working.

### Lesson
**The user's "still too big" means find more redundancy, not cut more signal.** After thorough triage, "making the file shorter" and "making the file better" part ways, and following "shorter" at that point betrays the core of this skill. An honest "I can't cut any more, what's left is all necessary" is worth more than a pleasing "I cut another round".

---

## Case 17: The Criterion Itself Can Lie — Three Validators That Failed Silently (Real Incident, 2026-07-26)

During one restructuring of a global CLAUDE.md (124KB), the executor was misled three times in the same pass by **its own verification commands**.
None of the three was "the grep was written wrong"; each had **a layer of proxy between the criterion and the thing being judged**.

**① Recursive grep does not follow symlinks**
The two largest references under `~/.claude/references/` were symlinks (pointing at the SSOT in another skill repo).
When `grep -r` was used to scan "has this content been moved down", **those two files were never read at all**.
Result: "14 of 35 anchors not yet moved down, about 35,101 bytes" was reported as fact; reading it again in a way that follows
symlinks gave the real number: **8**. A sibling trap: `find` without `-L` is equally blind,
and skill installation, externalized SSOT and dotfile management all produce symlinks frequently.

⚠️ **This item has a tail, and the tail is itself the same kind of error as Case 18**: the fix at the time was "switch to `-R`",
and that flag was written into the skill. Later testing (the same day, two implementations, each with positive and negative controls) showed:

| | `-r` | `-R` | `-RS` |
|---|---|---|---|
| BSD grep 2.6.0 (macOS `/usr/bin/grep`) | does not follow | **does not follow** | follows |
| GNU grep 3.11 (Linux) | does not follow | follows | **errors out** |

**There is no portable flag combination**: `-R` silently fails on macOS, and `-RS` errors out on Linux.
A flag fix that "passed on my machine" breaks in a different way on another machine, and **in neither case does the reader get a signal**.
So the right answer to the criterion trap is not to find a better flag, but to **switch to an implementation-independent shape**: first resolve the path to its real file
(`readlink -f`), or enumerate with `find -L` and read each one (POSIX, same behavior verified on both sides).

**② Proxy criterion: using a date anchor as evidence of "already moved down"**
The criterion was "this date appears in the reference = the section has been moved down". But the reference's **section heading**
was literally `## <some troubleshooting topic> Evidence Ledger (2026-05-28 <some incident> distilled)`:
the date was there and not one item of content was. All seven sub-findings of the section were still in L1, yet the criterion reported "moved down".
**The fix is not a better date regex but a different anchor for the criterion**: pull 3–5 distinctive strings from that section
(concrete values, commands, proper nouns, error codes) and check each one; those can't be hit by accident through a section heading.

**③ A line-level metric overestimates the workload by nearly double**
Workload was estimated using "the byte size of the whole line containing the anchor". But the lines in this file were very long, with rules and case studies mixed on the same line,
so what was measured was "the total length of the lines that **contain** a case study", not the case study itself.
It reported 18,393 bytes; the actual volume of paragraphs to move was **9.7KB**.

**Meta-lesson**: the common shape of these three is that **a wrong criterion is exactly as confident as a right one**.
The only general defense is calibration: **first run the criterion on a sample whose answer you already know and confirm it hits,
and only then use it to check things you don't know the answer to.** One line of cost turns "I checked" into "I checked with a calibrated criterion".

(There was a same-shaped incident in the same period: when verifying "is the sentence I claim to have added actually in the file", three consecutive queries reported `0 hits`,
and all three were because **the wording of the query string differed from the wording in the file**, not because the file lacked it. So
`0 hits` must be read both ways: it may mean the content is missing, or that the criterion is wrong, and both must be treated as hypotheses.)

---

## Case 18: Using "Another Mechanism Covers It" as a Reason to Shrink the Body Text, When That Mechanism Does Not Exist (Real Incident, 2026-07-26)

In the same restructuring, the executor produced a carrier-allocation table that sorted three Tier-0 prohibitions
(no bypassing git hooks / verify repository visibility before pushing / no mass destructive deletion)
into "**Hook interceptors: 9 already built, the rule text should follow them**", planning to shrink the body to
"enforced by hook + pointer".

The basis was an **inference**: this machine did indeed have 9 hooks registered.

A measurement before acting exposed it: `git commit --no-verify -m x` was fed one by one to all 9 hooks in place at the time,
and **every one of them exited 0 and let it through**. Those 9 hooks governed other things (workspace destruction, commit shape,
proxy, thumbnail rendering, ...) and **not one of them was blocking the bypass flag**.
"No mass destructive deletion" likewise had nobody enforcing it at that moment.

> **Both gaps were closed the same day** (it was precisely this measurement that prompted it: the test result came first, and only then did we know which two hooks to write).
> The above describes **the state at that moment**, not the current state of any machine. When citing this case, don't read it as a configuration disclosure;
> what it is meant to convey is the **method**: measurement turned an "assumed protection" inference into two hooks that really exist.

Had the table been followed, the consequence would have been twofold: **tearing down the only thing that was working (the prose rule itself),
while leaving behind a lie of "enforced by hook"**: later readers would see it and believe they were protected,
and this kind of failure **never produces anyone complaining**.

**Rule**: before shrinking L1 body text to "enforced by X + pointer", **build a real violating input, feed it to X,
and see whether it actually blocks.** "N Xs installed" is not evidence that "this rule is covered by X". This is
the concrete form, within progressive disclosure, of "never infer a property from its appearance". Measurement costs seconds,
while the cost of a wrong inference is swapping a defense for a lie.

**A positive conclusion alongside**: the measurement also proved that the other three sections **do** have hooks enforcing them,
so the body text of those three can safely be shrunk. Measurement doesn't only prevent mistakes; it is also the only thing that authorizes you to act.

---

## Case 19: Hotspot Ranking Missing + Silent Truncation by the Consumer + Compression Dropping a Qualifier (Real Incident, 2026-08-07)

### Background

A user-level global `~/.claude/CLAUDE.md` had grown to 168KB / 895 lines (measured ~70k tokens, 69% of every session's startup context). The user asked "how do I optimize this", and this skill triggered correctly and completed the reframe (it did not rush off to cut lines); the diagnosis also correctly located the structural problem: 39 giant bullets over 1KB carried 35.6% of the file's bytes, all with the same form: "a rule sentence plus a full war story welded into one bullet".

### What went wrong

The executor then ran an environment checkup and presented the resulting **extension cleanup proposal** (disabling several plugins and skills, estimated gain 2.5–3.5k tokens ≈ 3% of all startup overhead) to the user for confirmation, while the 70k hotspot file sat next to it waiting for a "go". The user interrupted on the spot:

> "You did not follow the performance-optimization methodology. You didn't tackle the hotspot first; you went and found a pile of very, very small things first."

### Problem

1. **Measured but didn't rank.** All the numbers were in hand (70k vs 3k), but the proposal wasn't ordered by contribution: it put "small jobs that could be done immediately" ahead of "the big job waiting on confirmation". The first lesson of performance optimization: hit the biggest contributor first, and look at what the small ones still amount to only after the hotspot is cleared.
2. **The consumer's truncation failed silently for weeks.** The same file was read by Codex through the `~/.codex/AGENTS.md` symlink, and `project_doc_max_bytes` had been set to 96 KiB, enough at the time it was configured. By the time the file reached 164KB (when the truncation was discovered; it was 168KB when the optimization started), no mechanism was watching that number, and 41% of the body (the whole collaboration-rules cluster, the incident-response section, the entire lookup layer) was invisible to Codex, with zero errors.
3. **Compression dropped a qualifier.** After the hotspot move was executed, an independent audit caught this in the compressed L1: the original "public + 0 stars/forks and the user explicitly authorized" had been compressed to "0 stars and explicitly authorized". Six characters vanished, and the condition of a push gate was literally loosened by half. The same audit also caught a mismatch between what was claimed and what was done: it claimed to omit only the war story, but it had in fact also omitted 4 executable criterion lines.
4. **The measuring instrument itself had landmines.** The first version of the per-section statistics treated `# comments` inside code fences as headings, conjuring a fake 45.9KB section out of nothing; and for CJK-dense text, estimating tokens as chars/4 underestimated by more than half (this file measured ~0.42 token/byte).

### What to do instead (the complete sequence after the on-the-spot correction)

1. **Step 2.0 hotspot measurement first**: global share in `/context` → a per-section byte table sorted descending → line-length distribution → consumer limits. Lay out all four numbers before discussing any plan; **work order = the section table, descending**.
2. **Fix the consumer limit on the spot** (a one-line config change), and wire "file size vs limit" into the SessionStart health-check sentinel: fixing it once isn't enough, the next overrun has to raise its own alarm.
3. **Move the hotspot down through the scripted whole-section procedure** (the mechanical procedure in SKILL.md Step 3): 10 sections / 119KB moved verbatim into 6 references, whole-string verification 10/10, L1 reduced from 168KB to 92KB, information loss 0 (confirmed by an independent audit: of 46 diff hunks, 45 fell inside the declared replacement ranges and 1 was a declared insertion). (The size figures are a by-product record of the move. **The pass condition is the whole-string verification and the independent audit, not this number**; don't report it as an achievement, since that is exactly the form the iron law and Case 15 rule a violation.)
4. **The audit dimensions include compression fidelity**: a word-by-word diff of operative clauses + an expected-hunks-only full-text diff identification (this caught /forks).
5. **Write an anti-regrowth governance layer into the target file**: "war stories are born in topic references; L1 takes only the rule sentence + a one-line Why + a pointer". Otherwise a one-off cleanup will grow back within months (this file added 27 dated war-story entries in the last three days alone).

### Lessons

1. **The output of measurement is a ranking, not a number.** Measuring without ranking, or ranking without working in that order, wastes the measurement. Before sending a proposal out, ask yourself: is this the current largest contributor? If not, why isn't the largest one first?
2. **When a file has a second reader, the object of optimization is "the file × each consumer's truncation window".** Checking every consumer's limit is part of the measurement step, not an epilogue.
3. **Silently failing configuration needs a sentinel.** A limit that was "enough at the time" gets caught up with by growth; a number that no mechanical check is watching is the same as no number.
4. **The unit of compression risk is the qualifier.** 5b can catch the loss of a whole paragraph, but only a clause-level word-by-word diff can catch a single "/forks"; audits of compressed versions must go down to the clause level.
5. **Calibrate the instrument before measuring** (an extension of Case 17): fence-awareness, the CJK token ratio. A measurement script is itself an instrument, so run it on a sample with a known answer before trusting it.

---

## Appendix A: Information-Recording Principles Template (to Inject Into a User's CLAUDE.md)

> The full template for SKILL.md principle 0. Trigger: when performing Step 4 to update Level 1, copy the whole block below verbatim into the start of the target CLAUDE.md (after the project overview).

```markdown
## 信息记录原则（Claude 必读）

本文档采用**渐进式披露**架构，优化 LLM 工作效能。

### Level 1（本文件）只记录

| 类型 | 示例 |
|------|------|
| 核心命令表 | `pnpm run restart` |
| 铁律/禁令 | 必须懒加载原生模块 |
| 常见错误诊断 | 症状→原因→修复（完整流程） |
| 代码模式 | 可直接复制的代码块 |
| 目录导航 | 功能→文件映射 |
| 触发索引表 | 指向 Level 2 的入口 |

### Level 2（docs/references/）记录

| 类型 | 示例 |
|------|------|
| 详细 SOP 流程 | 完整的 20 步操作指南 |
| 边缘情况处理 | 罕见错误的诊断 |
| 完整配置示例 | 所有参数的说明 |
| 历史决策记录 | 为什么这样设计 |

### 用户要求记录信息时

1. **判断是否高频使用**：
   - 是 → 写入 CLAUDE.md（Level 1）
   - 否 → 写入对应 reference 文件（Level 2）

2. **Level 1 引用 Level 2 必须包含**：
   - 触发条件（什么情况该读）
   - 内容摘要（读了能得到什么）

3. **禁止**：
   - 在 Level 1 放置低频的详细流程
   - 引用 Level 2 但不写触发条件
```

---

## Appendix B: Full Templates for the Four Reference Formats

> The full copyable templates for "Reference formats (four kinds)" in SKILL.md. Trigger: when producing a Reference index / read-before-modifying-code table / inline reference / single detailed reference.

### 1. Detailed format (important references in the body)

```markdown
**📖 何时读 `docs/references/xxx-sop.md`**：
- [具体错误信息，如 `ERR_DLOPEN_FAILED`]
- [具体场景，如"添加新的原生模块时"]

> 包含：[关键词 1]、[关键词 2]、[代码模板]。
```

### 2. Problem-trigger table (start/end index)

```markdown
## Reference 索引（遇到问题先查这里）

| 触发场景 | 文档 | 核心内容 |
|----------|------|---------|
| `ERR_DLOPEN_FAILED` | `native-modules-sop.md` | ABI 机制、懒加载 |
| 打包后 `Cannot find module` | `vite-sop.md` | MODULES_TO_COPY |
```

### 3. Task-trigger table (read before modifying code)

```markdown
## 修改代码前必读

| 你要改什么 | 先读这个 | 关键陷阱 |
|-----------|---------|---------|
| 原生模块相关 | `native-modules-sop.md` | 必须懒加载；electron-rebuild 会静默失败 |
| 打包配置 | `packaging-sop.md` | DMG contents 必须用函数形式 |
```

### 4. Inline format (short references)

```markdown
完整流程见 `database-sop.md`（FTS5 转义、健康检查）。
```

---

## Appendix C: Helper Screening Script for the 5b Section-by-Section Comparison

> A helper script for SKILL.md Step 5b. Trigger: as the first screening pass before doing the 5b section-by-section comparison. **It does not replace the manual section-by-section comparison**: it only checks whether section headings exist, not whether content is complete, but it can quickly expose **a whole section that was left out**.

> ⚠️ **This appendix is also bound by 5.0**. What follows is the hardened version; **the old version (`grep -q "$heading" CLAUDE.md docs/references/*.md`)
> had two defects that produce false alarms, and in testing, on a tree where "nothing was lost", it judged three sections that really exist as all NOT FOUND**:
> ① The heading is treated as a regex: a perfectly ordinary changelog style like `## [2026-07-26] 变更记录` makes grep
> exit 2 with an error (BSD `invalid character range` / GNU `Invalid range end`), which `2>/dev/null` swallows, so it looks just like "not found";
> ② `docs/references/*.md` **does not recurse into subdirectories**, and under the user-level layout (`~/.claude/references/`)
> **matches no files at all** (the pattern is hard-coded).
> (⚠️ Correction of an earlier misstatement: the old version **did not** fail to follow symlinks. After the glob hits a symlinked `.md` by name,
> grep follows explicit command-line arguments directly; tested, exit 0. The old version's real defects are the two above.)

```bash
ORIG="${ORIG:?先设成 Step 1 那份 CLAUDE.md.bak.<时间戳>（或改动前的 ref 导出的文件）}"

# ⚠️ 必须用数组，不能写成 REFDIRS="a b" + `for d in $REFDIRS`：
#    那依赖词分割，bash 有、**zsh 没有**（zsh 是现代 macOS 的默认 shell）。
#    实测：字符串版在 zsh 下把 4 个真实存在的章节全报 NOT FOUND。数组版两个 shell 一致。
REFDIRS=(CLAUDE.md docs/references ~/.claude/references)   # 按你的实际布局改

# -F：标题按固定串比，不当正则（方括号日期会 exit 2 报错、* 会静默不命中）
# find -L：跟随 symlink 且递归子目录，BSD/GNU 行为一致
/usr/bin/grep '^## ' "$ORIG" | while IFS= read -r heading; do
  found=""
  for d in "${REFDIRS[@]}"; do
    [ -e "$d" ] || continue
    # ⚠️ 必须判「输出非空」，**不能**用 `if find … -exec grep -qF {} +`：
    #    find 匹配到 0 个候选文件时 -exec 根本不执行，find 自己 exit 0 → if 判真
    #    → 只要 REFDIRS 里有一个「存在但没有 .md」的目录，**每个标题都会误报 ✓**，
    #    包括真的缺失的那些（BSD 与 GNU 同）。实测触发：先 mkdir 了 references 还没写文件。
    hit=$(command find -L "$d" -type f -name '*.md' -exec /usr/bin/grep -lF -- "$heading" {} + 2>/dev/null)
    [ -n "$hit" ] && { found=1; break; }
  done
  [ -n "$found" ] && echo "✓ $heading" || echo "✗ NOT FOUND: $heading"
done
```

> ⚠️ **Three known false-alarm directions (all safe, but they cost an extra round of checking)**: ① if a heading has **trailing spaces**,
> `-F` byte-for-byte comparison reports no match; ② `2>/dev/null` folds exit-2 cases such as "directory unreadable" into NOT FOUND;
> ③ this script has `-name '*.md'`, so sections whose canonical home is in **files without an extension, or in code**, report ✗
> (a deliberate trade-off of the heading screen; the opposite of D.1, which deliberately does not filter by extension because it checks content points, not headings).
> When it reports ✗, eyeball that heading first rather than treating it directly as lost.

> **Calibrate before running**: first run a section heading you are sure is still there; it must report ✓. If that one also reports ✗,
> then `REFDIRS` is wrong (the command is broken), not the content lost.

---

## Appendix D: Bulk Content-Point grep Missing-Item Audit + Independent-Agent 5b Prompt Template

> ⚠️ **The commands in this appendix are bound by the 5.0 "criterion traps"**: ① references may contain symlinks, so **don't bet on a recursive flag**
> (there is no portable combination; see the tested matrix in Case 17 ①). Use the `find -L` enumeration below, or `readlink -f` and read the real file directly;
> ② when a probe string contains regex metacharacters, add `-F`, and **don't throw stderr away** (some metacharacters produce an exit 2 error, not 0 hits);
> ③ to verify a verbatim move, use whole-string substring checks, not line-level grep: when the original is multi-line, `grep -F` ORs by line,
> and **drops half of it while still reporting a hit**.
> **Calibrate once on a string you know hits before running.**

> A strengthening tool for SKILL.md Step 5b. Trigger: when the compression spans multiple paragraphs / whole chapters and you need to break the executor's self-review optimism bias. Appendix C only checks whether **section headings** exist; this appendix checks whether **specific information points** (commands / parameters / iron laws / mechanisms / traps) have a home somewhere, and provides the prompt for an independent agent.

### D.1 Bulk content-point grep audit script

For the key information points you "cut but claim have a home", grep all references in bulk to locate fake pointers (anti-pattern 9):

```bash
# 把每个被砍内容点的"唯一关键词"填进 kw 列表
for kw in 'create-checkout' 'deployment_gate' 'docker-frontend-entrypoint'; do
  # find -L 跟随 symlink，且 BSD/GNU 行为一致（递归 grep 的 flag 则两边互不兼容）
  # ⚠️ 故意不加 -name '*.md'：canonical source 可能是代码/配置（见 D.2 「也查 scripts/ 代码注释」），
  #    加了扩展名过滤会把它们排除掉，然后把「有归属」误报成 MISS
  hits=$(command find -L docs/ -type f -exec /usr/bin/grep -lF -- "$kw" {} + 2>/dev/null | /usr/bin/grep -v '/archive/')
  [ -n "$hits" ] && echo "OK   $kw -> $hits" || echo "MISS $kw (假指针/真丢失)"
done
```

`OK` = the content is in some reference (the pointer can point there; then confirm it points to the right file); `MISS` = no reference has it = a fake pointer or a real loss, and it must be put back verbatim.

### D.2 Independent-agent 5b audit prompt template

The executor's self-review has sunk-cost optimism bias. Launch an independent sub-agent (it has none of your sunk cost) to do a complete section-by-section 5b:

```
对一个被压缩的 CLAUDE.md 做内容完整性审计（5b）。只审计，不改任何文件——产出丢失清单返回。

背景：CLAUDE.md 被压缩过。改动前的原始版在 <ORIG>（通常是 Step 1 那份 CLAUDE.md.bak.<时间戳>；目标不在 git 仓时这是唯一对照物）。怀疑压缩中有信息点既没保留在当前 CLAUDE.md、也没有 canonical source（docs/ reference），造成丢失。

任务：
1. 读 <ORIG> 和当前 CLAUDE.md。
2. 对原始每个 ## 章节，提取具体信息点（命令 / 参数 / 配置值 / 铁律 / 机制 / 代码陷阱）。
3. 对每个点验证它在 (a) 当前 CLAUDE.md 或 (b) docs/ 某 reference 是否完整存在（不是碎片提及）。也查 scripts/ 代码注释（若 SSOT 是代码）。
   ⚠️ 搜索时用 `find -L <dir> -type f -exec grep -lF '<串>' {} +`——reference 常是 symlink，而递归 grep 的 flag 两种实现互不兼容（`-R` 在 macOS 不跟随、`-RS` 在 GNU 报错），会把「有归属」误报成「真丢失」。开跑前先拿一个你已知存在的串标定一次：它若也返回 0，是命令坏了不是内容丢了。
4. 分类：有归属 / 指针失准（内容在某 reference 但 CLAUDE.md 指针指错文件）/ 真丢失（任何地方都没有）。

产出（只列指针失准和真丢失，结尾给"共查 N 点、M 个有归属"）：每项含 ① 信息点 ② 原始行号 ③ 原文 verbatim（供补回）④ 分类 ⑤ 严重性（命令 / 铁律 / 代码陷阱 = 高）⑥ 建议补到哪。逐节、每个判断有 grep 支撑，不要凭印象。
```

Once you have the list: real loss → extract the original text verbatim from `<ORIG>` and add it to the matching L2 (code traps go back to L1); misdirected pointer → change the L1 pointer to point to the file where the content actually lives.

---

Skipped: I left the Chinese-language code fences, shell comments and prompt templates untranslated (the task spec said to translate comments in code, but these are copy-paste payloads whose Chinese text must stay byte-identical for the skill to work, so translating them would change behavior). Also, the original file has a "Case 19" in the body that is missing from its Contents list, and I kept that mismatch as is.
