# Design and Experimental Unit Integrity

## Independent Experimental Units

The independent experimental unit is the smallest unit that is independently assigned to a condition, treatment, or sampling process. By default, `n` refers to this level, not to the number of data rows.

Common levels:

| Scenario | Possible independent unit | Common non-independent observations |
|---|---|---|
| Animal experiment | Animal or independent litter | Tissue sections, cells, or fields of view from the same animal |
| Cell experiment | Independent culture / independent experimental batch | Cells within the same well, technical wells |
| Clinical observation | Participant | Multiple follow-ups of the same participant |
| Materials experiment | Independent preparation batch or sample | Repeated measurements of the same sample |
| Machine learning | Independent sample / subject / external cohort | Data-augmented versions, slices from the same subject |
| Ecology / spatial | Independent plot or sampling unit | Subplots and repeated readings within a plot |

If lower-level observations are used directly as `n`, consider aggregating them to the independent unit or using a hierarchical/mixed model.

## Types of Replication

- Biological or experimental replicates: reflect variation between independent units.
- Technical replicates: reflect variation in the measurement process and usually do not increase the independent sample size for inference.
- Repeated measures: correlated observations of the same unit over time or across conditions.
- Batches: may introduce systematic variation and should be handled in the design or the model.
- Subsamples: used to estimate the higher-level unit more stably; they do not automatically add degrees of freedom.

## Missing Data and Exclusions

Record:

- the level at which missingness occurs;
- whether the reasons are related to treatment or outcome;
- whether exclusion criteria were pre-specified;
- counts before and after each exclusion step;
- the rationale for complete-case analysis, imputation, or model-based handling;
- whether sensitivity analyses change the conclusions.

Outliers must not be removed merely because they affect significance. Report the objective rule and the robustness of results with and without outliers.

## Randomization, Blinding, and Confounding

State the unit at which randomization occurred, what restriction or stratification was used, and when unblinding took place. Observational studies should define known confounders and the adjustment strategy, and avoid unverifiable statements such as "all confounders were controlled."

## Pseudoreplication Alerts

- `n` equals the number of points in the figure, but the points come from a small number of subjects;
- the Methods say "three replicates" without stating whether these are independent experiments or repeated readings of the same sample;
- fields of view or cells are treated as independent samples while the donor is ignored;
- the train/test split is made at the image level rather than the subject level;
- multiple time points are analyzed with independent tests, ignoring within-individual correlation;
- batch is fully confounded with treatment.
