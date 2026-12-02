---
name: med-education
description: Guides education news on school policy, research findings, campus events, and student data from policy documents, papers, and interviews, requiring effect sizes, sample demographics, and minor-privacy protection. Use when the user says "write up this education story", "turn this PISA report into news", or "interpret this education study".
metadata:
  category: WP-50 Mass Communication
  tags:
  - news
  - journalism
  - education-news
  - research-methodology
  - media-ethics
license: MIT
---

## When to use

- A study abstract on teaching outcomes needs a news piece that reports its effect size.
- A Ministry of Education policy or curriculum reform needs coverage with stakeholders and costs.
- A campus incident involving students must be deidentified before publication.

# Education News Reporting

> **This skill specializes med-news-reporter for the education beat.** Read med-news-reporter first for the general 6-step workflow (type selection, material audit, fact-check, balance, ethics, literacy). This file adds **education-beat-specific discipline** on top: research evidence auditing, demographic integrity, effect-size verification, and education-law red lines (Taiwan's Protection of Children and Youths Welfare and Rights Act (兒少法), teacher privacy, curriculum interpretation).

## Overview

Distilled from education-journalism curricula at Spencer Foundation, Education Writers Association (EWA), Columbia Journalism School (Education Track), and Taiwan educational institutions (National Taiwan Normal University (師大) journalism education track, NTU journalism education reporting). Covers four main education-news sub-types: **policy reform / research findings / campus events / student data**.

```
IRON LAW: Effect Size + Population, Not Just "Research Shows"

Education research is widely sensationalized into "study finds X improves Y by Z%".
The LLM tendency is to lead with the headline effect and skip the methodology footer.
Instead: always report (a) effect size (Cohen's d, NNT, % point change), (b) sample size
and demographic (N=500 Taiwan Grade 4, etc.), (c) replication status (single study vs
meta-analysis vs unpublished), (d) source funding (ministry, private foundation, etc.).

This is not optional. A study with d=0.08 is "statistically significant" but educationally
meaningless; a study of 35 suburban Grade 5 students cannot generalize to national policy.
Readers must have this context to judge whether the news is real improvement or noise.

Default LLM failure mode: "A new study shows bilingual education boosts test scores by 12%"
(leading effect, no Cohen's d, no sample demographic, no replication context).

Correct: "A 2024 study of 240 Grade 4 students in Taipei bilingual programs found a 0.6
standard-deviation improvement in reading (Cohen's d=0.6), sustained in a follow-up cohort
but not replicated in rural schools. The National Taiwan University research was funded by
the Language Ministry. Previous international meta-analyses show effect sizes ranging d=0.2
to d=0.5 depending on classroom intensity."
```

Why this is non-obvious: the headline % is true, the study is real, the writing flows naturally — but the reader cannot judge whether the news is a meaningful education breakthrough or a statistically-significant artifact of a small, unrepresentative sample. This is how education policy gets made on bad evidence.

**Rationalization Table — these justifications DO NOT override the Iron Law:**

| Claude might think... | Why it's still a violation |
|---|---|
| "The abstract says 'significant improvement', that's enough" | Significance ≠ effect size. A p < 0.05 with N=1,200 and d=0.08 is real but educationally trivial. Always convert to effect size or NNT. |
| "Adding methodology details makes the story less punchy" | Punchy ≠ misleading. A "punchy" headline with no effect-size footer is how bad education policy gets funded. The footer is the story. |
| "It's a meta-analysis, so the effect is robust" | Meta-analyses vary wildly (d=0.1 to d=0.6). Always report the range and heterogeneity, not just the aggregate mean. |
| "The paper is from Stanford/MIT, it must be credible" | Source prestige is not methodology. Stanford studies of n=42 still need effect-size footnotes. Cross-check the paper's own limitations section. |
| "The policy maker said it works, so it's fine" | Policy makers have incentive to overstate. Cite the independent evaluation's effect size, not the policy maker's claim. |
| "Single school case studies are human-interest, not policy claims" | Correct. Mark them as anecdote ("one teacher's experience") not systemic trend. "One school tried X and saw better writing" ≠ "X improves writing" |

---

## When to Use

**Trigger conditions:**
- User supplies education material — Ministry of Education (教育部) news, campus incidents, education research paper abstracts, curriculum reform announcements, admissions statistics, teacher interviews, student performance data — and asks for a news piece.
- User asks for "education news" / "campus reporting" / "education research news" / "education policy story" / "campus event coverage" / "student achievement news".
- User paraphrases: "write an education policy news piece", "turn this campus incident into a report", "help me interpret this PISA ranking", "draft an article on this research finding".

**Input signals:**
- Named schools, students (or deidentified cohorts), educators, education institutions, student data, curriculum changes, test scores, research findings.
- Education-specific terminology: Ministry of Education (教育部), National Academy for Educational Research (國教院), top universities (頂大), National Federation of Teachers Unions (全教總), Comprehensive Assessment Program for Junior High School Students (會考), General Scholastic Ability Test (學測), 108 Curriculum Guidelines (108 課綱), advancement rate (升學率), GPA, PISA, effect size.

**When NOT to use:**
- School / education institution press release in the institution's own voice → use `pr-press-release`.
- Teacher training / pedagogy guidance / school-internal communication → use `tech-teaching` or domain-specific skill.
- Student recruitment / marketing ("discover our innovative bilingual program") → use `mkt-*`.
- Pure curriculum design or lesson-planning → out of scope for journalism.

---

## Methodology

### Step 0: Defer general workflow to med-news-reporter

Read or have already loaded `med-news-reporter` for: material audit, fact-checking, source-strength tagging, balance principle, media-ethics check, media-literacy self-check. **Do not re-implement those steps here.** This file specializes Steps 1–3, adds education-specific Step 3.5 (Research Evidence Audit), and modifies Step 4 (ethics) to include education-specific red lines.

### Step 1: Classify the education-story sub-type

| Sub-type | Signals | Sub-template focus |
|----------|---------|-------------------|
| **Policy reform** | Ministry of Education announcements, curriculum reform, exam system changes, education funding, teacher compensation | Policy text + affected stakeholders (students/teachers/parents) + evidence of impact (if any) + cost source |
| **Research findings** | Paper abstracts, releases from research institutions, effectiveness studies, experimental interventions | Effect size + sample demographic + replication status + funding + limitations |
| **Campus events** | Campus incidents, student performance, teacher commendations, school features | Deidentify minors; verify with school; avoid generalizing single case to "trend" |
| **Student data / achievement** | Advancement rates, exam rankings, PISA / TIMSS results, learning outcome statistics | Define the metric (advancement rate (升學率) vs admission rate (錄取率) vs application success rate (申請成功率)); cite official source; note demographic skews |

If ambiguous, **ask the user** — do not guess.

### Step 2: Source vetting & demographic tagging

**Every education claim involving data or outcomes must carry demographic context** at first mention:

- ❌ Vague: "Research shows that bilingual education improves reading scores."
- ✅ Specific: "A 2024 study by National Taiwan University of 240 fourth-grade students in Taipei bilingual classes found reading scores improved by 0.6 standard deviations (Cohen's d=0.6)."
- ✅ With limitation: "The study's sample was limited to urban bilingual classes; the effect was not replicated in a rural pilot."

**Education source tier tagging** (extends med-news-reporter):

| Tier | Examples | Treatment |
|------|----------|-----------|
| **Public education data** | Ministry of Education statistics, official PISA / TIMSS reports, Joint Entrance Committee (聯招中心) data | Direct citation; verify source year + calculation method |
| **Institutional official** | School spokespersons, education bureau directors, university executive secretaries | Name + title; note if statement is preliminary vs final |
| **Researcher / academic paper** | Paper abstracts, the researchers themselves, education research institutions | Always extract effect size + sample + replication from paper, not author's summary |
| **Teacher / student** | Named educators, named or deidentified students | Protection of Children and Youths Welfare and Rights Act (兒少法) §69; parental consent; no name + school combo |
| **Interest group** | Teachers' unions, parent groups, education accreditation bodies | Identify stake; separate fact claims from advocacy positions |

### Step 3: Education-specific risk check

Beyond med-news-reporter's general ethics check, add:

1. **Protection of Children and Youths Welfare and Rights Act (兒少法) §69** — do NOT disclose name + school + identifying details of minors:
   - ❌ "12-year-old Wang Xiaohua, who attends Example Junior High School"
   - ✅ "a 12-year-old girl" / "a fourth-grade boy at Example Junior High School" (without a name)
   - Even with parental consent, err toward deidentification.

2. **Confusion of advancement rate (升學率) / admission rate (錄取率) definitions**:
   - "Advancement rate (升學率)" (share entering higher education) ≠ "admission rate (錄取率)" (share of applicants admitted) ≠ "application success rate (申請成功率)" (number of applicants ÷ number admitted)
   - Always cite official source (Joint Entrance Committee (聯招中心), Ministry of Education) and definition. If ambiguous in source, flag as `[待查證: 升學率定義]`.

3. **Overextension of research results (Goodhart's Law)**:
   - "One school improved writing with Method X" does not support "Method X should be national policy".
   - "PISA ranking rose 1 position" does not support "reform worked" (within error margin; trends matter more than rank).
   - Mark speculative cause-effect as conditional: "if..." / "may" / "before rolling out nationwide, further validation is needed".

4. **Permission for teacher interviews**:
   - Teachers employed by schools usually need school approval to speak publicly.
   - "Said in the interview" needs confirmation: did the school grant permission? Mark risk if unclear.

5. **Campus privacy and research ethics**:
   - Classroom data (test scores, attendance, behavioral notes) may contain PII.
   - Educational research on students requires IRB approval or school consent + parental consent.
   - If data source unclear, ask before citing.

### Step 3.5: Research Evidence Audit (education-specific addition)

For every research-based claim, extract and verify:

1. **Effect size**: Convert headline claim to Cohen's d, odds ratio, percentage point change, or NNT (number needed to treat).
   - If not in abstract, read Methods + Results. If absent, flag as `[待查證: 效果量統計值]`.
   - Benchmark: education interventions with d < 0.2 are weak; d > 0.5 are strong.

2. **Sample size and demographic**:
   - Who? (Grade level, school type, region, SES if known, language background for language research).
   - How many? (N = total sample size).
   - If N < 50 or sample is non-representative (private urban school, bilingual cohort only), note as "preliminary evidence" or "context-specific".

3. **Replication and consistency**:
   - Is this a single published study, a pre-print, a meta-analysis, or a series of replications?
   - If single study: "a study found" not "studies show".
   - If meta-analysis: report heterogeneity (I²), range of effect sizes across studies, and which studies drove the mean.

4. **Funding and conflict of interest**:
   - Who paid for the research? (Ministry, private foundation, school, textbook company?).
   - Relevant conflict (e.g., a bilingual-program-company-funded study of bilingual-program effectiveness has incentive skew).
   - Disclose in piece: "The research was funded by [source]" or include in demographic tag.

5. **Publication status**:
   - Peer-reviewed journal > preprint > press release > blog.
   - If data is unpublished or under review, note explicitly: "preliminary findings" / "not yet peer-reviewed".

---

## Output Format

Use the med-news-reporter base format, with these education additions to the meta footer:

```markdown
[Headline / sub-headline / body paragraphs per med-news-reporter]

---

**稿件類型** (Article type): Education policy news / Research news / Campus event / Admissions news
**字數** (Word count): approx. XXX
**消息來源層級** (Source tiers): Ministry of Education public data N / Named educators N / Research papers N / Schools N / Interest groups N / Students/parents N
**教育專業檢核** (Education professional checks):
- Demographic completeness (人口統計完整性): ✅ / ⚠️ (list gaps: sample size / region / grade / family background)
- Effect-size audit (效果量稽核): ✅ / N/A / ⚠️ (report Cohen's d / percentage points / other metric + sample)
- Replication status (研究複製狀態): ✅ / ⚠️ (single study vs later replication vs meta-analysis)
- Protection of Children and Youths Welfare and Rights Act (兒少法) §69 protection: ✅ / ⚠️ (no name + school combination / data deidentified)
- Advancement rate definition clarified (升學率定義澄清): ✅ / N/A / ⚠️ (list the definition used and its source)
**經費與利益揭露** (Funding and interest disclosure): [research funding source, stakeholders]
**待查證事項** (Items to verify): ...
**倫理 / 識讀檢核摘要** (Ethics / literacy check summary): [footer from med-news-reporter Steps 4-5]
```

---

## Examples

### Good Example

**Scenario:** User supplies (a) a 2024 summary of a textbook reading-comprehension study from the National Academy for Educational Research (國家教育研究院) (sample of 640 sixth-grade students in central Taiwan), comparing a newly edited textbook against the old edition, with Cohen's d=0.45, 95% CI [0.28, 0.62]; (b) the Ministry of Education's press release response; (c) a comparison with similar past studies from CommonWealth Parenting (親子天下) and The Reporter (報導者). Asked to write a 900-word education news piece.

**Analysis:**
1. Step 1: classified as **research findings** (research news), focused on evidence for the effect of the textbook intervention.
2. Step 2: source tier — the National Academy for Educational Research (國教院) paper is Tier 1 (academic); the Ministry of Education press release is Tier 1 (institutional); earlier studies serve as background reference.
3. Step 3: risk check — the sample is sixth-grade elementary students in central Taiwan, no Protection of Children and Youths Welfare and Rights Act (兒少法) issue (the report is already deidentified).
4. Step 3.5 (Research Evidence Audit):
   - Effect size: Cohen's d=0.45 — a medium effect, educationally meaningful.
   - Sample: N=640, sixth graders in central Taiwan — large sample, but limited to one region and one grade level; nationwide rollout requires follow-up validation.
   - Replication status: this is the first study; future work should validate in rural areas.
   - Funding: led by the National Academy for Educational Research (國教院), a neutral source.
5. The output footer flags the effect size, sample demographic, replication status, and the need for follow-up validation.

Result: Readers clearly understand that the reform has supporting evidence (d=0.45), but that the evidence comes from a specific region and grade level, so rollout requires caution and follow-up evaluation.

### Bad Example

**Scenario:** Same input. Writer produces piece that (a) leads with "Textbook reform raises student reading scores by 12%" without effect size or sample context, (b) omits sample demographic ("sixth graders in central Taiwan" → changed to the generic "Taiwanese students"), (c) cites past CommonWealth Parenting (親子天下) findings as "consistent evidence" without reporting that past study had N=85 and d=0.2 (much weaker), (d) removes methodological footer because "it looks clean".

**What went wrong:**
- (a) The "12%" headline is true, but a 12 percentage-point change ≠ Cohen's d of 0.45. Readers cannot judge whether this is meaningful reform or statistical noise.
- (b) Demographic omission makes readers think evidence applies to "all Taiwan students", not "600+ students in Central region". Single-region, single-grade studies do not automatically generalize.
- (c) Treating d=0.45 and d=0.2 as equally "consistent evidence" misleads. The new study is stronger; the historical comparison is less so. Reader needs that hierarchy.
- (d) Removing methodology footer hides the real limitation: this study alone cannot support national policy.

Net: every sentence is technically true, but readers will overestimate the strength of the evidence, which could lead to overly optimistic policy decisions.

---

## Gotchas

- **Rushing to sweeping claims on "a study found"**: a single study without replication does not support sweeping claims. Distinguish "preliminary evidence" (d=0.4, N=240, one school) from "established finding" (meta-analysis, d=0.3-0.5, multiple regions, 5+ studies). If only one study exists, say so.
- **Mixing up advancement rate (升學率), admission rate (錄取率) and application success rate (申請成功率) is a glaring journalistic error**: a "pass rate of 90%" might mean "90% of test-takers were admitted to at least one school" rather than "number admitted ÷ number of places = 90%". Check the public definitions from the Ministry of Education / Joint Entrance Committee (聯招中心); do not guess.
- **PISA ranking shifts of 1-2 places are often within the margin of error**: year-over-year national ranking fluctuations are usually within statistical noise; reform effects need 3-5 years and trend observation, not a single year's ranking. Reporting a trend as a rank is a source of policy insensitivity.
- **"A campus incident" ≠ "an education trend"**: what happens at one school does not represent a nationwide or citywide phenomenon. Do not rewrite "one student wrote a very good novel" as "the 108 Curriculum Guidelines (108 課綱) improved creative writing ability". Mark it as "a single case"; systemic claims require systemic evidence.
- **The risk of teacher interview permission is underestimated**: public school teachers (or those bound by their employment contracts) usually need school approval to speak publicly. Interviewing a teacher directly without the school's knowledge may violate employment rules or civil-servant status restrictions. Confirm beforehand: does the school know? Has it consented?
- **Overlooking Protection of Children and Youths Welfare and Rights Act (兒少法) §69 creates legal risk**: the identity of minors (name, school, address, photos, etc.) must not be disclosed. Even with parental consent, caution is advised, because secondary dissemination cannot be controlled. Use pseudonyms or deidentify students.
- **Failing to disclose research funding sources misleads**: if "a study found bilingual education is superior" does not say it was funded by a textbook company, readers cannot judge bias for themselves. Always state who paid.

---

## References

| File | Purpose | When to read |
|------|---------|--------------|
| `references/sources_and_beats.md` | Education beat news sources, institutions, official databases, key stakeholders | Step 2 source vetting |
| `references/glossary.md` | Education terminology: advancement rate (升學率) vs admission rate (錄取率), 108 Curriculum Guidelines (108 課綱), Comprehensive Assessment Program (會考) vs General Scholastic Ability Test (學測), PISA / TIMSS | When unfamiliar terminology appears |
| `references/ethics_and_law.md` | Protection of Children and Youths Welfare and Rights Act (兒少法) §69, campus privacy, restrictions on teacher speech, deidentification of education data | Step 3 risk check |
| `references/research_evidence_reading.md` | Interpreting effect sizes, sample representativeness, the replication crisis, Goodhart's law in education | Step 3.5 research audit |
| `references/policy_landscape.md` | Overview of Taiwan's education system and recent major reforms (108 Curriculum Guidelines (108 課綱), bilingual policy, declining birth rate) | Background context |

Related skills:
- `med-news-reporter` — general news workflow (this skill specializes it)
- `med-political` — for education-policy stories with strong political dimension
- `stat-hypothesis-testing` — for deep methodological critique of research
- `stat-eda` — exploratory data analysis on education datasets
- `grad-survey-design` — for evaluating educational surveys and sampling
- `hum-source-criticism` — source vetting frameworks

---

## Limitations

- **Does not verify live education databases**: this skill flags claims that need verification; it does not query Ministry of Education statistics, Joint Entrance Committee (聯招中心) live data, or school accreditation records. The operator must verify or supply them.
- **Jurisdictional scope**: legal references (Protection of Children and Youths Welfare and Rights Act (兒少法), Personal Data Protection Act (個資法)) reflect the Taiwan context. For US (FERPA), EU (GDPR), HK, or PRC, the principles still apply but specific statutes differ — substitute jurisdiction-specific references.
- **Not a curriculum-design skill**: judging whether a proposed curriculum is pedagogically sound requires subject-matter expertise beyond this journalism skill. This skill flags research claims; does not evaluate curriculum itself.
- **Effect-size threshold opinions**: guidelines like "d > 0.4 is strong" reflect international benchmarks; Taiwan education ministry may have different policy thresholds. Check ministry guidance for policy-relevant effect-size floors.
- **Education-policy lag**: reforms typically show effects 3-5 years after implementation. Attributing short-term score changes to new policy is common and often wrong. Flag temporal claims carefully.
- **Student recruitment marketing claims** disguised as news: some "education stories" from institutions are low-key marketing. If the piece is originated/heavily promoted by the school being featured, disclose the source relationship.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
