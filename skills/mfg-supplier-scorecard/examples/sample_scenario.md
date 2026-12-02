# Example: Quarterly Connector Supplier Evaluation and Phase-Out Decision

## Scenario

**Apex Circuit** is a mid-sized Taiwanese EMS (electronics manufacturing services) company with annual output of about NT$1.2 billion, mainly taking contract manufacturing orders for consumer electronics from European and American brands. Allen, the head of Procurement, comes to the system with the following problem:

> "We have three connector suppliers: Xiechin Electronics (協鑫電子), Fuda Precision (富達精密), and a mainland China manufacturer, Fuding Technology (福鼎科技). Delivery has been a problem all through Q1, and our customer has already chased us twice. I need a scoring result so I can decide whether to shift Fuding's share to Xiechin, and whether any of them needs an improvement plan."

Available data (Q1 2026, January–March):

| Metric | Xiechin Electronics | Fuda Precision | Fuding Technology |
|------|---------|---------|---------|
| Incoming defect rate | 320 PPM | 180 PPM | 1,450 PPM |
| Corrective action response time | 5 days | 3 days | 22 days |
| ISO 9001 certification | ✓ | ✓ | ✗ |
| On-time delivery rate | 91% | 97% | 74% |
| Average lead time | 18 days | 21 days | 14 days |
| Rush-order flexibility | Yes, +15% expedite fee | Yes, no expedite fee | No |
| Unit price (vs. target) | +3% | +8% | −12% |
| Payment terms | Net 60 | Net 45 | Net 30 |
| Sales response time | Within 4 hours | Within 2 hours | 1–3 days |
| Technical support | Average | Proactively proposes improvements | No on-site support |

Dimension weights set by Allen (reflecting a quality-first strategy for a mixed medical and consumer electronics line):
- Quality 40% / Delivery 30% / Cost 20% / Service 10%

---

## Analysis

### Step 1: Define the KPI scoring criteria (1–5 points)

**Quality KPIs (40%)**

| Score | Incoming defect rate | Corrective action response time | Certification status |
|-----|----------|------------|--------|
| 5 | <200 PPM | ≤3 days | ISO 9001 + IATF |
| 4 | 200–500 PPM | 4–7 days | ISO 9001 |
| 3 | 500–1,000 PPM | 8–14 days | Equivalent system |
| 2 | 1,000–2,000 PPM | 15–30 days | None, but has an improvement plan |
| 1 | >2,000 PPM | >30 days | None |

**Delivery KPIs (30%)**

| Score | On-time delivery rate | Lead time competitiveness | Rush-order flexibility |
|-----|----------|------------|--------|
| 5 | >98% | Shortest in the industry | Yes, no surcharge |
| 4 | 95–98% | Slightly shorter than average | Yes, reasonable fee |
| 3 | 90–95% | Equal to industry average | Partial support |
| 2 | 80–90% | Longer than industry average | Rarely supported |
| 1 | <80% | Not competitive | None |

**Cost KPIs (20%)**

| Score | Unit price vs. target | Payment terms |
|-----|------------|--------|
| 5 | −5% or lower | Net 60+ |
| 4 | −5% to 0% | Net 45–60 |
| 3 | 0% to +5% | Net 30–45 |
| 2 | +5% to +10% | Net 30 |
| 1 | +10% or higher | <Net 30 |

**Service KPIs (10%)**

| Score | Sales response | Technical support |
|-----|--------|--------|
| 5 | <1 hour | Proactive on-site presence + improvement proposals |
| 4 | 1–4 hours | Proactive proposals |
| 3 | 4–8 hours | Reactive but timely |
| 2 | 8–24 hours | Slow to respond |
| 1 | >24 hours | No support |

---

### Step 2: Score each supplier

#### Xiechin Electronics

| KPI | Actual data | Score |
|-----|--------|-----|
| Incoming defect rate 320 PPM | In the 200–500 PPM band | 4 |
| Corrective action response 5 days | 4–7 days | 4 |
| ISO 9001 ✓ | Certified | 4 |
| On-time delivery 91% | 90–95% | 3 |
| Rush-order flexibility: yes (+15%) | Yes, reasonable fee | 4 |
| Unit price +3% | 0%–+5% | 3 |
| Payment Net 60 | Net 60+ | 5 |
| Sales response within 4 hours | 1–4 hours | 4 |
| Technical support: average | Reactive but timely | 3 |

Quality average: (4+4+4)/3 = **4.0**
Delivery average: on-time delivery 3, rush-order flexibility 4, plus lead time (18 days, slightly long, 3 points) → (3+3+4)/3 = **3.3**
Cost average: (3+5)/2 = **4.0**
Service average: (4+3)/2 = **3.5**

Weighted total:
```
4.0 × 0.40 = 1.60
3.3 × 0.30 = 0.99
4.0 × 0.20 = 0.80
3.5 × 0.10 = 0.35
Total = 3.74
```

---

#### Fuda Precision

| KPI | Actual data | Score |
|-----|--------|-----|
| Incoming defect rate 180 PPM | <200 PPM | 5 |
| Corrective action response 3 days | ≤3 days | 5 |
| ISO 9001 ✓ | Certified | 4 |
| On-time delivery 97% | 95–98% | 4 |
| Rush-order flexibility: yes (no expedite fee) | Yes, no surcharge | 5 |
| Lead time 21 days | Slightly long, 3 points | 3 |
| Unit price +8% | +5%–+10% | 2 |
| Payment Net 45 | Net 45–60 | 4 |
| Sales response within 2 hours | 1–4 hours | 4 |
| Technical support: proactive proposals | Proactive proposals | 4 |

Quality average: (5+5+4)/3 = **4.67**
Delivery average: (4+5+3)/3 = **4.0**
Cost average: (2+4)/2 = **3.0**
Service average: (4+4)/2 = **4.0**

Weighted total:
```
4.67 × 0.40 = 1.87
4.00 × 0.30 = 1.20
3.00 × 0.20 = 0.60
4.00 × 0.10 = 0.40
Total = 4.07
```

---

#### Fuding Technology

| KPI | Actual data | Score |
|-----|--------|-----|
| Incoming defect rate 1,450 PPM | 1,000–2,000 PPM | 2 |
| Corrective action response 22 days | 15–30 days | 2 |
| No ISO 9001 | None, no sign of an improvement plan | 1 |
| On-time delivery 74% | <80% | 1 |
| Rush-order flexibility: none | None | 1 |
| Lead time 14 days | Slightly short, 4 points | 4 |
| Unit price −12% | −5% or lower | 5 |
| Payment Net 30 | Net 30 | 2 |
| Sales response 1–3 days | >24 hours | 1 |
| Technical support: none | No support | 1 |

Quality average: (2+2+1)/3 = **1.67**
Delivery average: (1+1+4)/3 = **2.0**
Cost average: (5+2)/2 = **3.5**
Service average: (1+1)/2 = **1.0**

Weighted total:
```
1.67 × 0.40 = 0.67
2.00 × 0.30 = 0.60
3.50 × 0.20 = 0.70
1.00 × 0.10 = 0.10
Total = 2.07
```

> **Note**: Once TCO (total cost of ownership) is calculated, Fuding's low unit price (−12%) turns out to be an illusion. In Q1, four incoming-inspection batches were rejected. Each batch cost about NT$45,000 to handle (warehousing, round-trip freight, engineering investigation). Add two line stoppages totaling 6 hours (NT$180,000), and the hidden cost for Q1 comes to NT$360,000. Estimated against purchase volume, the actual TCO unit price is already about 7% higher than Xiechin's.

---

### Step 3: Risk assessment

| Risk | Xiechin Electronics | Fuda Precision | Fuding Technology |
|------|---------|---------|---------|
| Single-source risk | Medium (can be replaced by Fuda) | Medium | Low (already planned for phase-out) |
| Geographic risk | Low (Taiwan) | Low (Taiwan) | High (China: tariffs + geopolitics) |
| Financial stability | Medium (privately held, limited information) | High (publicly listed) | Low (new factory, under 2 years old) |
| Capacity expansion | Medium | High | Unknown |

---

## Result

# Supplier Scorecard: Q1 2026 Connector Supplier Evaluation

## Overview

| Supplier | Weighted total | Grade | Strategic action |
|--------|---------|------|--------|
| Fuda Precision | **4.07 / 5.0** | **A** | Preferred supplier, increase share |
| Xiechin Electronics | **3.74 / 5.0** | **B** | Maintain, target delivery improvement |
| Fuding Technology | **2.07 / 5.0** | **C⁻** | Freeze new orders immediately, 90-day evaluation for exit |

---

## Detailed scores: Fuda Precision

| Dimension | Weight | Score | Weighted |
|-----------|--------|-------|---------|
| Quality | 40% | 4.67 | 1.87 |
| Cost | 20% | 3.00 | 0.60 |
| Delivery | 30% | 4.00 | 1.20 |
| Service | 10% | 4.00 | 0.40 |
| **Total** | **100%** | — | **4.07** |

## Detailed scores: Xiechin Electronics

| Dimension | Weight | Score | Weighted |
|-----------|--------|-------|---------|
| Quality | 40% | 4.00 | 1.60 |
| Cost | 20% | 4.00 | 0.80 |
| Delivery | 30% | 3.33 | 0.99 |
| Service | 10% | 3.50 | 0.35 |
| **Total** | **100%** | — | **3.74** |

## Detailed scores: Fuding Technology

| Dimension | Weight | Score | Weighted |
|-----------|--------|-------|---------|
| Quality | 40% | 1.67 | 0.67 |
| Cost | 20% | 3.50 | 0.70 |
| Delivery | 30% | 2.00 | 0.60 |
| Service | 10% | 1.00 | 0.10 |
| **Total** | **100%** | — | **2.07** |

---

## Risk summary

| Risk | Level | Mitigation |
|------|------|--------|
| Fuding geopolitical risk | High | Stop new orders immediately, shift volume to Xiechin |
| Xiechin delivery instability | Medium | Require a lead time improvement plan before Q2 |
| Fuda holds only one certification (ISO 9001) | Low | Recommend evaluating an IATF upgrade, in preparation for the medical line |
| Dual-source concentration in Taiwan | Medium | Evaluate a Southeast Asian backup source in the medium term |

---

## Action plan

**Immediate (April 2026)**
- Shift Fuding's entire Q2 share (about 30% of purchase volume) to Xiechin Electronics
- Notify Fuding: new orders are frozen and they enter a 90-day observation period (a quality improvement plan, including a timeline for obtaining ISO 9001, must be submitted by 4/30)
- Elevate Fuda Precision to primary supplier and negotiate an annual framework agreement

**Short term (Q2 2026)**
- Xiechin: require a delivery improvement plan (target: raise on-time rate from 91% to 95%+), reviewed monthly
- Fuding: if by 6/30 they cannot show PPM reduced to below 800 and a path to certification, formally begin the exit

**Medium term (H2 2026)**
- Evaluate a fourth supplier (Southeast Asia or Japan preferred) to reduce Taiwan concentration risk
