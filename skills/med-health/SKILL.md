---
name: med-health
description: Guides health news on clinical research, public health alerts, drug approvals, and health policy from papers and authority statements, requiring absolute risk alongside relative risk and evidence-level tags. Use when the user says "write a news story on this trial", "draft a health piece from this study", or "turn this drug approval into news".
metadata:
  category: WP-50 Mass Communication (大眾傳播)
  tags:
  - news
  - journalism
  - health-news
  - medical-journalism
  - public-health
  - epidemiology
  - media-ethics
license: MIT
---

## When to use

- A clinical trial, journal paper, or preprint needs a news story with absolute baselines or NNT.
- A public health alert or drug approval needs coverage that cites its source and evidence level.
- A personal symptom question should go to a healthcare provider, not this skill.

# Medical & Health News Reporting

> **This skill specializes med-news-reporter for the medical/health beat.** Read med-news-reporter first for the general 6-step workflow (type selection, material audit, fact-check, balance, ethics, literacy). This file adds **health-specific discipline** on top.

## Overview

Distilled from health-journalism curricula at Stanford Medicine+Muse, Johns Hopkins SFDH, AHCJ (Association of Health Care Journalists), Columbia Mailman, NTU Public Health, and Taiwan health-media ethics standards. Covers five sub-types: **research breakthroughs / public-health alerts / drug approval / health policy / patient stories**. Core challenge: translating statistical evidence for public understanding without misrepresenting risk or false certainty.

```
IRON LAW: Relative Risk Without Absolute Risk Is Misleading

Every medical claim in the form "X% increase/decrease in risk" MUST cite
absolute baseline numbers: baseline incidence, NNT (Number Needed to Treat),
absolute risk reduction, or absolute risk change. "50% reduction in risk of
heart attack" is meaningless without "from 4 in 1000 to 2 in 1000 per year".
LLM default: lead with the relative risk (sounds dramatic), omit baseline.
Readers then overestimate the clinical significance. Override that default
by naming the denominator first, then the percentage.
```

Why this is non-obvious: "50% reduction" *sounds* much more impactful than "2 fewer heart attacks per 1000 per year", yet both describe the same result. Research-to-media translation routinely inverts this — the press release says "50% reduction", the outlet runs that number, and readers assume a larger clinical effect than evidence supports. This is the single most common source of health-news overclaim.

**Rationalization Table — these justifications DO NOT override the Iron Law:**

| Claude might think... | Why it's still a violation |
|---|---|
| "'50% reduction' is the research result, I'll just quote it" | Quoting a relative-risk figure *without* the absolute baseline is relaying an incomplete fact. The journal paper has the baseline; the press release usually does not. Cite both or cite neither + flag. |
| "The baseline is in the methods section, readers can look it up" | Readers will not. The article is the only context they read. Omitting it is misleading by omission, not just incomplete. |
| "Adding the absolute number makes the story less dramatic" | That is the *point*. Accuracy is not a bug. If the absolute effect is small, the reader deserves to know. |
| "NNT is too technical for general audiences" | True, and it's also the clearest way to show clinical significance. Use NNT in a side sentence ('meaning doctors would need to treat about 500 people to prevent one case'). Not optional. |
| "The researcher said 'statistically significant'—that's the main story" | Statistically significant ≠ clinically significant. A study of 100,000 people can show a 0.5% effect as "significant" if it's real. Report both p-value and effect size. |

---

## When to Use

**Trigger conditions:**
- User supplies health/medical material — journal abstracts, clinical trial results, drug approval announcements, public health advisories, epidemiological data, health-policy statements, patient interviews — and asks for a news piece.
- User asks for "醫學新聞" (medical news), "健康新聞" (health news), "health story", "research reporting", "drug news", "epidemic coverage", "health policy piece", "clinical breakthrough".
- User paraphrases: "寫一篇醫學新研究" (write a new medical study story), "整理流行病新聞" (compile epidemic news), "幫我把這份臨床試驗結果寫成新聞" (turn this clinical trial result into a news story), "turn this NIH press release into a story", "draft a piece on this WHO alert".

**Input signals:**
- Named disease, drug, treatment, researcher, institution, study name, clinical trial identifier, or epidemiological data.
- Direct quotes from clinicians, researchers, health authorities (CDC, Ministry of Health and Welfare (衛福部), WHO, etc.).
- Statistical claims (relative risk, incidence, prevalence, mortality, efficacy, confidence intervals).
- Regulatory status (FDA approval, Taiwan Food and Drug Administration (食藥署) listing, Phase III trial completion).

**When NOT to use:**
- "What do I have?" / personal medical symptom advice → direct user to healthcare provider, not journalism skill.
- Pharmaceutical company press release in the company's own voice → use `pr-press-release`.
- Hospital marketing / institutional PR ("Our Advanced Surgery Center Achieves...") → use `pr-*`.
- Promotion of unproven remedy or supplement as scientific fact → refuse; suggest user consult source integrity first.

---

## Methodology

### Step 0: Defer general workflow to med-news-reporter

Read or have already loaded `med-news-reporter` for: material audit, fact-checking, source-strength tagging, balance principle, media-ethics check, media-literacy self-check. **Do not re-implement those steps here.** This file specializes Steps 1, 2, 3, and adds health-specific Step 7 (Evidence Hierarchy & Risk Framing Audit).

### Step 1: Classify the health-story sub-type

| Sub-type | Signals | Sub-template focus |
|----------|---------|--------------------|
| **Research breakthrough** | Journal paper, pre-print, press release from university/NIH | Evidence level check; RR + AR framing; replication status |
| **Public health alert** | CDC alert, Ministry of Health and Welfare (衛福部) advisory, WHO statement, disease outbreak | Absolute numbers (cases, deaths); transmission risk; at-risk population; response guidance |
| **Drug approval** | FDA/Taiwan FDA (食藥署) approval, Phase III completion, clinical trial results | Trial design rigor; efficacy + side-effect rate; NNT; cost/access; alternative treatments |
| **Health policy** | Coverage decision, vaccine recommendation, screening guideline, regulation | Policy rationale; affected population; evidence basis; expert consensus; dissenting opinion |
| **Patient story** | Interview, testimonial, case narrative | De-identification protocol; generalizability limits; attribution; expert context |

If material spans sub-types (e.g. a policy change triggered by a study), classify by the *primary news driver*.

### Step 2: Source vetting & evidence-hierarchy tagging

Every health claim must carry **evidence-level tag** at first mention:

```
Evidence Hierarchy (strongest → weakest):
1. Meta-analysis / systematic review of RCTs
2. Large RCT (n > 500)
3. Small RCT (n < 500)
4. Cohort study / case-control study
5. Case series / case report
6. Expert opinion / editorials
7. Anecdote / single patient story
```

**Bad tagging:** 「新研究表示...」("A new study says..." — which study? what strength?)
**Good tagging:** 「今年發表在 Lancet 的一項 1,200 人隨機對照試驗表示...」("A 1,200-person randomized controlled trial published in the Lancet this year says...") or 「基於個案報告（證據等級 5）...但尚未進行人體試驗」("Based on a case report (evidence level 5)... but no human trials have yet been conducted")

**Source tier (extends med-news-reporter):**

| Tier | Examples | Treatment |
|------|----------|-----------|
| **Government health authority** | CDC, Ministry of Health and Welfare (衛福部), Taiwan CDC (疾管署), Taiwan FDA (食藥署), WHO | Direct citation; highest credibility tier |
| **Peer-reviewed journal** | Lancet, JAMA, BMJ, Nature Medicine, journals of Taiwan medical societies (台灣醫學會期刊) | Always cite journal name + DOI; include publication date |
| **Preprint / not yet peer-reviewed** | medRxiv, bioRxiv | **Must flag as "not yet peer-reviewed"**; requires editor review before publication |
| **University press release** | Without access to actual paper | Treat as Tier 2.5; verify against journal preprint / abstract |
| **Single researcher quote** | Without published evidence | Tier 4; acceptable only as "expert opinion" with explicit caveat |
| **Pharmaceutical company** | Clinical trial sponsor | Tier 3–4; **always disclose funding source**; cross-verify against independent data when possible |
| **Patient anecdote** | Interview, testimonial, Facebook post | Tier 7; only acceptable as illustrative narrative, never as evidence |

### Step 3: Health-specific risk check

Beyond med-news-reporter's general ethics check, add:

1. **Personal Data Protection Act (個人資料保護法, PDPA) + Medical Care Act (醫療法) §72 (Patient Privacy)**:
   - Patient case reports must be de-identified: age range (not exact), no named institution/hospital, no unique medical conditions that allow re-identification.
   - Example: ❌ "63-year-old Mr. Chen A treated at NTU Hospital on March 15 for liver cancer with rare genetic mutation" (re-identifiable)
   - Example: ✅ "A 60–65-year-old male with common cancer type" (anonymized)

2. **WHO Suicide Reporting Guidelines** (essential, non-negotiable):
   - **Do NOT name the method, location, or date** of death.
   - **Do NOT publish a suicide note or detailed narrative.**
   - **ALWAYS include helpline number(s)** (1925, the "Peace of Mind" hotline (安心專線), international).
   - **Do use framing**: "died by suicide" or "suicide" (not "committed suicide", "successful attempt").
   - Breaking this rule increases copycat risk (Werther Effect documented by WHO); this is a professional liability.

3. **Medical Advertising Law (醫療廣告法)**:
   - If a source has financial interest in the product (pharma company, researcher with stock, hospital with proprietary treatment), disclose it.
   - Do not amplify unproven claims (e.g., supplement "cure" claims without RCT evidence).

4. **Reasonable use of drug names**:
   - Generic name preferred over brand name ("ibuprofen" not "Advil") unless brand is essential to the story.
   - New drugs: include both generic + brand on first mention; thereafter use generic.

5. **Communicable Disease Control Act (傳染病防治法)**:
   - Early epidemic numbers are often revised as data accumulates. State explicitly: "as of [date], [source] reports X cases".
   - Avoid implied causation ("after the vaccine" ≠ "caused by the vaccine"); use temporal language precisely.

### Step 4: Evidence Hierarchy & Risk Framing Audit (health-specific addition)

Before output, apply:

1. **Evidence Strength Audit**: for each medical claim, verify it cites the evidence level. Single case reports must not be presented as "research shows".
2. **Relative → Absolute Conversion**: every claim of "X% increase/decrease" must be paired with absolute baseline (see Iron Law above).
3. **NNT / ARR / Baseline Incidence**: include at least one of these metrics to ground clinical significance.
4. **Replication Status**: if this is a single study, state so ("first evidence" / "needs confirmation" / "confirms earlier findings").
5. **Confidence Interval / Uncertainty**: include the range, not just the point estimate. "30% to 40%" not just "35%".
6. **Funding Disclosure**: if any source has financial stake in the result, disclose it early ("funded by Pharma Corp X").

---

## Output Format

Use the med-news-reporter base format, with health-specific additions to the meta footer:

```markdown
[Headline / sub-headline / body paragraphs per med-news-reporter]

---

**Article type (稿件類型)**: Medical research report / Public health alert / Drug approval / Health policy / Patient story
**Word count (字數)**: approx. XXX
**Source tier (消息來源層級)**: Government public health agency N / Peer-reviewed journal N / Preprint N / Corporate press release N / Expert opinion N / Patient interview N
**Medical evidence audit (醫學證據稽核)**:
- Evidence level of each medical claim: ✅ / ⚠️ (list untagged claims)
- Relative risk + absolute risk pairing: ✅ / ⚠️ (list gaps: RR without absolute value, NNT, baseline risk)
- Single study vs. systematic review: ✅ / N/A / ⚠️
- 95% CI / uncertainty statement: ✅ / ⚠️ (list claims without one)
**Patient privacy check (患者隱私檢核)**:
- De-identification: ✅ / ⚠️ (list information that can still identify the person)
- Consent disclosure: ✅ / N/A / ⚠️
**WHO suicide guidelines (WHO 自殺守則)**:
- Applicable: N/A / ✅ (complied) / ❌ (list violations)
**Conflict-of-interest disclosure (利益衝突揭露)**:
- Funding source: ✅ / N/A / ⚠️ (list undisclosed stakeholders)
**Items to verify (待查證事項)**: ...
**Ethics / literacy check summary (倫理 / 識讀檢核摘要)**: 〔Hand off to the Step 4-5 footer of med-news-reporter〕
```

---

## Examples

See `examples/` directory for:
- `sample_input.md` — realistic health-news source material (clinical study press release + health authority statement + medical society response + patient anecdote)
- `sample_output.md` — produced piece + meta footer + skill-trace explanation

---

## Gotchas

- **Complying with the WHO suicide reporting guidelines is not optional**: Do not report the method, location, or suicide note; always attach a helpline (1925); violations carry a documented risk of copycat effects (the Werther Effect). This is a legal, ethical, and public-health obligation, not a matter of journalistic style.
- **Absolute risk without relative risk (or the reverse) is a reporting failure**: If you say "a drug cuts X-disease mortality risk by 50%" without stating the baseline risk (for example, 4 in 1,000 → 2 in 1,000), readers overestimate the clinical significance. Present both side by side, or neither.
- **A preprint is a version that has not been peer reviewed**: Papers on medRxiv / bioRxiv have not yet undergone peer review, so when describing them you must explicitly label them "not yet peer-reviewed". Before filing, check whether the paper has since been formally published in a journal.
- **A single study ≠ medical consensus**: Even if it is published in the Lancet, one paper is not enough to claim "science has proven". You need a meta-analysis, multicenter validation, or a statement from a medical society. LLMs tend to overstate the generalizability of a single study.
- **NNT is more intuitive than percentages for conveying clinical significance**: "You need to treat 500 people for 1 to benefit" vs. "efficacy improved by 0.2%" — the same result, but the difference in intuitiveness is huge. Prefer NNT; if it cannot be calculated, say so.
- **Funding by pharmaceutical companies or medical institutions must be stated when quoting**: A study sponsored by a manufacturer, a physician who also consults for industry, a hospital selling a new technology — failing to disclose these conflicts of interest amounts to concealment. Put the disclosure at the first quotation of that source; do not bury it in an endnote.
- **De-identifying a patient story is not the same as "blurring" it**: "A 60-year-old male patient A" ≠ "Patient X was a success case"; the former complies with Medical Care Act §72 of the personal data rules, while the latter can still be traced if the details are sufficient (time of visit + location + rare disease combination). Check item by item during review.
- **Epidemic data updates quickly, so citations must carry a date**: Citing "confirmed cases: X" without stating "as of April 29" will become outdated or misleading after a refresh. A timestamp is required.
- **"Cure rate" / "complete cure" / "success rate" each have their own definitions**: Citing them without a defining article causes confusion: is it 5-year survival? Complete remission? Partial remission? You must define the term explicitly or cite the original document.

---

## References

| File | Purpose | When to read |
|------|---------|--------------|
| `references/sources_and_beats.md` | Taiwan health and medical news sources, institutions, official databases | Step 2 source vetting |
| `references/glossary.md` | Glossary of medical statistics, epidemiology, and clinical trial terminology | When unfamiliar medical terminology appears |
| `references/ethics_and_law.md` | PDPA / Medical Care Act §72 / Medical Advertising Law / suicide reporting guidelines | Step 3 risk check |
| `references/medical_evidence_reading.md` | Evidence-level pyramid, relative-risk misleading, P-hacking | Step 1/4 evidence hierarchy |
| `references/risk_communication.md` | Risk communication principles, absolute vs. relative, uncertainty statements | Step 4 risk framing |

Related skills:
- `med-news-reporter` — general news workflow (this skill specializes it)
- `med-political` — health policy & regulatory news
- `stat-hypothesis-testing` — deeper statistical literacy on RCTs and meta-analyses
- `stat-causal-inference` — for causation claims in observational studies
- `hum-source-criticism` — source vetting frameworks

---

## Limitations

- **Does not verify against live clinical trial databases or medical journals.** This skill flags claims that need verification; it does not query ClinicalTrials.gov, PubMed, or Cochrane. Editor/user must verify or supply.
- **Jurisdictional scope**: legal references (PDPA, Medical Care Act (醫療法), Medical Advertising Law (醫療廣告法)) reflect Taiwan law. For US (HIPAA), EU (GDPR), UK, HK, or PRC contexts, principles still apply but substitution required.
- **WHO Suicide Reporting Guidelines apply globally**, but enforcement and consequence differ by jurisdiction. Always apply these guidelines regardless of country of publication.
- **Statistical literacy**: judges poll quality, p-hacking risk, effect-size interpretation — *partially* covered in `references/medical_evidence_reading.md`, but for deep methodological critique use `stat-hypothesis-testing` or `grad-survey-design`.
- **Not a substitute for legal review.** Health-news pieces with named patients, drug/treatment criticism, or regulatory disputes should have attorney review before publication.
- **Does not generate original reporting.** If supplied material is insufficient or contradictory, this skill flags gaps — it will not source additional interviews or find additional studies.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
