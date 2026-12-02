# Example: Choosing a Data Science Research Framework — Statistical Inference vs. Machine Learning Prediction

## Scenario

Synapse Health is a mid-sized health-tech company in Taiwan whose product is a self-management app for patients with chronic conditions. Ashley Chen, head of data science, is facing a debate that has been stuck for two weeks: the research team has split into two camps. One insists on a traditional statistical inference model (the Cox proportional hazards model) to predict patient readmission risk, while the other is pushing for gradient boosting (XGBoost). Both sides have literature to back them up, but neither can settle the question.

Ashley asks: "Both frameworks make sense in theory, but which one should we actually choose? Which one is **more useful** for our situation?"

Resource constraints:
- Dataset: 12,000 patient records with 18 months of follow-up
- Team: 2 researchers with statistics backgrounds + 1 ML engineer
- Goal: Deploy within 6 months to the app, automatically prompting high-risk patients to schedule a follow-up visit

---

## Analysis

### Step 1: Identify the Problematic Situation

**The doubt that was triggered**: The two theories are equally "plausible," but the team is stuck in an academic debate and cannot move forward with deployment.

**The core of the uncertainty**: The question is not "which model is more academically rigorous," but "under Synapse Health's specific conditions, which choice will lead our actions to better results."

**Stakeholders**: Patients (who benefit from accurate reminders), partner clinical hospitals (who need an explainable risk score), the engineering team (who need a maintainable deployment pipeline), and regulators (the Taiwan FDA's transparency requirements for AI-assisted medical decision-making).

> Note: This situation is not Cartesian skepticism ("Can I be certain the model is correct?"). It is a **genuine doubt** in Dewey's sense, arising because real action is blocked.

---

### Step 2: Abductive Hypothesis Generation

> Question: Which hypothesis, if true, would make the current situation intelligible and actionable?

**H1: The Cox proportional hazards model is the more useful tool**
- If true: The model coefficients are meaningful to clinicians (interpretable), so hospital partners can trust and adopt its results after deployment; the Taiwan FDA review process goes more smoothly; and the researchers can maintain it themselves.

**H2: XGBoost is the more useful tool**
- If true: In health data rich in nonlinear feature interactions, predictive AUC is significantly higher; the app only needs to produce a risk score and does not need to explain it to patients; and the engineer is familiar with ML pipelines.

**H3: A hybrid approach is the more useful tool**
- If true: Use the Cox model to establish a baseline and satisfy regulatory explainability requirements, while using XGBoost as the app's internal prediction engine, with the two running in parallel in separate roles.

---

### Step 3: Trace Practical Consequences

| Hypothesis | Practical consequences | Implied actions | Testability |
|------|----------|------------|----------|
| H1 Cox model | Clinicians can read the report and regulatory documentation is simple; but AUC may land at 0.72–0.76, missing some high-risk patients | Prioritize training the statistics researchers to maintain the model; show hospitals the HR coefficient report | Cross-validated AUC; ask one clinician to assess the credibility of the coefficients |
| H2 XGBoost | Expected AUC of 0.80–0.85; but when hospital partners ask "why is this patient high-risk?" there is no direct answer; regulatory review requires additional XAI documentation | Invest 2 months building a SHAP explanation layer; the ML engineer is the sole maintainer (single point of failure) | A/B test the AUC of the two models; assess whether SHAP documentation is acceptable to regulators |
| H3 Hybrid approach | Short-term effort increases (two pipelines); but the Cox model satisfies external regulatory needs while XGBoost improves internal app accuracy; best long-term maintainability | Division of labor: researchers maintain Cox + regulatory documents, engineer maintains XGBoost + app API | After 6 months, compare the operating costs of the two models and the improvement in patient follow-up visit rates |

**Iron-rule self-check**:
> *In Synapse Health's situation, does the disagreement between H1 and H2 make a **practical difference**?*
> Yes: the difference shows up in (a) regulatory feasibility, (b) the hospital partnership, and (c) the effect of the AUC gap on how many high-risk patients are identified. This is a real distinction, not a dispute over academic vocabulary.

---

### Step 4: Testing in Action and Warranted Assertibility

Ashley's team ran a 4-week rapid experiment:
- Cox model (full feature set): AUC = 0.74, Concordance Index = 0.71
- XGBoost (same features): AUC = 0.83, Brier Score = 0.14
- On 12,000 records, the AUC gap (0.09) corresponds to roughly **18 additional high-risk patients identified per month**

Regulatory consultation result: The Taiwan FDA requires "clinical decision support tools" to provide an explainability statement, but accepts SHAP summary plots as documentation. It does not mandate linear model coefficients.

---

## Result

## Pragmatist Analysis: Choosing a Readmission Risk Prediction Framework at Synapse Health

### Problematic Situation
- **Trigger**: The team has been caught in an academic debate over Cox vs. XGBoost for two weeks, and the deployment plan has stalled
- **Indeterminacy**: Both frameworks are theoretically valid, but under the company's regulatory, staffing, and timeline constraints, it is unknown which will produce better consequences
- **Stakeholders**: Patients (accurate reminders), partner hospitals (explainable output), regulators (transparency), ML engineer (maintainability)

### Competing Hypotheses
| Hypothesis | Practical consequences | Implied actions | Testability |
|------|----------|------------|----------|
| H1 Cox model first | AUC 0.74; high interpretability; simple regulatory documentation | Statistics researchers lead; HR report for hospitals | Cross-validation + clinician interviews |
| H2 XGBoost first | AUC 0.83; needs a SHAP layer; single-maintainer risk | Engineer leads; add XAI documentation | A/B test + regulatory consultation |
| H3 Hybrid approach | Short-term effort increases; long-term division of labor is clear; both sides' needs are met | Build two pipelines with separated roles | 6-month operating cost + follow-up visit rate |

### Consequential Evaluation
- **Most useful hypothesis**: **H3, the hybrid approach**
- **Practical difference**: Cox serves as the explanatory tool for the regulatory side (for hospitals and the FDA), while XGBoost serves as the app's internal prediction engine (for the patient reminder logic). The 0.09 AUC gap means roughly 18 more high-risk patients per month who would otherwise be missed are caught. That consequence makes "Cox only" too costly.
- **Residual uncertainty**: Whether SHAP documentation is sufficient for every regulatory review scenario; how stable XGBoost is under data distribution drift.

### Warranted Assertibility
- **Assertion**: Given the current data, staffing, and regulatory conditions, the hybrid approach (Cox regulatory documentation + XGBoost app prediction) is the most warranted choice
- **Grounds for warrant**: AUC results from the 4-week experiment + confirmation from the Taiwan FDA consultation that SHAP is acceptable + a feasible division of labor between engineer and researchers
- **Conditions for revision**: If regulators later require white-box models, converge on pure Cox; if the data grows to 50,000+ records and regulation permits, consider deep learning as a replacement for XGBoost

### Implications
1. Start dual-track development immediately: researchers own the Cox model + regulatory documentation package, the engineer owns XGBoost + the SHAP API
2. Hold a mid-point review in month 3: if the SHAP documentation hits regulatory obstacles, immediately switch the app logic back to Cox, without affecting the regulatory documentation track
3. Trigger for the next round of inquiry: if the patient follow-up visit rate has not improved by ≥ 8% after 6 months, reopen the inquiry into the choice of framework
