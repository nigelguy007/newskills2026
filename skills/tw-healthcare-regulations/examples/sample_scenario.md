# Example: AI Fundus Photography Diagnostic System Entering the Taiwan Market

## Scenario

**Company background**: VisionAI Inc., a Taiwanese startup founded in 2023, has developed an AI fundus photography analysis system that automatically detects diabetic retinopathy (DR) and grades it (No DR / Mild / Moderate / Severe / PDR). The technical core is a deep learning model with an AUC of 0.94, internally validated on 15,000 images from National Taiwan University Hospital (台大醫院).

**Use case**: An ophthalmology clinic or primary care facility takes a fundus photo and uploads it to the VisionAI cloud platform. The AI returns a grading report within 30 seconds for the physician's reference. The physician makes the final diagnostic decision.

**The founder's questions**:

> "Our AI assists the physician and does not issue the diagnosis automatically, so it should be Class II, right? Is there any chance NHI (National Health Insurance, 健保) will reimburse it? Roughly how long until we can go to market?"

---

## Analysis

### Step 1: Product Classification: Is It a Medical Device?

Run through the diagnostic decision tree:

> Does your product **diagnose, treat, or monitor a medical condition**?

VisionAI analyzes fundus images and outputs a DR grade → **Yes**, it is a medical device (SaMD).

> Does it provide clinical decision support?

Yes, it outputs a grading report. The key question: **autonomous (the AI decides) or assistive (the physician decides)?**

VisionAI's workflow: the AI produces a report → the physician reviews it → the physician signs off on the final diagnosis.  
This is **assistive clinical decision support** → **Class II SaMD** (technical review, 6–12 months).

> **Note**: If you later launch a mode with "automated screening, no physician review required" (for example, remote community screening that sends notifications directly), it would be upgraded to Class III and would require a full clinical trial.

---

### Step 2: TFDA Application Pathway

| Step | Action | Estimated timeline | Estimated cost |
|------|--------|---------|---------|
| 1 | Confirm the product code (TFDA medical device classification code: MQB, ophthalmic image analysis SaMD) | 1 month | NT$0 (self-lookup) |
| 2 | Prepare technical documentation (QMS, software lifecycle documents per IEC 62304, risk management per ISO 14971, cybersecurity per the TFDA SaMD guidance) | 3–4 months | NT$800,000–1,500,000 (regulatory consultant + document preparation) |
| 3 | Local clinical performance validation in Taiwan (TFDA requires an independent validation set from at least one Taiwanese hospital; ≥ 1,000 images recommended, AUC ≥ 0.90) | 4–6 months | NT$500,000–1,000,000 (IRB + CRO) |
| 4 | Submit the technical review application to TFDA and pay the review fee | 2 weeks | NT$58,000 (review fee) |
| 5 | TFDA technical review (Class II SaMD) | 6–12 months | — |
| **Total** | | **13–23 months** | **NT$1.36–2.56 million** |

**Fastest time to market:** Run the technical documentation and clinical validation in parallel. The optimistic estimate is **15 months** (start in 2025 Q1 → license in 2026 Q4).

---

### Step 3: NHI Reimbursement Strategy Assessment

**Where NHI stands on diabetic retinopathy screening**:

- NHI currently reimburses manual interpretation of fundus photos by an ophthalmologist (claim code 89002B), at roughly NT$260 per exam.
- AI-assisted interpretation currently has **no standalone reimbursement code** and must go through a "new medical technology assessment (HTA)" application.
- HTA process: submit application → review by the health technology assessment committee → set reimbursement conditions → **2–4 years**.

**Assessment of NHI reimbursement prospects**:

| Factor | Assessment |
|------|------|
| Medical need | Taiwan has 2.3 million diabetes patients who should receive DR screening every year, but coverage is insufficient → clear need |
| Cost-effectiveness | AI can reduce the ophthalmologist's interpretation workload, but NHI requires a Taiwan-specific health economics analysis (ICER) |
| Competitors | No AI fundus analysis product is currently reimbursed by NHI, so there is a first-mover advantage |
| Risk | NHI reimbursement prices are usually far below self-pay prices and are cut every 2 years |

**Conclusion**: NHI reimbursement is a long-term goal of 3–5 years and **should not be a dependency in the initial business plan**.

---

### Step 4: Short-Term Business Path: The Self-Pay Market

While waiting on NHI, viable self-pay positioning options are:

1. **Diabetes shared-care network clinics**: About 3,000 clinics nationwide, each screening 30–100 people per month. At a license fee of NT$300 per exam, 10 clinics × 50 exams/month = NT$150,000/month, which can cover operating costs.
2. **Corporate health checkup packages**: Partner with health screening centers (such as MJ Health (美兆) and Union Health (聯安)) as a value-added item for high-risk diabetes populations, with B2B pricing of NT$500–800 per exam.
3. **Remote screening programs for rural areas** (confirm first that this does not escalate to Class III): Partner with public health centers (衛生所) so that AI assists preliminary screening in areas short on ophthalmology resources, with remote physician confirmation.

---

### Step 5: Health Data Compliance

The VisionAI cloud platform processes fundus images (including patient names and medical record numbers), which count as **sensitive medical personal data**:

- **Personal Data Protection Act (PDPA, 個人資料保護法)**: You must disclose the purpose of collection, obtain patient consent, and observe a retention limit on the data.
- **Medical Care Act (醫療法) Article 72**: Medical institutions must not disclose patient information without cause. As a commissioned information system vendor, VisionAI must sign a **data processing agreement (DPA)**.
- **Cloud storage**: Under the "Regulations Governing the Production and Management of Electronic Medical Records by Medical Institutions (醫療機構電子病歷製作及管理辦法)", cloud storage must use data centers in Taiwan (or meet the overseas conditions approved by the MOHW). We recommend using AWS ap-northeast-1 (Tokyo) or a local Taiwanese IDC first, and obtaining ISO 27001 certification.
- **De-identified model training**: Retraining the model later on hospital images requires de-identification under the "Medical Data De-identification Guidelines (醫療資料去識別化規範)" before use, plus IRB approval.

---

## Result

```markdown
# Healthcare Regulatory Assessment: VisionAI 眼底 AI 診斷系統

## Product Classification
- Type: SaMD（Software as Medical Device）
- Risk class: Class II（輔助式臨床決策支援，醫師做最終判斷）
- Regulatory body: TFDA（食品藥物管理署）

## Regulatory Pathway
| Step | Action | Timeline | Cost |
|------|--------|----------|------|
| 1 | 確認 TFDA 分類碼（MQB 類） | 1 個月 | NT$0 |
| 2 | 技術文件（IEC 62304、ISO 14971、網路安全）| 3–4 個月 | NT$80–150 萬 |
| 3 | 台灣本地臨床驗證（≥1,000 張，單家醫院 IRB）| 4–6 個月 | NT$50–100 萬 |
| 4 | TFDA 審查費繳納與申請提交 | 2 週 | NT$5.8 萬 |
| 5 | TFDA 技術審查（Class II） | 6–12 個月 | — |
| **合計** | | **13–23 個月** | **NT$136–256 萬** |

## NHI Strategy
- NHI reimbursement: **暫不追求**（3–5 年長期目標）
- 原因: 無現行 AI 給付碼；HTA 流程需 2–4 年；給付價格偏低且持續調降
- 自費定位: 糖尿病共照診所（NT$300/次）＋企業健康檢查（NT$500–800/次）
- 里程碑: 取證後 12 個月內在 50 家診所上線，再以真實世界數據支持 NHI HTA 申請

## Compliance Checklist
- [ ] TFDA Class II SaMD 分類確認（建議提前諮詢 TFDA 法規預審服務）
- [ ] 台灣本地臨床驗證資料集（≥1,000 張，獨立測試集，IRB 核准）
- [ ] IEC 62304 軟體生命週期文件
- [ ] ISO 14971 風險管理報告
- [ ] PDPA + 醫療法 DPA 範本與各合作醫療機構簽署
- [ ] 雲端機房符合 MOHW 規定（境內或核准境外）
- [ ] 去識別化流程符合 MOHW 規範（用於後續模型訓練）
```

> **Disclaimer**: This analysis is educational guidance and does not constitute a formal regulatory opinion. Before submitting a TFDA application, VisionAI should engage a regulatory affairs consultant (RA consultant) with TFDA medical device review experience for a formal assessment.
