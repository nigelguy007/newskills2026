# Pre-Review Framework

## Contents

1. Conceptual Value
2. Evidence Integrity
3. Technical Rigor
4. Statistics and Quantitative Conclusions
5. Reproducibility
6. Figures, Text and Presentation
7. Ethics and Transparency
8. Severity Levels

## 1. Conceptual Value

Check:

- Whether the research question is specific and important;
- Whether the advance is a new finding, a new capability, a new resource or a performance improvement;
- Whether the novelty is compared against genuinely related work;
- Whether the broader significance comes from the scientific question rather than journal branding or promotional language;
- Why specialist readers and readers from adjacent fields would care.

Without systematic literature evidence, do not confirm a "first" or absolute originality. Only assess whether the manuscript's current positioning is clear.

## 2. Evidence Integrity

For each major conclusion, ask:

1. Where is the supporting evidence?
2. Is the evidence direct or indirect?
3. Are there key alternative explanations?
4. Can the controls rule out that explanation?
5. Are the limits of the conclusion consistent with the samples, conditions and model?

Distinguish observational, associational, predictive, interventional and mechanistic evidence.

## 3. Technical Rigor

Choose the checks that apply to the study type rather than applying the whole checklist:

- Experimental studies: controls, randomization, blinding, batches, replicates, inclusion and exclusion criteria;
- Computational studies: data leakage, splitting strategy, fairness of baselines, hyperparameters, ablations, external validation;
- Resources or datasets: sampling bias, label quality, coverage, versions, access and maintenance;
- Methods studies: problem definition, boundary conditions, complexity, failure modes, fairness of comparisons;
- Observational studies: confounding, selection bias, measurement error, sensitivity analysis;
- Qualitative studies: sampling, coding, saturation, researcher reflexivity and auditability.

## 4. Statistics and Quantitative Conclusions

Check:

- Independent experimental units and `n`;
- Biological, technical and repeated-measures levels;
- Whether the test or model matches the design;
- Multiple comparisons, assumptions, missing data and exclusions;
- Effect sizes, uncertainty and exact p-values;
- Whether interactions, subgroups and correlations are over-interpreted;
- Whether the statistical descriptions in figure legends and Methods are consistent.

Complex statistical issues should be handed to `qinyan-nature-statistics` for in-depth review.

## 5. Reproducibility

Check whether key materials, parameters, software versions, code, random seeds, preprocessing, data availability and analysis decisions are adequately documented.

"Insufficient reproducibility" must state which piece of information is missing and which step the reader therefore cannot reproduce.

## 6. Figures, Text and Presentation

Check:

- Whether the figures directly serve the core conclusions;
- Whether the figure legends can stand alone in explaining samples, statistics and encodings;
- Whether values and directions are consistent across the main text, figures, tables and supplementary materials;
- Whether terminology, abbreviations and panel labels are consistent;
- Whether non-specialist readers can understand the problem, the advance and the boundaries;
- Whether the complexity comes from the science itself or from poor narrative organization.

## 7. Ethics and Transparency

Verify ethical approval, informed consent, registration, conflicts of interest, data privacy, image processing, generative AI disclosures and author contributions only where they apply. When materials are missing, mark them as pending verification; do not infer a violation.

## 8. Severity Levels

Severity is determined by the issue's impact on the core argument:

- P0: if left unresolved, the core claim does not hold or cannot be evaluated;
- P1: significantly weakens credibility, reproducibility or interpretation;
- P2: a local issue of reporting, clarity or presentation.

Do not automatically rate an issue P0 because it is costly to fix, and do not downgrade it because it is common.
