---
name: qinyan-nature-statistics
description: 'Plans, audits and reports statistics for Nature-family papers: experimental units and n, model choice, effect sizes and confidence intervals, multiple comparisons, and Methods and legend text. Use when the user asks ''which statistical test should I use'', ''check my p values'', or ''write the statistics section''.'
license: MIT
---

## When to use

- Defining independent experimental units and avoiding pseudoreplication
- Drafting Methods or figure-legend statistics text for a manuscript
- Auditing reported p values, n and error bars for consistency

# Qinyan (沁言) Nature Statistical Analysis and Reporting

Start from the study design and the estimation target, then choose the model and test. Statistical significance is no substitute for effect size, data quality or scientific meaning.

## Working modes

- `plan`: Before analysis, define the question, experimental unit, primary endpoint, model, corrections and sensitivity analyses.
- `analyse`: When the user supplies data, run a reproducible analysis and keep a record of data processing and diagnostics.
- `audit`: Review existing statistical methods, results, tables and figure legends.
- `rewrite`: When the facts are sufficient, produce paste-ready statistical Methods or Results text.
- `review-response`: Parse the reviewer's statistical questions and give a verification path and the key points of a conservative reply.

Complex clinical trials, regulatory analyses or patient-level decisions must follow the protocol and statistical analysis plan, and be reviewed by a professional statistician.

## Design questions to answer first

1. What are the scientific question and the primary estimand?
2. What is the independent experimental unit, and how is `n` defined?
3. How are biological replicates, technical replicates, subsamples, batches and repeated measures nested?
4. What are the primary and secondary endpoints, groups, time points and covariates?
5. How are allocation, randomization, blinding, inclusion/exclusion, missing data and outliers handled?
6. Which comparisons are pre-specified, and which are exploratory?

When these facts are unclear, do not give a final test selection; use `AUTHOR_INPUT_NEEDED`.

## Workflow

1. **Build a design diagram.** Map out the experimental units, hierarchy, pairing, repeated measures, batches and time structure.
2. **Define the estimand.** State the difference, ratio, slope, association, predictive performance or time effect to be estimated, and its target population.
3. **Audit the data.** Record data types, units, missingness, ranges, duplicates, outliers, exclusions and transformations; keep counts before and after.
4. **Choose the analysis strategy.** Choose the model according to the design, distribution, sample size and estimand, not by normality tests alone. Read [references/analysis-plan.md](references/analysis-plan.md).
5. **Run and diagnose.** Report model assumptions, residual/fit diagnostics, convergence, influential points, multiple comparisons and sensitivity analyses.
6. **Interpret the effect.** Give the effect size, confidence interval and practical significance first, then the exact p value.
7. **Align figures and tables.** Make sure the data level, error bars, asterisks, figure legends and main text match the analysis exactly. Read [references/reporting-and-figures.md](references/reporting-and-figures.md).
8. **Run the reporting audit.** Run `python scripts/reporting_audit.py <file> --context methods|results|legend` on the statistical text.
9. **Deliver reproducibility information.** Provide the analysis code, software versions, random seeds, data dictionary, processing log and unresolved risks.

For experimental units, pseudoreplication and common failure modes, read [references/design-integrity.md](references/design-integrity.md).

## Default output

```text
Statistical scope
- Mode / input / boundary:
- Scientific question and estimand:
- Independent unit and n:
- Design hierarchy:

Analysis specification
- Outcome / predictors / contrasts:
- Model or test:
- Assumptions and diagnostics:
- Multiplicity:
- Sensitivity analyses:

Results
- Effect estimate and uncertainty:
- Exact inferential result:
- Practical interpretation:

Ready-to-paste reporting
[Methods / Results / legend]

AUTHOR_INPUT_NEEDED
- [Factual gaps]

Reviewer-risk note
- [Remaining risks]
```

## Red lines

- Do not fabricate sample sizes, p values, degrees of freedom, intervals, power, software versions, exclusions, randomization or blinding.
- Do not treat cells, fields of view, technical readouts, simulation runs or repeated measurements on the same individual as independent `n` by default.
- Do not use "significant" to mean important, large, causal or biologically relevant.
- Do not claim "no difference" or "equivalence" because p > 0.05, unless the design supports that inference.
- Do not infer a between-group interaction from within-group significant/non-significant differences.
- Do not chase significance by deleting data, changing endpoints, or trying several models and reporting only the best result.
- Do not present exploratory analyses as pre-specified confirmatory analyses.

## Reference routing

| Task | Read |
|---|---|
| Experimental units, nesting, repeated measures, pseudoreplication, missing data and exclusions | `references/design-integrity.md` |
| Estimand, model selection, diagnostics, effect sizes, multiple comparisons and sensitivity analyses | `references/analysis-plan.md` |
| Methods, Results, tables, figure legends and reporting for statistical graphics | `references/reporting-and-figures.md` |

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [LeonChaoX/qinyan-academic-skills](https://github.com/LeonChaoX/qinyan-academic-skills) (commit `df5a498a81e0`), licensed under **MIT**. The original licence text is in `LICENSES/LeonChaoX__qinyan-academic-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
