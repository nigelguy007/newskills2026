# Example: Inventory Imbalance Diagnosis for a Taiwanese Outdoor Brand

## Scenario

**Company**: TrailPeak Outdoor Gear (Taiwanese e-commerce company selling mainly mountaineering and hiking gear)
**Timing**: After the close of Q1 2026
**User question**:

> We've noticed a contradiction recently: our mountaineering backpacks and waterproof jackets are often out of stock and customers are complaining, yet the warehouse as a whole is nearly bursting. Finance says our inventory value is 40% higher than the same period last year, but revenue has only grown 12%. Can you help me figure out what's going wrong?

**Data provided**:

| SKU | Product Name | Annual Sales (NTD) | Ending Inventory (NTD) | Annual COGS | Avg. Daily Sales (units/day) | Daily Demand Std. Dev. | Supplier Lead Time |
|-----|------|--------------|--------------|---------|----------------|------------|-------------|
| BP-01 | 50L Mountaineering Backpack | 3,200,000 | 180,000 | 2,240,000 | 14 units | 3.2 | 21 days |
| JK-02 | Gore-Tex Waterproof Jacket | 2,800,000 | 120,000 | 1,960,000 | 11 units | 2.8 | 28 days |
| TK-03 | Quick-Dry Moisture-Wicking Shirt | 1,100,000 | 950,000 | 770,000 | 18 units | 4.1 | 14 days |
| PL-04 | Trekking Poles (pair) | 680,000 | 1,200,000 | 476,000 | 6 units | 1.5 | 30 days |
| CP-05 | Tent | 520,000 | 890,000 | 364,000 | 3 units | 0.9 | 45 days |
| BT-06 | Hiking Boots | 410,000 | 1,450,000 | 287,000 | 4 units | 1.1 | 35 days |
| SC-07 | Cookware Set | 290,000 | 680,000 | 203,000 | 4 units | 0.8 | 20 days |
| SX-08 | Hiking Socks (10-pack) | 180,000 | 1,100,000 | 126,000 | 22 units | 5.0 | 7 days |

**Overall figures**:
- Average inventory (full year): NTD 5,800,000
- Total annual COGS: NTD 6,426,000
- Order Fill Rate: 89% (last 90 days)
- Stockout events: concentrated mainly in BP-01 and JK-02

---

## Analysis

### Phase 1: Overall Health Check

**Inventory turnover**:
```
Turnover = COGS / Average Inventory = 6,426,000 / 5,800,000 = 1.11x/year
```

**Days of Inventory (DOI)**:
```
DOI = 365 / 1.11 = 329 days
```

**Assessment**: A healthy turnover rate in the outdoor gear industry is roughly 4–6x/year (DOI ≈ 60–90 days). TrailPeak's current DOI of 329 days is 3–5 times the healthy level, indicating severe inventory overstock.

A Fill Rate of 89% is well below the 95% target, which confirms that the customer complaints are justified.

---

### Phase 2: ABC Classification

Ranked by annual sales:

| Rank | SKU | Sales | Cumulative % | ABC |
|----------|-----|--------|------|-----|
| 1 | BP-01 | 3,200,000 | 34.8% | A |
| 2 | JK-02 | 2,800,000 | 65.3% | A |
| 3 | TK-03 | 1,100,000 | 77.3% | B |
| 4 | PL-04 | 680,000 | 84.7% | B |
| 5 | CP-05 | 520,000 | 90.3% | B |
| 6 | BT-06 | 410,000 | 94.8% | C |
| 7 | SC-07 | 290,000 | 97.9% | C |
| 8 | SX-08 | 180,000 | 100.0% | C |

**Class A** (2 SKUs, 25% of SKUs) → contributes 65.3% of revenue  
**Class B** (3 SKUs, 37.5% of SKUs) → contributes 25% of revenue  
**Class C** (3 SKUs, 37.5% of SKUs) → contributes 9.7% of revenue

---

### Phase 3: Days of Inventory per SKU

```
DOI (per SKU) = Ending Inventory / (Annual COGS / 365)
```

| SKU | ABC | DOI (days) | Status |
|-----|-----|---------|-----|
| BP-01 | A | 180,000 / (2,240,000/365) = **29 days** | 🔴 Severely low |
| JK-02 | A | 120,000 / (1,960,000/365) = **22 days** | 🔴 Severely low |
| TK-03 | B | 950,000 / (770,000/365) = **450 days** | 🔴 Severe overstock |
| PL-04 | B | 1,200,000 / (476,000/365) = **920 days** | 🔴 Severe overstock |
| CP-05 | B | 890,000 / (364,000/365) = **893 days** | 🔴 Severe overstock |
| BT-06 | C | 1,450,000 / (287,000/365) = **1,845 days** | 🔴 Dead stock risk |
| SC-07 | C | 680,000 / (203,000/365) = **1,223 days** | 🔴 Dead stock risk |
| SX-08 | C | 1,100,000 / (126,000/365) = **3,187 days** | 🔴 Severe dead stock |

**Root problem confirmed**: Fast-moving Class A items are severely out of stock, while slow-moving Class C items are heavily overstocked.

---

### Phase 4: Safety Stock Calculation (Class A)

Target service level: 95% (Z = 1.65)

**BP-01 (50L Mountaineering Backpack, 21-day lead time)**:
```
Safety Stock = 1.65 × 3.2 × √21 = 1.65 × 3.2 × 4.58 = 24.2 ≈ 25 units
Reorder Point = (14 × 21) + 25 = 294 + 25 = 319 units
```

**JK-02 (Gore-Tex Jacket, 28-day lead time)**:
```
Safety Stock = 1.65 × 2.8 × √28 = 1.65 × 2.8 × 5.29 = 24.4 ≈ 25 units
Reorder Point = (11 × 28) + 25 = 308 + 25 = 333 units
```

Converted at COGS, current BP-01 stock is roughly 126 units and JK-02 roughly 61 units. JK-02 is already near its Reorder Point; BP-01 still has some buffer, but with a 21-day lead time it needs to be purchased immediately.

---

## Result

```markdown
# Inventory Health Report: TrailPeak Outdoor Gear

## Summary
| Metric | Current | Target | Status |
|--------|---------|--------|--------|
| Turnover | 1.1x | 4-6x | 🔴 |
| DOI | 329 days | 60-90 days | 🔴 |
| Fill Rate | 89% | >95% | 🔴 |
| Dead Stock % | BT-06/SC-07/SX-08 estimated >5 years of stock | <10% SKU | 🔴 |

## ABC Distribution
| Class | SKUs | Revenue % | Avg DOI | Issue |
|-------|------|----------|---------|-------|
| A | 2 | 65.3% | 26 days | Severe stockouts, below safety stock |
| B | 3 | 25.0% | 754 days | Overstocked by more than 2 years |
| C | 3 | 9.7% | 2,085 days | Dead stock, tying up large amounts of cash |

## Top Issues

1. **Class A stockout crisis**: BP-01 and JK-02 together contribute 65% of revenue, yet their DOI is only 22–29 days, below
   the lead time (21–28 days), which means the current replenishment frequency can no longer sustain a 95% service level.
   → Trigger purchasing immediately: reorder 300+ units of BP-01 and 300+ units of JK-02.

2. **Class C dead stock tying up capital**: SX-08 (hiking socks) has a DOI of 3,187 days; at the current sales rate it would take 8.7
   years to clear. BT-06 and SC-07 also exceed 3 years. Combined inventory of the three is NTD 3,230,000,
   47% of total inventory; annual storage and capital cost (estimated at 25%) = NTD 807,500/year burned for nothing.

3. **Structural procurement error**: Fast-selling Class A items are out of stock while slow-selling Class C items pile up, suggesting purchasing decisions are not tiered by
   ABC and may be using a uniform "fixed lot size" or "supplier minimum order quantity" approach.

## Recommendations

1. **Replenish Class A immediately (this week)**
   - BP-01: Order 400 units (covers the 21-day lead time + 25 units of safety stock + buffer)
   - JK-02: Order 380 units; if the supplier's MOQ is an issue, negotiate with the supplier to shorten the lead time to 21 days
   - Expected effect: Fill Rate recovers from 89% to ≥95%, stopping an estimated NTD 400,000+ in lost orders in Q2

2. **Clear Class C dead stock (start within 30 days)**
   - SX-08 hiking socks: bundle as a free gift with qualifying BP-01 purchases, or package into a discounted "beginner hiking set"
   - BT-06 hiking boots, SC-07 cookware: 50% off promotions, or contact outdoor communities / second-hand platforms to clear out
   - Goal: recover NTD 1,500,000 in cash within 90 days, freeing up warehouse space for Class A stock
   - Note: CP-05 tents are seasonal (Q2 camping peak); hold off on promotions and let them sell down naturally in April–May

3. **Establish a tiered purchasing system (live before next quarter)**
   - Class A: Set Reorder Point to trigger automatically (BP-01: 319 units, JK-02: 333 units)
   - Class B: Month-end stock count, adjusting next quarter's stock based on actual monthly sales
   - Class C: Use a Min/Max strategy (Max = 60 days of stock), no large advance purchases
```

> **Iron Law check**: The 2 Class A SKUs account for 65% of revenue yet have only 26 days of inventory left, while the 3 Class C
> SKUs account for 10% of revenue yet have piled up 2,000+ days of inventory. The root cause is "treating all SKUs equally"—
> using the same replenishment logic for backpacks and hiking socks, which leads to misallocated resources.

---
Skipped: I did not recompute the figures in the tables; they are carried over as in the source (e.g. the source's reorder-point and COGS-to-units conversions are unverified). Risk: the source's "Dead Stock %" row and a few arithmetic claims may not tie out exactly.
