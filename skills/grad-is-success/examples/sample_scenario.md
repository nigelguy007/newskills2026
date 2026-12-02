# Example: ERP Post-Implementation Review — Mid-Sized Taiwanese Manufacturer

## Scenario

**Company background**: Jingcheng Machinery Co., Ltd. (fictional) is a precision parts manufacturer in Taichung with 420 employees. In Q1 2024 it adopted SAP S/4HANA to replace its in-house ERP.

**Problem**: Eight months after go-live, IT manager Chen has received a stream of user complaints. The sales department says the system is "hard to use," warehouse staff bypass the system and keep records in Excel, and management is asking whether to keep investing or replace the system.

**User question**:
> "We spent NT$12 million implementing SAP, but users basically don't use it. How do I tell where the problem lies and what's worth fixing?"

---

## Analysis

### Step 1 — Confirm the IS and the Stakeholders

**System**: SAP S/4HANA (finance, procurement and warehouse management modules)  
**Evaluation period**: Q1 2024 go-live → Q4 2024 (about 8 months)

| Stakeholder group | Definition of "Net Benefits" |
|---|---|
| Sales staff (45 people) | Order processing speed, quotation accuracy |
| Warehouse staff (32 people) | Inventory accuracy, picking efficiency |
| Finance department (18 people) | Days to month-end close, reconciliation error rate |
| Management | Real-time visibility, decision support |

---

### Step 2 — Measure the Three Quality Dimensions

Data sources: IT system logs (8 months) + online survey (N=87, 77% response rate) + focus group interviews (3 groups)

#### System Quality

| Metric | Current state | Target | Score (1-7) |
|---|---|---|---|
| System response time | Average 6.2 seconds (peak 12 seconds) | < 3 seconds | **2** |
| Uptime | 99.1% | 99.5% | **5** |
| Usability (SUS questionnaire) | 51 points (Poor grade) | > 68 points | **2** |
| Customization flexibility | Procurement workflow cannot be adjusted | — | **2** |

**Overall System Quality: 2.75 / 7**

Main problems: the server was under-specified at go-live (shared AWS t3.xlarge instance), causing severe latency at peak times; UI localization is insufficient (the interface is mostly in English).

#### Information Quality

| Metric | Current state | Target | Score (1-7) |
|---|---|---|---|
| Inventory data accuracy | 82% (warehouse self-check) | 99% | **2** |
| Timeliness of financial reports | D+2 (previous system D+1) | D+0 | **3** |
| Procurement data completeness | 23% of supplier data missing | < 1% | **2** |
| Data consistency | 11% discrepancy across the 3 modules | < 0.5% | **2** |

**Overall Information Quality: 2.25 / 7**

Root cause: data migration quality problems were not caught during the UAT phase; 15 years of dirty data from the old system was moved straight into the new one.

#### Service Quality (added in the 2003 version)

| Metric | Current state | Score (1-7) |
|---|---|---|
| IT support response time | Average 38 hours (4 hours promised) | **1** |
| Issue resolution rate (within 30 days) | 51% | **2** |
| Adequacy of user training (self-rated) | 2.9 / 5 | **3** |
| Availability of SAP consultants | Contract expired, consultants withdrawn | **1** |

**Overall Service Quality: 1.75 / 7**

The consulting firm's contract expired 3 months after go-live, and only 2 people on the internal IT team have SAP training, so support is severely inadequate.

---

### Step 3 — Assess Use and User Satisfaction

**Actual usage rate** (system logs):
- Finance module: daily active users / intended users = 16/18 (89%) ✓
- Procurement module: 14/22 (64%) ⚠️
- Warehouse module: **8/32 (25%)** ← danger signal

**Warehouse bypass behavior**: Interviews confirmed that 24 people keep inventory records in personal Excel files and then batch-enter them into SAP, leaving inventory data 1-3 days behind.

> **Note**: Warehouse usage is low, but use is semi-mandatory (an IT policy requires it). In this situation, **User Satisfaction is more diagnostic than Use**.

**User Satisfaction (5-point scale)**:

| Department | Overall satisfaction | Main reasons for dissatisfaction |
|---|---|---|
| Finance | 3.4 / 5 | Report formats don't meet needs |
| Procurement | 2.8 / 5 | Workflow more complex than the old system |
| Warehouse | **1.9 / 5** | Slow, confusing interface, inaccurate data |

---

### Step 4 — Net Benefits and the Feedback Loop

| Stakeholder | Expected benefit | Actual situation | Assessment |
|---|---|---|---|
| Sales staff | Order processing time -20% | Actually +15% (slower) | Negative benefit |
| Warehouse | 99% inventory accuracy | Actually 82%, and still using Excel | Negative benefit |
| Finance | Month-end close shortened to 3 days | Still 5 days (data quality problems) | No improvement |
| Management | Real-time dashboards | Dashboard data is untrustworthy; nobody dares cite it | Negative benefit |

**Feedback loop diagnosis**:

The system is currently in a **deterioration loop**:

```
低資料品質 → 用戶不信任 → bypass 行為 → 資料更髒 → 管理層不用儀表板
     ↑                                                          ↓
     ←——————————————— 更低的 Net Benefits ←———————————————————
```

(Low data quality → users distrust the system → bypass behavior → dirtier data → management doesn't use the dashboards → lower Net Benefits, which feeds back into low data quality.)

There is no sign of a virtuous cycle.

---

## Result

```markdown
## IS Success Assessment: 精誠機械 SAP S/4HANA（2024 Q4）

### Quality Dimensions
| Dimension         | Rating (1-7) | Strengths                | Weaknesses                              |
|-------------------|-------------|--------------------------|------------------------------------------|
| System Quality    | 2.75        | High uptime (99.1%)      | Slow response, poor UI usability         |
| Information Quality | 2.25      | —                        | Dirty migrated data, cross-module inconsistency |
| Service Quality   | 1.75        | —                        | Consultants withdrawn, severely inadequate IT support |

### Use & Satisfaction
- Finance module: usage 89%, satisfaction 3.4 — acceptable
- Procurement module: usage 64%, satisfaction 2.8 — needs improvement
- Warehouse module: usage 25% (severe bypass), satisfaction 1.9 — crisis

### Net Benefits
| Stakeholder Group | Benefit Type        | Assessment       |
|-------------------|---------------------|------------------|
| Sales staff        | Order processing efficiency | Negative benefit (+15% time) |
| Warehouse staff    | Inventory accuracy  | Negative benefit (82% vs. 99% target) |
| Finance department | Days to month-end close | No improvement |
| Management         | Decision visibility | Dashboards untrusted, abandoned |

### Feedback Loop Diagnosis
- Virtuous cycle present? **No**
- Current state: deterioration loop — poor data quality → bypass → even worse data → Net Benefits keep declining
- Without intervention, the warehouse module will be completely replaced by Excel within 6 months

### Recommendations
1. **[Information Quality — highest priority]**: Launch an urgent data quality project: target the 23% of missing supplier data and the dirty inventory data, and finish cleansing within 3 months; until then, prohibit management from citing system reports to prevent misjudgment.
2. **[System Quality — second priority]**: Upgrade to a dedicated AWS m6i.2xlarge instance, targeting response time < 3 seconds; at the same time start UX localization for the warehouse module (Traditional Chinese interface + simplified workflows).
3. **[Service Quality — in parallel]**: Restart the SAP consultant contract (at least 6 months); train 2 additional IT staff as certified S/4HANA engineers; establish a 4-hour SLA and track it publicly.
4. **[Use — warehouse]**: Push for usage requirements only after data quality and system speed have improved — mandating use before quality is fixed will only deepen distrust.
```

**Conclusion**: This is not a question of "replace SAP." It is a compounded crisis in which all three quality dimensions score low at the same time. The root causes are the failed data migration and the consultants leaving too early. We recommend fixing Information Quality and Service Quality first within 90 days, and only then deciding whether further hardware and UX investment in System Quality is worthwhile.
