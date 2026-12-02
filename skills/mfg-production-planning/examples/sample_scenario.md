I'll write the example file directly from the provided SKILL.md content.

```markdown
# Example: Q3 Material Prep and Scheduling for a Bicycle Parts Manufacturer

## Scenario

**Company**: **Tengfei Precision (騰飛精機)**, a mid-sized bicycle parts OEM plant in Taichung. Its main products are two aluminum alloy hubs, Hub A and Hub B.

**Problem**: Sales has received confirmed orders from a European customer, and Q3 (July–September) demand jumps sharply. The plant manager asks:

> "We have some stock on hand, but I'm not sure it's enough. Aluminum bar has a 6-week purchasing lead time, and outsourced surface treatment takes 2 weeks. Please plan how much we need to produce each week from July to September, and when to cut material. Otherwise we'll run short of material and have problems with the customer."

**Known information**

| Item | Hub A | Hub B |
|------|-------|-------|
| Current stock (finished goods, start of week) | 320 units | 180 units |
| Safety stock target | 200 units | 150 units |
| Weekly capacity per CNC machine | 600 units (2 machines, 1,200 total) | 600 units (same machines, 1,200 total, shared with Hub A) |
| Main BOM material per unit: aluminum bar | 1.2 kg | 0.9 kg |
| Anodizing (outsourced) | Max 500 units per batch, 2-week lead time | Same as left |
| Aluminum bar purchasing lead time | 6 weeks | 6 weeks |

**Q3 customer orders (confirmed)**

| Week | Hub A orders | Hub B orders |
|------|-----------|-----------|
| W1 (7/6) | 400 | 300 |
| W2 (7/13) | 400 | 300 |
| W3 (7/20) | 500 | 350 |
| W4 (7/27) | 500 | 350 |
| W5 (8/3) | 600 | 400 |
| W6 (8/10) | 600 | 400 |
| W7 (8/17) | 550 | 380 |
| W8 (8/24) | 550 | 380 |
| W9 (8/31) | 500 | 350 |
| W10 (9/7) | 500 | 350 |
| W11 (9/14) | 450 | 320 |
| W12 (9/21) | 450 | 320 |

---

## Analysis

### Step 1 — Demand vs. Capacity Check (S&OP level)

Total Q3 demand:

- Hub A: 5,000 units; Hub B: 3,900 units; **total 8,900 units**
- The CNC machines are shared, with total weekly capacity of 1,200 units (both models combined)
- Q3 has 12 weeks → available capacity: 12 × 1,200 = **14,400 units** ✓ (capacity is sufficient overall, but the allocation in peak weeks needs to be confirmed)

Peak weeks (W5, W6): Hub A 600 + Hub B 400 = **1,000 units**, under the 1,200 limit but leaving only a 200-unit buffer. **Warning: any equipment downtime or quality rework will lead directly to a stockout.**

---

### Step 2 — Build the MPS (Master Production Schedule)

Formula: `Production this week = orders this week − opening stock + safety stock target (top up the shortfall if opening stock is below safety stock)`

Simplified: `MPS production = MAX(0, order demand − (opening stock − safety stock))`

**Hub A MPS (safety stock 200 units)**

| Week | Opening stock | Orders | MPS production | Closing stock |
|------|---------|------|---------|---------|
| W1 | 320 | 400 | 280 | 200 |
| W2 | 200 | 400 | 400 | 200 |
| W3 | 200 | 500 | 500 | 200 |
| W4 | 200 | 500 | 500 | 200 |
| W5 | 200 | 600 | 600 | 200 |
| W6 | 200 | 600 | 600 | 200 |
| W7 | 200 | 550 | 550 | 200 |
| W8 | 200 | 550 | 550 | 200 |
| W9 | 200 | 500 | 500 | 200 |
| W10 | 200 | 500 | 500 | 200 |
| W11 | 200 | 450 | 450 | 200 |
| W12 | 200 | 450 | 450 | 200 |

Hub A total production: **5,880 units**

**Hub B MPS (safety stock 150 units)**

| Week | Opening stock | Orders | MPS production | Closing stock |
|------|---------|------|---------|---------|
| W1 | 180 | 300 | 270 | 150 |
| W2 | 150 | 300 | 300 | 150 |
| W3 | 150 | 350 | 350 | 150 |
| W4 | 150 | 350 | 350 | 150 |
| W5 | 150 | 400 | 400 | 150 |
| W6 | 150 | 400 | 400 | 150 |
| W7 | 150 | 380 | 380 | 150 |
| W8 | 150 | 380 | 380 | 150 |
| W9 | 150 | 350 | 350 | 150 |
| W10 | 150 | 350 | 350 | 150 |
| W11 | 150 | 320 | 320 | 150 |
| W12 | 150 | 320 | 320 | 150 |

Hub B total production: **3,870 units**

**Capacity validation**

| Week | Hub A MPS | Hub B MPS | Total | Limit | Status |
|------|----------|----------|------|------|------|
| W1 | 280 | 270 | 550 | 1,200 | ✓ |
| W5 | 600 | 400 | 1,000 | 1,200 | ⚠ Buffer only 200 |
| W6 | 600 | 400 | 1,000 | 1,200 | ⚠ Buffer only 200 |

→ Capacity is feasible overall. The schedule for W5–W6 should be frozen, and no order insertions should be allowed in those two weeks.

---

### Step 3 — MRP Material Requirements Explosion

**Aluminum bar requirement calculation (BOM explosion)**

| Week | Hub A production | Hub A bar (×1.2 kg) | Hub B production | Hub B bar (×0.9 kg) | Bar required this week |
|------|-----------|---------------------|-----------|---------------------|------------|
| W1 | 280 | 336 kg | 270 | 243 kg | **579 kg** |
| W2 | 400 | 480 kg | 300 | 270 kg | **750 kg** |
| W3 | 500 | 600 kg | 350 | 315 kg | **915 kg** |
| W4 | 500 | 600 kg | 350 | 315 kg | **915 kg** |
| W5 | 600 | 720 kg | 400 | 360 kg | **1,080 kg** |
| W6 | 600 | 720 kg | 400 | 360 kg | **1,080 kg** |
| W7–W12 | … | … | … | … | 800–870 kg/week |

**Backward scheduling of purchases (lead time 6 weeks)**

`PO release date = production requirement week − 6 weeks`

| Purchase batch | Production weeks covered | Order week (counting from now) | Aluminum bar quantity |
|---------|----------|----------------|---------|
| PO-01 | W1–W2 | **Immediately (this week)** | 1,329 kg |
| PO-02 | W3–W4 | Complete before W1 | 1,830 kg |
| PO-03 | W5–W6 | Complete before W2 | 2,160 kg |
| PO-04 | W7–W9 | Complete before W3 | 2,520 kg |
| PO-05 | W10–W12 | Complete before W5 | 2,400 kg |

> ⚠️ **PO-01 must be placed immediately this week**, otherwise W1 production will run short of material.

**Outsourced anodizing schedule (2-week lead time, max 500 units per batch)**

W5–W6 are the peak weeks. Hub A at 600 units per week exceeds the single-batch limit, so it must be split into 2 batches for outsourcing:

| Treatment batch | Product | Send-out week | Return week | Units |
|---------|------|-------|-------|-----|
| ANO-01 | Hub A | W3 | W5 | 500 |
| ANO-02 | Hub A | W3 | W5 | 100 (combined with Hub B in one batch) |
| ANO-03 | Hub B | W3 | W5 | 400 |

---

### Step 4 — Scheduling Priority (EDD logic)

In peak weeks, use **EDD (Earliest Due Date)**: orders with the nearest shipping deadline are loaded onto the CNC machines first:

- Hub A customer due dates come before Hub B → in peak weeks, fill Hub A first and allocate the remaining capacity to Hub B
- In non-peak weeks (W1–W4, W9–W12), the two models can be mixed, using idle time for changeover practice (an SMED opportunity)

---

## Result

```markdown
# Production Plan: Tengfei Precision Q3 2026 (July–September)

## Demand vs Capacity
| Week | Demand (A+B) | Available Capacity | Gap |
|------|-------------|-------------------|-----|
| W1 | 550 | 1,200 | +650 |
| W5 | 1,000 | 1,200 | +200 ⚠ |
| W6 | 1,000 | 1,200 | +200 ⚠ |
| W12 | 770 | 1,200 | +430 |

## Master Production Schedule
| Week | Hub A | Hub B | Total |
|------|-------|-------|-------|
| W1 | 280 | 270 | 550 |
| W2 | 400 | 300 | 700 |
| W3 | 500 | 350 | 850 |
| W4 | 500 | 350 | 850 |
| W5 | 600 | 400 | 1,000 |
| W6 | 600 | 400 | 1,000 |
| W7 | 550 | 380 | 930 |
| W8 | 550 | 380 | 930 |
| W9 | 500 | 350 | 850 |
| W10 | 500 | 350 | 850 |
| W11 | 450 | 320 | 770 |
| W12 | 450 | 320 | 770 |

## Material Requirements
| Material | Quantity | Order Date | Supplier | Lead Time |
|----------|---------|-----------|----------|-----------|
| Aluminum bar PO-01 | 1,329 kg | **Immediately, this week** | China Steel Aluminum (中鋼鋁業) | 6 weeks |
| Aluminum bar PO-02 | 1,830 kg | W1 (7/6) | China Steel Aluminum (中鋼鋁業) | 6 weeks |
| Aluminum bar PO-03 | 2,160 kg | W2 (7/13) | China Steel Aluminum (中鋼鋁業) | 6 weeks |
| Aluminum bar PO-04 | 2,520 kg | W3 (7/20) | China Steel Aluminum (中鋼鋁業) | 6 weeks |
| Aluminum bar PO-05 | 2,400 kg | W5 (8/3) | China Steel Aluminum (中鋼鋁業) | 6 weeks |
| Anodizing ANO-01 | Hub A 500 units | Send out W3 | Taiwan Surface Treatment (台灣表面) | 2 weeks |
| Anodizing ANO-03 | Hub B 400 units | Send out W3 | Taiwan Surface Treatment (台灣表面) | 2 weeks |

## Scheduling
| Work Center | Priority Rule | Notes |
|------------|--------------|-------|
| CNC #1 #2 | EDD (Hub A first) | W5–W6 frozen, no order insertions |
| Outsourced anodizing | Send out 2 weeks ahead | Max 500 units per batch, must split batches |
```

**Three immediate actions**

1. **Place PO-01 today** (1,329 kg of aluminum bar). Missing this means a material shortage.
2. **Freeze the W5–W6 schedule** and tell Sales that any new orders must be scheduled for W7 or later.
3. **Arrange the anodizing send-out in W3** (ANO-01 + ANO-03) to make sure the parts are back before the W5 peak.
```
