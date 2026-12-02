# Statistical Analysis Plan

## Contents

1. Estimand
2. Choosing an Analysis Strategy
3. Assumptions and Diagnostics
4. Multiple Comparisons
5. Effects and Uncertainty
6. Sensitivity Analysis
7. Power and Sample Size

## 1. Estimand

Specify clearly:

- The target population or experimental system;
- The outcome variable;
- The condition or treatment;
- The comparison or summary method;
- How post-intervention events, missing data or censoring are handled;
- The target quantity (mean difference, ratio, odds ratio, risk difference, slope, AUC, etc.).

Without an estimand, the choice of test tends to drift.

## 2. Choosing an Analysis Strategy

Choose the model from the design:

- Comparison of two independent groups: use an estimation model or a robust/non-parametric method, depending on the outcome and its distribution;
- Paired data: use paired differences or a model that includes individual effects;
- Multi-group/factorial designs: prefer an omnibus model with pre-specified contrasts;
- Repeated measures: mixed models, generalized estimating equations or another appropriate repeated-measures method;
- Nested data: hierarchical/mixed models, or aggregate to the independent unit;
- Binary/count/proportion outcomes: use a generalized model with a matching distribution;
- Survival outcomes: state the time origin, censoring, risk sets and the proportional hazards assumption;
- Prediction studies: strictly separate training, tuning and final testing, and report calibration and uncertainty.

Do not use "normality test significant / not significant" as the sole decision rule. Consider residuals, sample size, design balance, robustness and the estimand together.

## 3. Assumptions and Diagnostics

Check, depending on the model:

- Independence and correlation structure;
- Residual distribution and variance;
- Linearity or functional form;
- Overdispersion and zero inflation;
- Multicollinearity;
- Convergence and singular fits;
- High-influence points;
- Proportional hazards for survival models;
- Data leakage and external validity in machine learning.

When diagnostics fail, first modify the model, transform the estimand or use a robust method, rather than simply deleting observations.

## 4. Multiple Comparisons

Distinguish between:

- A small number of pre-specified primary comparisons;
- Multiple tests within the same family of conclusions;
- Large-scale exploratory screening;
- Hierarchical endpoints or sequential strategies.

State the correction method, the scope of the correction, and both the raw and adjusted p-values. Exploratory analyses may control the FDR, but this must be clearly labeled.

## 5. Effects and Uncertainty

Report, according to the question:

- Mean/median differences;
- Standardized effects;
- Ratios, odds ratios, risk ratios;
- Model coefficients or marginal effects;
- Differences in predictive performance, with their intervals;
- Confidence or compatibility intervals.

Interpret intervals in terms of practical significance, and do not automatically read an interval that crosses zero as "completely ineffective."

## 6. Sensitivity Analysis

Plan in advance for:

- Alternative reasonable models;
- With and without outliers;
- Different handling of missing data;
- Different covariate sets;
- Batch or center effects;
- Subgroups and interactions;
- Different thresholds or preprocessing;
- Negative controls or permutations.

Sensitivity analyses are for testing the robustness of conclusions, not for picking the most significant result.

## 7. Power and Sample Size

Report the basis of the design, the target effect, the variability, alpha, power, the attrition/invalid rate, and the calculation method. "Observed power" computed after the fact from the observed p-value is usually of limited information; prefer reporting effects and intervals.
