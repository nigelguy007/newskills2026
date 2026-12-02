# SCOR Model Metrics Reference

SCOR divides metrics into three levels: **Level 1 (Strategic) → Level 2 (Diagnostic) → Level 3 (Tracking)**. This document focuses on Level 1 and Level 2, covering full formulas, industry benchmarks and worked calculation examples.

---

## Metrics Framework: Reliability / Responsiveness / Agility / Cost / Assets

SCOR's five performance attributes span all processes:

| Attribute | What it measures | Primary representative metric |
|------|---------|------------|
| **Reliability** | Do you do what you say you will? | Perfect Order Rate |
| **Responsiveness** | How fast are orders fulfilled? | Order-to-Delivery Cycle |
| **Agility** | Can you handle demand volatility? | Upside Supply Chain Flexibility |
| **Cost** | What does it cost to run the supply chain? | Total Supply Chain Cost |
| **Assets** | How well are assets utilized? | Cash-to-Cash Cycle Time |

---

## Process 1: Plan

### 1.1 Forecast Accuracy

```
Forecast Accuracy = 1 - (|Actual - Forecast| / Actual)
```

**Worked example:**

| SKU | Forecast qty | Actual qty | |Actual - Forecast| | FA per SKU |
|-----|-------|-------|-------------------|-----------|
| A01 | 1,000 | 1,150 | 150 | 87.0% |
| A02 | 500 | 420 | 80 | 81.0% |
| A03 | 2,000 | 2,050 | 50 | 97.6% |

Weighted average FA (weighted by sales volume):
```
Weighted FA = Σ(Actual_i × FA_i) / Σ(Actual_i)
            = (1150 × 87.0% + 420 × 81.0% + 2050 × 97.6%) / (1150 + 420 + 2050)
            = (1000.5 + 340.2 + 2000.8) / 3620
            = 3341.5 / 3620
            = 92.3%
```

**Industry benchmarks:**
- Consumer goods (stable items): 85–92%
- Electronics (seasonal): 75–85%
- Fashion apparel: 60–75% (a ceiling, because demand is inherently hard to predict)
- Below 70% is a warning level and should trigger S&OP (Sales and Operations Planning) improvement

**Common pitfall:** Do not report Mean Absolute Error (MAE) to senior management in place of FA. MAE has no direction, so it cannot distinguish "shortage" from "overstock."

---

### 1.2 Inventory Days

```
Inventory Days (DOI) = Inventory Value / (Annual COGS / 365)
```

Or equivalently:
```
DOI = Inventory Value × 365 / Annual COGS
```

**Calculation by three categories (more diagnostic value):**

| Inventory type | Formula |
|---------|------|
| Raw Material DOI | Raw Material Inventory / (Annual Material Cost / 365) |
| WIP DOI | WIP Inventory / (Annual COGS / 365) |
| Finished Goods DOI | FG Inventory / (Annual COGS / 365) |

**Industry benchmarks (Finished Goods):**
- E-commerce (fast fashion): 15–25 days
- Consumer electronics: 20–35 days
- Industrial manufacturing: 30–60 days
- Auto parts: 45–90 days

**Warning:** A spike in DOI is usually a lagging indicator of low Forecast Accuracy. Fix Plan first, then look at inventory improvement.

---

### 1.3 Inventory Turnover

```
Inventory Turnover = Annual COGS / Average Inventory
```
(The reciprocal of DOI, multiplied by 365)

---

## Process 2: Source

### 2.1 Supplier On-Time Delivery Rate

```
Supplier OTD = On-Time Deliveries / Total Deliveries × 100%
```

The definition of "on time" must be agreed with the supplier in writing in advance:

| Definition | Description |
|---------|------|
| **Strict** | Contract date only |
| **Window** | Contract date ±1 day |
| **Early** | Early delivery is not penalized; only late delivery loses points |

We recommend using the **Strict** version for internal tracking and the Window version for supplier SLAs.

**Supplier scorecard example:**

| Scoring item | Weight | Calculation | This quarter's score |
|---------|------|---------|---------|
| OTD Rate | 30% | Actual OTD % | 88% → 26.4 |
| Defect Rate | 25% | 100% - Defect% | 98.5% → 24.6 |
| Lead Time Consistency | 20% | 1 - StdDev(LT)/Mean(LT) | 85% → 17.0 |
| Invoice Accuracy | 15% | Correct invoices / Total | 96% → 14.4 |
| Responsiveness | 10% | Share of issues answered within 48h | 90% → 9.0 |
| **Total** | 100% | | **91.4 / 100** |

Grades: ≥90 Grade A (strategic supplier), 75–89 Grade B (improvement plan), <75 Grade C (seek alternatives)

---

### 2.2 Supplier Defect Rate

```
Supplier Defect Rate = Defective Units Received / Total Units Received × 100%
```

**Industry benchmarks:**
- Automotive Tier-1: < 50 PPM (parts per million)
- Consumer electronics: < 0.5% (5,000 PPM)
- General manufacturing: < 1–2%

---

### 2.3 Total Landed Cost

Sourcing decisions cannot look at Unit Price alone:

```
Total Landed Cost = Unit Price
                  + Freight Cost
                  + Import Duty & Taxes
                  + Customs Brokerage
                  + Warehousing-in-Transit
                  + Inspection Cost
                  + Payment Terms Cost (if not Net-0)
```

**Payment Terms Cost calculation:**
```
Payment Terms Cost = Invoice Amount × Annual Cost of Capital × (Payment Days / 365)
```

Example: Supplier A quotes $100/unit (Net 60), Supplier B quotes $102/unit (Net 0), cost of capital 8%:
```
A: $100 + $100 × 8% × (60/365) = $100 + $1.32 = $101.32
B: $102 + $0 = $102.00
```
→ B, which looks more expensive, actually has a higher Landed Cost, but the gap is small; if A's OTD is worse, A may end up costing more.

---

## Process 3: Make

### 3.1 OEE (Overall Equipment Effectiveness)

```
OEE = Availability × Performance × Quality
```

Breakdown of the three factors:

```
Availability  = (Planned Production Time - Downtime) / Planned Production Time
Performance   = (Ideal Cycle Time × Total Units Produced) / Run Time
Quality       = Good Units / Total Units Started
```

**Worked example:**

- Planned hours per shift: 8 hours = 480 minutes
- Planned downtime (changeovers, breaks): 30 minutes → Planned Production Time = 450 minutes
- Unplanned downtime: 45 minutes → Run Time = 405 minutes
- Ideal Cycle Time: 0.5 minutes/unit
- Actual output: 750 units
- Good units: 720 units

```
Availability  = (450 - 45) / 450 = 405 / 450 = 90.0%
Performance   = (0.5 × 750) / 405 = 375 / 405 = 92.6%
Quality       = 720 / 750 = 96.0%

OEE = 90.0% × 92.6% × 96.0% = 80.0%
```

**Industry benchmarks:**
- World-class manufacturing: ≥ 85%
- Average manufacturing: 60–70%
- < 60%: serious problem; start TPM (Total Productive Maintenance) immediately

**OEE diagnostic directions:**

| Which factor is low | Root-cause direction |
|-----------|---------|
| Low Availability | Equipment failures, insufficient maintenance, overly long changeover times |
| Low Performance | Operator skill, unstable material supply, speed losses |
| Low Quality | Process parameters, material quality, design problems |

---

### 3.2 Production Schedule Adherence

```
PSA = Actual Output / Planned Output × 100%
```

Do not confuse it with OEE: PSA measures "plan execution rate," while OEE measures "equipment efficiency." A low PSA may be because the plan itself is unrealistic (poor demand forecasting) rather than a production capacity problem.

---

## Process 4: Deliver

### 4.1 Perfect Order Rate: the most important SCOR Level 1 metric

A perfect order is one that meets all four of the following conditions at once:

```
Perfect Order Rate = (Orders On-Time) × (Orders In-Full) × (Orders Damage-Free) × (Orders with Correct Documentation) / Total Orders × 100%
```

The **multiplicative structure (not additive)** is the key: failure at any single step means the order is not perfect.

**Worked example:**

| Condition | Achievement rate |
|------|-------|
| On-Time | 96% |
| In-Full | 98% |
| Damage-Free | 99% |
| Correct Docs | 99.5% |
| **Perfect Order Rate** | **96% × 98% × 99% × 99.5% = 93.1%** |

Even though every step sits between 96% and 99.5%, the Perfect Order Rate is only 93.1%. This is why the end customer's experience is often worse than what the company believes internally.

**Industry benchmarks:**
- Leading e-commerce companies: ≥ 95%
- Typical B2C: 88–93%
- B2B manufacturing: 90–95%

---

### 4.2 Order-to-Delivery Cycle Time

```
O2D Cycle = Order Receipt → Order Processing → Warehouse Pick/Pack → Carrier Pickup → In-Transit → Last-Mile Delivery
```

Track by stage rather than looking only at total time:

| Stage | Description | Typical time (e-commerce) |
|------|------|----------------|
| Order Processing | Order confirmation, payment verification, ERP order creation | 0–4 hours |
| Pick & Pack | Picking, packing, labeling | 2–24 hours |
| Carrier Pickup | Waiting for pickup | 0–24 hours |
| In-Transit | Line-haul transport | 12–72 hours |
| Last-Mile | Delivery to the consumer | 4–24 hours |

**Only stage-by-stage tracking can pinpoint the bottleneck**: if O2D is too long, first look at which stage has the largest P95 time, not at the overall average.

---

### 4.3 Fill Rate vs. Order Fill Rate

Two metrics that are often confused:

```
Line Fill Rate  = Order Lines Shipped Complete / Total Order Lines
Order Fill Rate = Orders Shipped Complete / Total Orders
```

Order Fill Rate is stricter: if any line item in an order is out of stock, the order does not count as shipped complete.

---

## Process 5: Return

### 5.1 Return Rate

```
Return Rate = Units Returned / Units Shipped × 100%
```

Classifying returns is more valuable for diagnosis:

| Return reason | Typical share (e-commerce) | Remedy direction |
|---------|---------------|---------|
| Item not as described | 20–30% | Revise product copy and images |
| Size/specification mismatch | 25–35% | Size recommendation tools, detailed specifications |
| Quality issues | 10–20% | Trace back to Make/Source |
| Shipping damage | 5–15% | Upgrade packaging materials, carrier SLA |
| Buyer changed their mind | 15–25% | Return policy design |

**Industry benchmarks:**
- Apparel e-commerce: 25–40% (naturally high, no need to panic)
- Consumer electronics: 5–15%
- Industrial goods: < 3%

---

### 5.2 Reverse Logistics Cost Rate

```
RL Cost Rate = Total Reverse Logistics Cost / Total Forward Logistics Cost × 100%
```

Industry estimates put return processing cost at roughly **1.5–2.5 times** the cost of forward shipping, because additional steps such as picking, inspection, re-sorting, repair or destruction are required.

---

## Level 1 Dashboard: Consolidated Benchmarks

| Process | Metric | World-class benchmark | Warning line |
|---------|------|-----------|-------|
| Plan | Forecast Accuracy | ≥ 85% | < 70% |
| Plan | Inventory DOI | Varies by category | 50% above category average |
| Source | Supplier OTD | ≥ 95% | < 85% |
| Source | Supplier Defect Rate | < 0.5% | > 2% |
| Make | OEE | ≥ 85% | < 65% |
| Make | PSA | ≥ 95% | < 85% |
| Deliver | Perfect Order Rate | ≥ 95% | < 88% |
| Deliver | O2D Cycle | Varies by channel | Above competitor average |
| Return | Return Rate | Varies by category | 20% above category average |

---

## Prioritization: When Multiple Processes Fall Below the Warning Line at Once

Follow Theory of Constraints (TOC) logic: find the constraint, and do not try to improve every process at the same time:

1. **Calculate each process's Gap % against its benchmark** (Current vs. Benchmark)
2. **Assess each Gap's impact on customer experience** (a Gap in Deliver directly affects customers; a Gap in Plan is the root cause)
3. **Improvement order**: fix the root-cause Process first (usually Plan), even if the symptoms appear in Deliver

**Decision matrix:**

| Symptom | Surface process | True root cause (fix first) |
|------|---------|----------------|
| Frequent stockouts | Deliver | Plan (low FA) or Source (low OTD) |
| Customers wait too long | Deliver | Make (low OEE → insufficient capacity) |
| Inventory buildup | Plan | Plan (low FA, forecasts running high) |
| High return rate (quality reasons) | Return | Make or Source |
| High total cost | Cost | Requires cross-process breakdown, investigate one by one |
