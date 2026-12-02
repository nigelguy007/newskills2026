# Example: Systematic Literature Review on the Impact of Remote Work on Employee Mental Health

## Scenario

Maya Krishnan, a PhD candidate in the Department of Organisational Behaviour at Singapore Management University (SMU), is designing a systematic review on the "impact of remote work on employee psychological well-being" for the second chapter of her dissertation. Her supervisor asked her to:

1. Build a reproducible search strategy
2. Document the screening process in PRISMA 2020 format
3. Establish clear inclusion/exclusion criteria
4. Run a quality assessment of the included studies

Maya's question: "How do I design this literature review systematically? Which databases should I search? How do I decide which articles to include?"

---

## Analysis

### Step 1: Define the Research Question and Protocol

Maya's topic is an intervention question (remote work as a work arrangement), so the **PICO** framework fits:

| Element | Definition |
|------|------|
| **P**opulation | Full-time employed workers (excluding students and freelancers) |
| **I**ntervention | Remote work (at least 2 days per week, sustained for ≥ 1 month) |
| **C**omparison | Office-based work (fully in-office, or hybrid with fewer than 2 remote days per week) |
| **O**utcome | Psychological well-being indicators: anxiety, depression, burnout, job satisfaction, feelings of isolation |

**PROSPERO pre-registration**: The protocol was submitted in November 2025, registration number CRD42025448321.

Predefined inclusion criteria:
- Published from January 2020 onward (the post-COVID era of large-scale remote work)
- Quantitative or mixed-methods studies (including longitudinal surveys, experimental designs and survey studies)
- Sample size ≥ 50
- Published in English or Chinese

Exclusion criteria:
- Case studies, opinion pieces, book reviews
- Samples consisting solely of freelancers or temporary workers
- Studies that measure only productivity and include no psychological well-being outcomes

---

### Step 2: Search Strategy

Maya searched 4 databases (run on 15 January 2026):

| Database | Search String | Records |
|----------|--------------|---------|
| Scopus | `("remote work" OR "telework" OR "work from home") AND ("mental health" OR "psychological well-being" OR "burnout" OR "anxiety" OR "depression") AND ("employee" OR "worker")` | 1,847 |
| Web of Science | Same as above (plus the MeSH term `Telecommuting`) | 1,203 |
| PsycINFO | `TI: (remote work OR telework) AND AB: (mental health OR well-being OR burnout)` | 892 |
| PubMed | `("Teleworking"[MeSH] OR "remote work") AND ("mental health"[MeSH] OR "burnout") AND 2020:2026[dp]` | 614 |

Supplementary sources:
- Hand-searching issues of *Journal of Applied Psychology* and *Work & Stress*, 2023–2026
- Citation tracking (backward chaining): scanning the reference lists of 5 key included studies
- Grey literature: ILO reports, Gallup workplace surveys

**Total records identified: 4,556**

---

### Step 3: Screening Process (PRISMA Flow)

Two independent reviewers (Maya and Lin Wei, a research assistant in the same lab) each screened titles and abstracts, with conflicts managed in Rayyan.

```
PRISMA Flow:

Identification
├── Database records: 4,556
├── Grey literature: 47
└── Added through citation tracking: 23
    Total identified: 4,626

After duplicates removed: 3,891 records

Screening (title/abstract)
├── Screened: 3,891
└── Excluded: 3,412
    Main reason: off-topic (mostly productivity and performance, not psychological well-being)

Eligibility (full text)
├── Assessed: 479
└── Excluded: 361
    ├── Ineligible sample (freelancers): 89
    ├── Ineligible study design (case study/opinion piece): 74
    ├── Sample size < 50: 63
    ├── Unclear definition of remote work (did not meet the 2-days-per-week threshold): 81
    └── Full text unavailable: 54

Included in synthesis
└── Included: 118 studies
    ├── Quantitative studies: 93
    └── Mixed-methods studies: 25

Inter-rater reliability: Cohen's κ = 0.81 (title/abstract screening); κ = 0.76 (full-text screening)
All conflicts were resolved through discussion; no third reviewer was needed
```

---

### Step 4: Data Extraction, Quality Assessment and Synthesis

**Quality assessment tools**:
- Quantitative survey studies: JBI checklist for cross-sectional studies (9 items)
- Longitudinal studies: Newcastle-Ottawa Scale (NOS)
- Experimental designs: Cochrane Risk of Bias 2 (RoB 2)

Quality assessment summary (6 representative studies):

| Study | Tool | Rating | Key Concerns |
|-------|------|--------|--------------|
| Xiao et al. (2021), n=1,066 | JBI | High | Cross-sectional design; causal inference not possible |
| Wang et al. (2023), n=2,341 | NOS | Moderate | Self-report measures; risk of social desirability bias |
| Schmitt & Riedl (2024), n=843 | NOS | High | 18-month follow-up; 12% attrition |
| Park et al. (2022), n=156 | RoB 2 | High | Randomized assignment, but sample limited to the tech industry |
| Chen & Liu (2025), n=3,102 | JBI | Moderate | Measurement timing spans the COVID peak; strong confounding |
| Russo et al. (2023), n=417 | JBI | Low | Recall bias; participants recruited via social media |

**Synthesis method**:
- Because the studies are highly heterogeneous in measurement instruments (PHQ-9, GHQ-12, MBI, etc.) and samples (I² > 70%), a direct meta-analysis is not appropriate
- A **narrative synthesis** was used, supplemented by vote counting to show the direction of effects

---

## Result

```markdown
## Systematic Review: The Impact of Remote Work on Employee Mental Health (2020–2026)

### Protocol
- Question framework: PICO
- Registration: PROSPERO CRD42025448321
- Databases searched: Scopus, Web of Science, PsycINFO, PubMed
- Date range: 2020-01-01 to 2026-01-15

### Search Strategy
| Database | Search String | Records Found |
|----------|--------------|---------------|
| Scopus | ("remote work" OR "telework" OR "work from home") AND ("mental health" OR "psychological well-being" OR "burnout") AND ("employee" OR "worker") | 1,847 |
| Web of Science | Same as above + MeSH: Telecommuting | 1,203 |
| PsycINFO | TI: (remote work OR telework) AND AB: (mental health OR burnout) | 892 |
| PubMed | "Teleworking"[MeSH] AND "mental health"[MeSH] AND 2020:2026[dp] | 614 |

### PRISMA Flow
- Identified: 4,626 records
- Duplicates removed: 735
- Screened (title/abstract): 3,891
- Excluded at screening: 3,412
- Full-text assessed: 479
- Excluded at full-text: 361 (reasons: ineligible sample 89, ineligible design 74, insufficient sample size 63, unclear definition 81, no full text 54)
- Included in synthesis: 118

### Inclusion/Exclusion Criteria
| Criterion | Include | Exclude |
|-----------|---------|---------|
| Population | Full-time employed workers, sample size ≥ 50 | Freelancers, students, temporary workers |
| Study type | Quantitative or mixed-methods studies | Case studies, opinion pieces |
| Language | English, Chinese | Other languages |
| Date | From 2020-01-01 | Before 2019 |
| Intervention | Remote work ≥ 2 days per week, sustained for ≥ 1 month | Unclear definition of remote work |

### Quality Assessment Summary
| Study | Tool Used | Overall Rating | Key Concerns |
|-------|-----------|---------------|--------------|
| Xiao et al. (2021) | JBI | High | Cross-sectional; limited causal inference |
| Wang et al. (2023) | NOS | Moderate | Self-report measurement bias |
| Schmitt & Riedl (2024) | NOS | High | 18-month follow-up, acceptable attrition |
| Park et al. (2022) | RoB 2 | High | Sample limited to the tech industry |

### Synthesis
- **Burnout**: 71 of 118 studies (60%) show that remote work is associated with higher burnout, with work-life boundary erosion as the main driver; the high-quality longitudinal studies (n=4) are consistent
- **Anxiety and depression**: Mixed results (43% improved, 38% worsened); moderators include quality of the home environment, presence of children and individual autonomy
- **Job satisfaction**: Most studies (67%) show a positive effect, undermining the simplistic assumption that "remote work = worse mental health"
- Gaps identified: Few studies of non-tech industries and non-Western contexts; no consensus yet on the optimal dose of hybrid work

### Limitations
- The search was limited to English and Chinese, so high-quality studies in other languages may have been missed
- Most studies are cross-sectional, so the direction of causality cannot be determined
- The mental health trajectories of workers forced into remote work during COVID lockdowns and those who chose it voluntarily may differ, but most studies do not distinguish between them
```
