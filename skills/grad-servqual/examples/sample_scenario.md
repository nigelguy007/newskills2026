# Example: Taiwan Chain Gym Service Quality Diagnosis

## Scenario

**FitCore Taiwan** is a mid-to-high-end gym chain with 12 locations in northern Taiwan and a monthly fee of about NT$1,800. Over the past two quarters, the member renewal rate has fallen from 78% to 63%, and customer service complaints have risen 40%, yet the NPS score (+22) looks fairly stable. Management is unsure where the problem lies.

The marketing director asks you: "Our NPS isn't bad, but churn is getting worse. What exactly is going wrong?"

Data source: An online survey of 340 current members (with more than 3 months of membership), using an adapted 22-item SERVQUAL scale (7-point Likert), collecting both expectation scores (E) and perception scores (P).

---

## Analysis

### Step 1 — Measure Expectations and Perceptions

The 22 items are grouped into the five dimensions, and the mean score is taken for each dimension. Sample n=340, with 318 valid responses (response rate 93.5%).

**Raw data summary (mean score per dimension, 1-7 scale)**

| Dimension | Expectation E | Perception P |
|------|--------|--------|
| Tangibles (physical environment) | 6.41 | 5.63 |
| Reliability | 6.68 | 4.82 |
| Responsiveness | 6.52 | 4.55 |
| Assurance | 6.44 | 5.71 |
| Empathy | 6.19 | 5.08 |

> Note: The expectation scores show a typical ceiling effect. All five dimensions fall between 6.19 and 6.68, which compresses the room for variance; the diagnosis should therefore focus on the P-E gap rather than the absolute level of the expectation scores.

---

### Step 2 — Calculate the Gap Score

Gap Score = P − E (negative value = service gap; the more negative, the more severe)

| Dimension | P | E | Gap (P-E) | Rank |
|------|---|---|-----------|------|
| Reliability | 4.82 | 6.68 | **−1.86** | 1 (most severe) |
| Responsiveness | 4.55 | 6.52 | **−1.97** | 2 |
| Empathy | 5.08 | 6.19 | **−1.11** | 3 |
| Tangibles | 5.63 | 6.41 | **−0.78** | 4 |
| Assurance | 5.71 | 6.44 | **−0.73** | 5 (smallest) |

**Priority after weighting**: Respondents were also asked to allocate the importance of each dimension using a 100-point allocation method. The results were: Reliability 31%, Responsiveness 27%, Empathy 18%, Assurance 14%, Tangibles 10%.

Weighted Gap = Gap × importance weight:

| Dimension | Gap | Weight | Weighted Gap |
|------|-----|------|----------|
| Reliability | −1.86 | 0.31 | **−0.577** |
| Responsiveness | −1.97 | 0.27 | **−0.532** |
| Empathy | −1.11 | 0.18 | −0.200 |
| Tangibles | −0.78 | 0.10 | −0.078 |
| Assurance | −0.73 | 0.14 | −0.102 |

→ Reliability and Responsiveness together account for **74%** of the weighted gap and are the primary improvement targets.

---

### Step 3 — Diagnose the Organizational Gaps

A stable NPS alongside worsening churn indicates a **cumulative service failure** rather than a single-point incident. Through in-depth interviews with branch managers (5 people) and an analysis of the customer service complaint log, each Gap was located:

**Gap 1 (Knowledge Gap)**
Management believes members care most about how new the equipment is (Tangibles), but the survey shows Reliability is the most important dimension (31%). Management misreads the core expectations.

- Root cause: Over-reliance on NPS as the sole metric, with no dimension-level expectation research.

**Gap 2 (Standards Gap)**
The personal training booking system allows cancellations up to 4 hours beforehand, but members expect to be notified of a replacement trainer at least 24 hours in advance. The SOP has no standard for cross-trainer substitution.

- Root cause: The service design does not include an operational definition of Reliability.

**Gap 3 (Delivery Gap)**
Even though the SOP requires "replying to member messages within 24 hours," the actual average reply time on WhatsApp/Line customer service is 38 hours (internal log, Q4 2025 data). After a trainer leaves, the handover process is opaque.

- Root cause: Insufficient front-line staffing (customer service headcount at 3 branches is below the staffing standard) and no performance tracking mechanism.

**Gap 4 (Communication Gap)**
Recruitment advertising emphasizes the "dedicated personal trainer program," but each trainer at a branch handles an average of 180 members, so personalized coaching cannot actually be delivered.

- Root cause: Marketing communications are not aligned with service capacity, creating overly high expectations.

**Gap 5 (Perception Gap)**
= The cumulative result of Gaps 1-4. The total weighted Gap score of −1.489 indicates that overall service quality falls severely short of expectations, consistent with the rise in churn.

---

### Step 4 — Priority Intervention Areas

Ranked by weighted Gap, focus on the top two dimensions:

1. **Reliability (weighted Gap −0.577)**: Establish a standard process for substitute trainers, with cancellation notice given 48 hours in advance; commit to proactively contacting affected members whenever a trainer change occurs.
2. **Responsiveness (weighted Gap −0.532)**: Set the customer service reply SLA at 8 hours; build a cross-branch support mechanism to resolve the staffing bottleneck.
3. **Empathy (weighted Gap −0.200)**: Redesign the trainer-to-member ratio target (from 1:180 down to 1:120); introduce a quarterly member fitness review.

---

## Result

```markdown
## SERVQUAL Analysis: FitCore Taiwan 健身房服務品質（2025 Q4）

### Gap Scores by Dimension
| Dimension     | Expectation (E) | Perception (P) | Gap (P-E) | Priority |
|---------------|-----------------|----------------|-----------|----------|
| Tangibles     | 6.41            | 5.63           | −0.78     | 4        |
| Reliability   | 6.68            | 4.82           | −1.86     | 1        |
| Responsiveness| 6.52            | 4.55           | −1.97     | 2        |
| Assurance     | 6.44            | 5.71           | −0.73     | 5        |
| Empathy       | 6.19            | 5.08           | −1.11     | 3        |

整體加權 Gap：−1.489（嚴重缺口，行業標準 < −0.5 即需介入）

### Organizational Gap Diagnosis
- Gap 1（Knowledge）：管理層誤判核心期望維度，過度聚焦設備而忽視可靠性
- Gap 2（Standards）：代課 SOP 缺失，回覆時限未量化
- Gap 3（Delivery）：前線人力低於配置，實際回覆時間是 SOP 目標的 4.75 倍
- Gap 4（Communication）：「專屬教練」行銷承諾與 1:180 師生比現實嚴重背離

### Improvement Recommendations
1. Reliability：建立代課標準流程 + 48 小時預警機制（Q1 2026 上線）
2. Responsiveness：設定 8 小時客服 SLA，配置跨分店輪值支援（Q1 2026）
3. Communication：行銷素材停用「專屬」字眼，改以實際成果數據取代（立即）
4. 研究：下季加入「期望帶」測量（desired vs. adequate），細化容忍區間診斷
```

**Direct answer to the marketing director**: NPS looks stable because it measures overall willingness to recommend and does not distinguish the gap between expectation and perception. The root of the worsening churn is the severe dual gap in Reliability and Responsiveness (combined weighted gap −1.109), corresponding to Gap 3 (delivery) and Gap 4 (communication over-promising). The equipment is not the problem; the problem is "doing what you say" and "being able to deliver what you promise."
