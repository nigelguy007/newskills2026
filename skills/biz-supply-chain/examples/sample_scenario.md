# Example: Supply Chain Diagnosis for a Taiwanese Health Supplement Brand

## Scenario

**Company**: NutriForce Taiwan (a Taiwanese direct-sales health supplement brand, annual revenue NT$420 million)
**Channels**: Official website DTC + momo + Shopee (蝦皮), own warehouse in Taoyuan, raw material suppliers located in Taiwan, New Zealand and Japan

**User question**:
> Customer complaints have surged recently, mainly for two reasons: 1) We are often out of stock, and customers wait more than two weeks for delivery after ordering; 2) Our return rate has climbed from 6% last year to 11% this year, and we don't know where to start fixing it.

---

## Analysis

### Step 1: Supply Chain Map

```
[Raw material suppliers] → [Source] → [Make: contract manufacturer/New Taipei City] → [Deliver: Taoyuan warehouse → home delivery] → [Customer]
                  ↑               ↑                          ↑
               [Plan: S&OP held monthly, managed in Excel]
                              [Return: handled manually by customer service]
```

**Node list**:
- Raw materials: whey protein (New Zealand, lead time 45 days), collagen peptides (Japan, lead time 30 days), local herbal extracts (Taiwan, 7 days)
- Contract manufacturer: 1 (a small Taipei contract manufacturer, capacity 50,000 bottles/month)
- Warehousing: owned, Taoyuan, 200 ping (坪)
- Logistics: Black Cat Express (黑貓宅急便, main carrier) + Shopee logistics (for Shopee orders)

---

### Step 2: Measurement by Process

| Process | Metric | Current | Industry benchmark | Gap |
|---------|--------|---------|--------------------|-----|
| Plan | Forecast accuracy | 54% | 85%+ | **-31%** |
| Plan | Days of inventory | 52 days (finished goods) / 78 days (raw materials) | 30–45 days | Too much raw material, too little finished goods |
| Source | Supplier on-time rate | New Zealand supplier 71%, Japan 88%, Taiwan 96% | 95%+ | New Zealand **-24%** |
| Source | Incoming material defect rate | 1.2% | <1% | Slightly over target |
| Make | OEE (Overall Equipment Effectiveness) | Not measured (only output is tracked) | 85%+ | No data |
| Make | Schedule attainment | 82% | 95%+ | **-13%** |
| Deliver | Perfect order rate | 87% | 95%+ | **-8%** |
| Deliver | Order-to-delivery cycle time | Average 11 days (should be 3 days) | 3–5 days | **+8 days** |
| Return | Return rate | 11% | <5% | **+6%** |

**Return reason breakdown** (sample of 200 return orders):
- Product quality issues (abnormal taste or color): 48%
- Wrong shipment (wrong SKU sent): 27%
- Damaged goods (broken packaging): 18%
- Other (change of mind): 7%

---

### Step 3: Identifying the Weakest Link

**Plan is the root problem** (forecast accuracy is only 54%, the largest gap)

Logic chain:
1. Poor Plan → cannot procure materials accurately → raw material inventory piles up (78 days) while the wrong items run short
2. When raw materials run short → Make schedule is disrupted (attainment 82%) → finished goods cannot be replenished
3. Finished goods out of stock → order backlog → delivery cycle time balloons to 11 days
4. Customers wait long + the contract manufacturer rushes production with lax quality control → quality complaints → return rate rises

**Old approach that violates the Iron Law**: The company previously improved only Deliver (switching to a faster freight carrier), but the root cause is in Plan, so switching carriers did not help.

---

### Step 4: Improvement Priorities

**P1 (immediate) — Plan: Improve forecast accuracy**
- Current state: looks only at last month's sales, without incorporating the promotion calendar or platform sales events (618, Double 11 (雙11))
- Action: Build a rolling 13-week demand plan and feed platform promotion dates (known 8 weeks in advance) into the forecast model
- Target: raise forecast accuracy from 54% → 72% within 3 months

**P2 (30 days) — Source: Address the New Zealand supplier risk**
- Current state: single source, lead time 45 days, on-time rate 71%
- Action: Bring in a second supplier (Australian backup); agree on VMI (vendor-managed inventory) with the primary supplier to hold 30 days of safety stock
- Target: on-time rate 95%+; bring the risk of material stockouts under control

**P3 (60 days) — Return: Address quality and picking errors**
- Of the return reasons, 48% are quality and 27% are wrong shipments, so 75% in total are preventable
- Action ①: Require the contract manufacturer to adopt pre-shipment AQL (Acceptable Quality Limit) sampling inspection (Level II), with a defect rate target of <0.5%
- Action ②: Introduce barcode-scan shipping verification at the warehouse (scan and match each SKU's barcode before shipping) to eliminate manual picking errors
- Target: reduce the return rate from 11% to below 6% (saving about NT$800,000 per year in reverse logistics costs)

---

## Result

```markdown
# Supply Chain Analysis: NutriForce Taiwan

## Supply Chain Map
New Zealand/Japan/Taiwan raw material suppliers → [Source] → [Make: New Taipei contract manufacturer] → [Deliver: Taoyuan warehouse → Black Cat] → Customer
                                  ↑ [Plan: monthly Excel S&OP] ↑
                                          [Return: manual customer service] ←

## SCOR Performance Dashboard
| Process | Key Metric | Current | Benchmark | Gap |
|---------|-----------|---------|-----------|-----|
| Plan | Forecast accuracy | 54% | 85%+ | **-31%** |
| Source | Supplier on-time rate (primary) | 71% | 95%+ | **-24%** |
| Make | Schedule attainment | 82% | 95%+ | -13% |
| Deliver | Perfect order rate | 87% | 95%+ | -8% |
| Return | Return rate | 11% | <5% | **+6%** |

## Weakest Link Analysis
**Plan** (gap -31%) is the root cause. Inaccurate forecasts lead to wrong material procurement → contract manufacturing schedule spirals out of control →
finished goods stockouts and backlogs → delivery cycle time balloons to 11 days. The worsening return rate is compounded by
contract manufacturer quality and warehouse picking errors, not by Deliver itself.

## Improvement Recommendations
1. **Plan**: Build a rolling 13-week demand plan + integrate the promotion calendar
   → forecast accuracy 54% → 72%; finished goods inventory days reduced from 52 to 35 (freeing up about NT$2 million in capital tied up in inventory)
2. **Source**: Bring in an Australian backup supplier + VMI agreement with the primary New Zealand supplier
   → on-time rate 71% → 95%; material stockout risk eliminated
3. **Return**: Contract manufacturer AQL sampling inspection + warehouse barcode-scan shipping verification
   → return rate 11% → 6%; annual reverse logistics savings of ~NT$800,000

**Not recommended as a priority action**: Switching logistics providers. The root cause of slow delivery is stockout backlog,
not the speed of Black Cat itself. Switching providers does not solve the Plan problem and would be an ineffective investment.
```
