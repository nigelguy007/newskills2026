# Example: E-commerce Warehouse Fulfillment Process Improvement

## Scenario

TaiStyle is a mid-sized apparel e-commerce company in Taiwan that ships about 800 orders per day. Customer complaints have recently risen sharply, mainly about "shipping is too slow" and "received the wrong item." Operations manager Jessica compiled the following data:

- Average order processing time: 4.2 hours (customer expectation: within 2 hours)
- Shipping error rate: 8.3% (industry benchmark: < 1%)
- The return and exchange rate has risen to 6.1% as a result, costing about NT$420,000 per month
- Warehouse staff: 12 people, three shifts, regularly working overtime

Jessica asks: "Where are we wasting resources? Where should we start improving?"

---

## Analysis

### Step 1: Current-State Value Stream Inventory

Order flow (in sequence):
1. System receives order → 2. Customer service review (manual) → 3. Print pick list → 4. Picker walks to the print area to collect the list → 5. Walk to the storage location to pick → 6. Move to the packing area → 7. Pack → 8. Apply label → 9. Wait for the consolidation area to fill up → 10. Supervisor signs off, then hand over to the carrier

Observation found that pickers walk an average of **380 meters** per order, the distance from the print area to the storage locations averages **120 meters**, and the consolidation area holds shipments until it is full, with an average wait of **55 minutes**.

---

### Step 2: TIMWOOD Waste Identification

| Waste Type | Found? | Description | Impact |
|-----------|--------|-------------|--------|
| Transportation | **Y** | Goods are moved from the staging warehouse to the shipping warehouse, two buildings 80 meters apart, 15-20 trips per day | H |
| Inventory | **Y** | Best-selling items are stocked for 45 days, but the replenishment cycle is only 7 days; the excess inventory ties up NT$2.1M in capital | M |
| Motion | **Y** | Pickers walk 380 meters per order, plus another 120 meters to the print area to collect the list | H |
| Waiting | **Y** | The consolidation area waits until full before releasing, averaging 55 minutes; customer service review wait averages 28 minutes | H |
| Over-production | Y | 900+ paper pick lists are printed daily, about 8% of which are reprinted because of order changes | L |
| Over-processing | **Y** | Every order requires manual customer service review; 95% of orders have no exceptions, so the review is effectively a routine rubber stamp | M |
| Defects | **Y** | Shipping error rate of 8.3%; main causes: small font on the paper pick lists and similar item codes (S/M sizes) | H |

**Highest-impact waste**: Motion (walking distance), Waiting (consolidation release), Defects (error rate)

---

### Step 3: Root Cause Analysis — 8.3% Error Rate (5 Whys)

**Problem**: Shipping error rate of 8.3%

1. **Why 1**: Why are wrong items shipped?
   → Pickers grab the wrong size (S/M/L get confused)

2. **Why 2**: Why are sizes confused?
   → The paper pick list uses an 8pt font and the storage locations are poorly lit, making it hard to read

3. **Why 3**: Why are paper pick lists still in use?
   → The system has no mobile client, and the warehouse has no WiFi coverage

4. **Why 4**: Why was no mobile client set up?
   → Daily shipping volume used to be only 200 orders, so paper was enough; the tools were not reassessed after the business grew

5. **Why 5**: Why were they not reassessed after the business grew?
   → **There is no regular process review mechanism, and no one is responsible for proactively proposing improvements**

**Root cause**: Warehouse tools and processes were not upgraded in step with the growth of the business, and there is no accountability structure for process improvement.

---

### Step 4: DMAIC Improvement Plan

| Phase | Action | Owner | Timeline |
|-------|--------|-------|----------|
| Define | Define the problem: reduce shipping error rate from 8.3% to 1.5%; reduce order processing time from 4.2h to 1.8h | Jessica | Week 1 |
| Measure | Record error types daily (wrong size / wrong item / wrong address) and establish a defect-classification baseline | Warehouse supervisor | Week 1-2 |
| Analyze | Pareto analysis: confirm that 80% of errors are concentrated in "size confusion" (verified, accounting for 71%) | Quality assurance | Week 2 |
| Improve | (1) Introduce a WMS mobile picking system with barcode-scan verification; (2) abolish the wait-until-full consolidation rule and release on a fixed 15-minute schedule instead; (3) automatically approve low-risk orders in the system, so customer service only handles flagged exceptions | IT + Warehouse | Week 3-6 |
| Control | Generate a daily error-rate report automatically; set SPC control limits (UCL = 2%); hold a monthly process review meeting | Jessica | Week 7+ |

---

## Result

```markdown
# Lean Six Sigma Analysis: TaiStyle Warehouse Fulfillment Process

## Current State
- Process: E-commerce order picking → packing → shipping
- Key metric: Shipping error rate / order processing time
- Current performance: Error rate 8.3%, processing time 4.2 hours, monthly loss of NT$420,000

## Waste Identification (TIMWOOD)
| Waste Type | Found? | Description | Impact |
|-----------|--------|-------------|--------|
| Transportation | Y | Goods moved between two buildings, 15-20 times per day | H |
| Inventory | Y | Best-sellers stocked for 45 days, 6.4 times the replenishment cycle | M |
| Motion | Y | 380m walked per order, plus 120m to collect the paper pick list | H |
| Waiting | Y | 55 minutes waiting for consolidation to fill + 28 minutes for customer service review | H |
| Over-production | Y | 72 pick lists reprinted daily (8% change rate) | L |
| Over-processing | Y | 95% of normal orders still need manual review | M |
| Defects | Y | 8.3% error rate, mainly from size confusion | H |

## Root Cause Analysis
Paper pick list (small font + poor lighting) → size confusion → shipping errors
Root cause: Warehouse tools were not upgraded as the business grew, and there is no accountability structure for process improvement

## Improvement Plan (DMAIC)
| Phase | Action | Owner | Timeline |
|-------|--------|-------|----------|
| Define | Set targets: error rate ≤1.5%, processing time ≤1.8h | Jessica | Week 1 |
| Measure | Establish a daily error-type classification baseline | Warehouse supervisor | Week 1-2 |
| Analyze | Pareto confirms 71% of errors are size confusion | Quality assurance | Week 2 |
| Improve | WMS mobile picking + barcode-scan verification; scheduled release; automatic approval of low-risk orders | IT + Warehouse | Week 3-6 |
| Control | Daily error-rate report + SPC control limits (UCL=2%); monthly process review | Jessica | Week 7+ |

## Expected Impact
- Shipping error rate: 8.3% → 1.5% (↓82%)
- Order processing time: 4.2h → 1.8h (↓57%)
- Monthly loss: NT$420,000 → estimated NT$75,000 (↓82%)
- Picker walking distance: 380m/order → estimated 220m/order (no more trips to the printer)
```

> **Note**: Introducing a WMS requires an upfront investment (estimated NT$180,000 setup fee), with a payback period of about **0.4 months** (calculated on monthly savings of NT$345,000). Jessica should prioritize the two zero-cost improvements, "scheduled release" and "automatic approval," while evaluating WMS procurement in parallel. There is no need to wait until the system goes live to start reducing the waiting waste.
