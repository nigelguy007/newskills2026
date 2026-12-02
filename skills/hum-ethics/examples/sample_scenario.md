# Example: AI Model Accuracy Misreporting Incident — Information Disclosure Decision

Write directly from the requirements.

```markdown
# Example: Information Disclosure Decision in an AI Model Accuracy Misreporting Incident

## Scenario

**Company background**: MedVision AI is a Taiwanese medical AI startup founded in 2021. Its main product is a lung cancer X-ray screening system, deployed at 14 regional hospitals across Taiwan under contracts worth NT$120 million in total.

**Incident**: In March 2026, an internal engineer running a routine model audit found a gap. Sales presentations and contracts state the model's sensitivity as 94.2%. On the data distribution of the hospitals where it is actually deployed, the true sensitivity is only 87.5%. The gap comes from demographic bias in the training data. The training set consisted mainly of images from northern medical centers, and differences in image quality and equipment at southern regional hospitals degrade performance.

**Decision point**: The CEO must decide within 72 hours whether to proactively disclose this discrepancy. There are two options:

- **Option A**: Proactively contact all partner hospitals to disclose the discrepancy, and offer remediation (free model recalibration and a refund plan). Also proactively notify the Ministry of Health and Welfare.
- **Option B**: Handle it quietly. Speed up the model fix and deploy the corrected version unannounced in the next routine update, without proactively disclosing the historical discrepancy.

**Estimated number of people affected**: 14 hospitals. Over the past 18 months, about 42,000 screening cases were processed. With a sensitivity gap of 87.5% vs. 94.2%, the difference in miss rate is about 2–3 percentage points. Roughly 840–1,260 patients may need their screening results re-examined.

---

## Analysis

### 1. Dilemma Statement

- **Decision**: Whether to proactively disclose the model's performance shortfall and launch remediation
- **Options**: A) Proactive disclosure + remediation  B) Quiet fix, no disclosure of the historical discrepancy
- **Stakeholders**:
  - 42,000 screened patients (possible missed diagnoses)
  - 14 partner hospitals (clinical decision risk, legal liability)
  - MedVision shareholders (financial loss vs. long-term reputation)
  - Ministry of Health and Welfare / regulators (oversight duties)
  - Overall trust in Taiwan's medical AI industry

### 2. Framework Analysis

#### 2a. Deontology (Kant)

The contract between the company and the hospitals explicitly states the accuracy metric. The hospitals made their purchasing decisions and clinical deployments on the basis of that metric. Providing incorrect performance data breaches the contractual duty of honest disclosure. Even if the error was inadvertent, a subsequent "quiet fix" amounts to continuing to deceive with knowledge of the error.

Universalizability test: "If every medical AI vendor chose to stay silent after discovering a performance gap" → medical institutions could no longer trust any performance claim, and the entire AI medical certification system would collapse.

**Conclusion**: Option A (disclose). Silence violates duty, regardless of the commercial consequences.

#### 2b. Utilitarianism

| Affected party | Benefits under Option A | Benefits under Option B |
|---------|-----------|-----------|
| Patients | Patients who were missed get a chance at re-screening, reducing an expected 840–1,260 untracked cases | Missed patients never learn of it, and the probability of delayed treatment persists |
| Hospitals | Short-term negative impact, but a remediation process can start and lower legal risk | If exposed later, they face larger lawsuits and reputational damage |
| MedVision | Short-term financial hit (estimated refund + remediation cost of NT$20–40 million), but builds trust capital | If exposed after 18 months, damages could be 10 times higher or more, and the company's survival would be at stake |
| Industry | Establishes a norm of proactive disclosure and raises long-term credibility of medical AI | A systemic culture of concealment lowers long-term trust in the industry |

Aggregate benefit: The patient health benefit under Option A (840–1,260 people getting a chance at re-screening) is the core consideration. Long-term financial losses are also clearly lower under A than under B once B is exposed.

**Conclusion**: Option A (disclose). A short-term cost buys a larger overall benefit.

#### 2c. Virtue Ethics (Aristotle)

In the medical field, a trustworthy company should show:
- **Honesty**: proactively disclosing information that is unfavorable to itself
- **Courage**: doing the right thing despite financial pressure and pressure from investors
- **Prudence**: putting patient safety first even after weighing the consequences
- **Justice**: treating partner hospitals and patients fairly, and not using information asymmetry to protect itself

Choosing a "quiet fix" fits the image of a shrewd businessman, but not the character of an AI company with a sense of medical responsibility.

**Conclusion**: Option A (disclose). A company of good character would not choose silence on a patient safety issue.

#### 2d. Justice Theory (Rawls)

Veil of ignorance test: If you did not know whether you were MedVision's CEO, an investor, a radiologist at a partner hospital, or one of the 42,000 screened patients, which system would you choose?

The patients most likely to be missed at 87.5% sensitivity are lower- and middle-income groups at southern regional hospitals, where medical resources are scarcer and imaging equipment is older. These are exactly the "least advantaged" that Rawls says deserve priority protection. A quiet fix protects the capital side and sacrifices patients, who are the information-disadvantaged party.

**Conclusion**: Option A (disclose). Behind the veil of ignorance, no one would agree to conceal information that affects their own health.

### 3. Compare Recommendations

| Framework | Recommendation | Core reasoning |
|-----------|---------------|---------|
| Deontology | **A (disclose)** | Contractual duty of honesty; universal silence would destroy the medical AI certification system |
| Utilitarianism | **A (disclose)** | Patient health benefit > short-term financial loss; long-term financial loss is higher under B |
| Virtue Ethics | **A (disclose)** | The character demands of honesty, courage and prudence leave no room for silence |
| Justice Theory | **A (disclose)** | The interests of the most disadvantaged affected party (missed patients) must be protected first |

### 4. Convergence / Divergence

- **All four frameworks agree**: Option A (proactive disclosure)
- **Apparent tension exists in**: If the utilitarian calculation badly underestimates how likely concealment is to succeed (assuming it "will never be discovered"), or overestimates the short-term financial impact of A, it could in theory reach a different conclusion. But that requires assuming a medical AI performance gap is never detected, which is unrealistic.
- **Core tensions**:
  - **Commercial survival vs. patient safety**: Disclosure may endanger the company's finances, but non-disclosure makes patients bear the health risk
  - **Short-term shareholder interest vs. social trust capital**: Medical AI's long-term commercial foundation is trust, and silence erodes exactly that foundation
  - **Personal responsibility vs. systemic pressure**: The CEO faces more than an ethical question. They face a field of pressure from investors, employees and partners

---

## Result

# Ethical Analysis: MedVision AI Performance Gap Disclosure Decision

## Dilemma Statement
- **Decision**: Whether to proactively disclose that the model's sensitivity is below the contractually stated value (87.5% vs. 94.2%)
- **Options**: A) Proactive disclosure + launch remediation  B) Quiet fix, no disclosure of the historical discrepancy
- **Stakeholders**: 42,000 screened patients, 14 partner hospitals, MedVision shareholders, the Ministry of Health and Welfare, Taiwan's medical AI industry

## Framework Analysis
| Framework | Recommendation | Reasoning |
|-----------|---------------|-----------|
| Deontology | **A (disclose)** | Contractual duty of honesty; universal silence would destroy the trust foundation of medical certification |
| Utilitarianism | **A (disclose)** | Re-screening chances for 840–1,260 people > short-term loss of NT$20–40 million; long-term loss is higher if silence is discovered |
| Virtue Ethics | **A (disclose)** | Honesty, courage and prudence are the core character a medical AI company should show |
| Justice Theory | **A (disclose)** | Behind the veil of ignorance, no one would accept medical care in which information was withheld |

## Convergence / Divergence
- **Agree on**: All four frameworks support proactive disclosure
- **Disagree on**: The weighting of short-term vs. long-term in the utilitarian calculation. From a purely short-term financial view, B has a commercial incentive. Once the time dimension and trust capital are included, A has the higher total benefit.
- **Core tension**: Commercial survival pressure vs. patient safety and social trust

## Recommendation

**Choose Option A: disclose proactively, and present a concrete remediation plan.**

None of the four major ethical frameworks supports silence. What makes this case distinctive is that the concealed information directly affects patient health (missed lung cancer diagnoses), not just commercial losses. In a medical setting, any "delayed disclosure" has irreversible consequences: with each day of delay, the treatment window for missed patients may narrow.

**Priority order**:
1. Notify the Ministry of Health and Welfare (within 24 hours). Proactive notification is better than being investigated.
2. Contact the medical directors of the 14 partner hospitals (within 48 hours), and give them a concrete method for identifying patients to re-screen.
3. Provide free model recalibration and a remediation plan (refunds do not replace remediation).
4. Issue a public statement framed as "proactively found, proactively corrected" rather than "concealed, then exposed."

Costs accepted: short-term financial loss (NT$20–40 million), pressure to renegotiate contracts, a brief dip in investor confidence.

Costs not acceptable: leaving 840–1,260 patients exposed to the risk of a missed diagnosis without their knowledge, and leaving Taiwan's medical AI industry with a precedent of a "culture of silence."
```
