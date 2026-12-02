# Example: AI Ethics Review of a Bank Credit Approval System

## Scenario

In Q3 2024, the consumer finance division of TaiwanFirst Bank deployed a machine learning credit approval model (XGBoost) to automatically approve or reject personal loan applications (limits of NT$50,000–500,000). The model was trained on historical approval records from 2018–2023, 420,000 records in total.

Six months after launch, the consumer protection officer received a complaint: the rejection rate for applicants in southern counties and cities (62%) was significantly higher than in the north (38%), and customer service could not explain the reasons to rejected applicants. The Chief Risk Officer asked the data science team to submit a complete ethics assessment report and to confirm, before the 2025 Q1 regulatory reporting deadline, whether the system complies with the Financial Supervisory Commission (FSC) AI application guidelines.

**User question**: "Does this model discriminate by region? How do we prove it? What will the regulator want to see? How do rejected applicants get an explanation?"

---

## Analysis

### Step 1: System Profile and Stakeholders

| Item | Details |
|------|---------|
| **System function** | Automatically approves or rejects personal loans; human review is used only for borderline cases (score 45–55) |
| **Decision domain** | Allocation of financial resources, with consequences including access to credit and differences in interest rates |
| **Affected groups** | Applicants across Taiwan; residents of southern and central counties and cities are a potentially high-risk group |
| **Power asymmetry** | The bank decides unilaterally; applicants cannot learn the reasons for decisions and have no transparent appeals channel |

**IRON LAW check**: The model was trained on 2018–2023 historical approval records, and those approvals already reflect the lending preferences of bank staff at the time. "Accurately predicting historical decisions" means replicating historical bias, which is not the same as fairness.

---

### Step 2: Fairness Assessment

**Feature engineering check**: The model does not directly use "county/city of residence," but it includes the following proxy variables:

- `Postal-code income percentile` (highly correlated with county/city, r = 0.71)
- `Density of branches of the applicant's banking relationships` (urban density varies widely)
- `Spending category: agriculture-related expenses`

Removing the region field is not enough to eliminate bias, because the proxy variables still carry regional information.

**Calculation of four fairness metrics** (groups: southern vs. northern applicants):

| Fairness metric | North | South | Gap | Status |
|-----------------|-------|-------|-----|--------|
| **Approval rate (Demographic Parity)** | 62% | 38% | 24 pp | ❌ Fails (threshold <5 pp) |
| **True positive rate, TPR (Equalized Odds — approval rate of good customers)** | 81% | 63% | 18 pp | ❌ Fails |
| **False positive rate, FPR (wrongful approval rate of high-risk customers)** | 12% | 9% | 3 pp | ✅ Nearly equal |
| **Calibration** | Predicted vs. actual default rate differs by 1.2% | Predicted vs. actual default rate differs by 4.8% | — | ⚠️ Calibration is worse in the south |

**Key finding**: Chouldechova's (2017) impossibility theorem shows up concretely here: FPR is already equal, but TPR and approval rate are not. This means that closing the TPR gap requires accepting a higher FPR, which is a **value judgment**, not a technical problem. We recommend that business decision-makers explicitly choose which kind of fairness to prioritize protecting.

---

### Step 3: Transparency and Explainability Assessment

SHAP analysis of global feature importance:

| Feature | SHAP contribution (overall) | Deviation for southern applicants |
|---------|----------------------------|-----------------------------------|
| Monthly income | 31% | Baseline |
| Credit score (JCIC) | 27% | +3% (slightly higher reliance in the south) |
| Postal-code income percentile | 18% | **+11% (significantly higher in the south)** |
| Debt-to-income ratio | 14% | Baseline |
| Length of banking relationship | 10% | Baseline |

The weight of the postal-code income percentile in decisions for southern applicants is 1.6 times that for northern applicants, confirming the presence of regional proxy bias.

**Explainability gaps**:

| Stakeholder | Explanation needed | Current status | Gap |
|-------------|--------------------|----------------|-----|
| Rejected applicants | Main reasons for their individual rejection, appeal path | Receive only a standard rejection letter with no specific reasons | **Severe — contrary to the spirit of consumer protection** |
| FSC regulators | Assessment of the model's discriminatory impact, testing methods | No documentation | **Severe — the Q1 report cannot pass** |
| Risk control / compliance | Feature contributions, group-difference data | SHAP exists but has not been compiled into a report | Moderate — needs formatting |
| Appeals committee | Factors that could flip an individual case (counterfactual) | No tool support | Severe |

**Note**: SHAP values explain "which features led the model to output this score," not "why this person should be rejected." This is post-hoc rationalization, not causal inference. When explaining to applicants, avoid overstating causal claims.

---

### Step 4: Accountability Structure and Remediation Design

**Accountability chain**:

- **Model developer (internal data science team)**: Responsible for feature selection and bias in the training data
- **Chief Risk Officer / business unit**: Responsible for threshold settings and the choice of fairness metrics
- **Compliance / legal**: Responsible for regulatory compliance and appeal procedures
- **Applicant redress**: Currently there is no effective mechanism. Applicants cannot learn the reason for rejection and cannot raise a meaningful objection.

---

## Result

```markdown
## AI Ethics Assessment: TaiwanFirst Bank Credit Approval Model

### System Profile
- Function: Automatically scores and approves/rejects personal loan applications (NT$50K–500K)
- Decision domain: Allocation of financial resources, high-impact decisions
- Affected populations: Personal loan applicants across Taiwan; residents of southern counties and cities bear disproportionate risk
- Power asymmetry: The bank fully controls the decision logic; applicants have no transparency and no effective appeal

### Fairness Assessment
| Dimension | Status | Evidence | Risk level |
|-----------|--------|----------|------------|
| Demographic Parity (equal approval rates) | ❌ Fails | North-south gap of 24 pp (threshold 5 pp) | High |
| Equalized Odds — TPR | ❌ Fails | Approval rate of good customers is 18 pp lower in the south | High |
| Equalized Odds — FPR | ✅ Meets | Gap of 3 pp | Low |
| Calibration | ⚠️ Partially meets | Southern calibration error 4.8% (north 1.2%) | Medium |
| Proxy-variable bias | ❌ Confirmed | Postal-code SHAP contribution is 61% higher for the south | High |

### Transparency and Explainability
| Stakeholder | Explanation needed | Current status | Gap |
|-------------|--------------------|----------------|-----|
| Rejected applicants | Specific rejection reasons, counterfactual advice | Standard letter | Severe gap |
| FSC | Discriminatory impact assessment report | No documentation | Severe gap |
| Risk control / compliance | SHAP group-difference report | Raw data exists | Needs formatting |

### Accountability Structure
- Developer responsibility: Review of feature engineering; retrain to remove proxy variables
- Deployer responsibility: Choose the priority fairness metric (requires an explicit business decision); establish an appeals committee
- Redress mechanism: **Currently does not exist.** One must be built: (1) applicants can request a case-level SHAP report; (2) a human-review appeals channel; (3) counterfactual explanations ("If your ○○ improves, your approval probability rises by X%")

### Mitigation Recommendations
1. **Pre-processing**: Remove the postal-code income percentile feature; replace regional statistical proxies with individual-level indicators (actual income, personal credit history)
2. **In-processing**: Add a fairness regularization constraint (target: TPR gap <5 pp), with the business unit confirming the acceptable corresponding increase in FPR
3. **Post-processing**: For borderline cases (scores 40–60), apply north/south stratified threshold adjustments until retraining is complete
4. **Monitoring**: Calculate approval rate and TPR for the southern, northern and central regions every quarter, with alert thresholds; commission an external audit every year
```

**Three conclusions for the Chief Risk Officer**:

1. **Regional bias is confirmed**, but its source is proxy variables rather than direct discrimination. The legal risk remains, because the outcome is the same.
2. **At a minimum, the Q1 regulatory report** must include: (a) the results of the four fairness metric calculations, (b) the proxy-variable analysis, and (c) the remediation plan timeline.
3. **Choosing which kind of fairness to prioritize** is a business decision, not a technical one. We recommend convening compliance, business and data science for a three-party meeting to settle the position before the report is submitted.
