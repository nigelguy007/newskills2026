# Example: Is the Singles' Day (Double 11) Discount Campaign Worth It?

## Scenario

**FreshBox** is a mid-sized Taiwanese fresh-food e-commerce company with roughly NT$8M in monthly revenue. In November 2025, marketing lead Ivy came to ask:

> "We ran a 'storewide 20% off' campaign for Double 11 (雙11), and revenue for that week shot up to NT$3.2M. But the boss is asking whether this campaign actually made or lost money. And for the year-end sale, should I switch to 'spend NT$1,000, get NT$100 off'?"

She provided the following data:
- Campaign period: 2025/11/11–11/17 (7 days)
- Campaign format: storewide 20% off
- Total revenue during the campaign: NT$3,200,000
- Ad spend over the same period: NT$180,000
- Average weekly revenue in a normal (non-peak) week: NT$1,150,000
- Same-period revenue for last year's Double 11: NT$1,350,000 (no campaign last year; this was the natural seasonal peak)
- Company average gross margin: 38%
- Revenue in the week after the campaign (11/18–11/24): NT$720,000 (a clear trough)

---

## Analysis

### Phase 1: Establish the Baseline

Last year's natural Double 11 peak was NT$1,350,000, and this year's overall GMV trend is up about 12%, so the adjusted baseline is estimated at:

```
Adjusted Baseline = NT$1,350,000 × 1.12 = NT$1,512,000
```

### Phase 2: Calculate Incremental Impact

**Incremental revenue in the promo week:**
```
Incremental Revenue (promo week) = NT$3,200,000 - NT$1,512,000 = NT$1,688,000
```

**Accounting for pull-forward (the trough in the following week):**

Actual revenue in the following week was NT$720,000, versus roughly NT$1,150,000 for a normal week:
```
Pull-Forward Amount = NT$1,150,000 - NT$720,000 = NT$430,000
```
This NT$430,000 represents customers who bought early and therefore bought less the next week. It is not true incremental revenue.

**Net incremental revenue:**
```
Net Incremental Revenue = NT$1,688,000 - NT$430,000 = NT$1,258,000
```

**Incremental gross profit (the original gross margin is 38%, but the promotion actually gives up 20%):**

Effective margin on goods sold during the promotion:
```
Effective Margin = 38% - 20% = 18%
```
(The 20% give-up directly compresses margin, assuming COGS is unchanged.)

```
Incremental Gross Profit = NT$1,258,000 × 18% = NT$226,440
```

### Phase 3: Calculate the Full Promo Cost

| Cost item | Amount |
|---------|------|
| Ad spend | NT$180,000 |
| Warehouse overtime (surge in shipments) | NT$45,000 (est.) |
| Customer service spike (more returns and exchanges) | NT$20,000 (est.) |
| **Total promo cost** | **NT$245,000** |

> Note: The discount itself is already reflected in the 18% effective margin, so it is not counted again.

### Phase 4: Calculate ROI

```
Promo ROI = (Incremental Gross Profit - Promo Cost) / Promo Cost
           = (NT$226,440 - NT$245,000) / NT$245,000
           = -NT$18,560 / NT$245,000
           = -7.6%
```

**Conclusion: this storewide 20% off campaign lost a small amount of money.**

### "Spend NT$1,000, Get NT$100 Off" ($ Off) Scenario Simulation

Suppose the campaign were changed to "spend NT$1,000, get NT$100 off" (an equivalent discount rate of about 10%, triggered only on higher-AOV orders):

Assumptions:
- Trigger rate of 65% (some orders do not reach the threshold)
- Equivalent average discount rate = 10% × 65% = 6.5%
- We still assume the same NT$1,688,000 of incremental revenue (conservative), and the same NT$430,000 of pull-forward

```
Effective Margin = 38% - 6.5% = 31.5%
Incremental Gross Profit = NT$1,258,000 × 31.5% = NT$396,270
Promo ROI = (NT$396,270 - NT$245,000) / NT$245,000 = +61.7%
```

---

## Result

```markdown
# Promo ROI Report: FreshBox Double 11 Storewide 20% Off 2025

## Promo Summary
- Type: % Discount (storewide 20% off)
- Period: 2025/11/11–11/17
- Offer: Storewide 20% off, no minimum spend

## Results
| Metric | Value |
|--------|-------|
| Total Revenue (promo period) | NT$3,200,000 |
| Baseline Revenue (estimated) | NT$1,512,000 |
| **Incremental Revenue (gross)** | **NT$1,688,000** |
| Pull-Forward (adjustment for the following week's trough) | -NT$430,000 |
| **Net Incremental Revenue** | **NT$1,258,000** |
| Incremental Gross Profit (@ 18%) | NT$226,440 |
| Promo Cost (ads + ops) | NT$245,000 |
| **Promo ROI** | **-7.6%** |

## Profitability Assessment
**A small loss.** The impressive-looking NT$3.2M headline figure hides two problems:
1. NT$1.5M of that volume would have happened anyway; the promotion only brought in NT$1.26M of true incremental revenue
2. The 20% discount compressed an already modest margin, so every extra dollar of incremental sales yields only 0.18 dollars of gross profit

## Recommendation
**Modify: do not repeat the 20% storewide discount; switch to "spend NT$1,000, get NT$100 off".**

The simulation shows that at the same campaign scale, the spend-NT$1,000-get-NT$100-off format can reach an ROI of +61.7%, because:
- The average effective discount rate drops from 20% to 6.5%
- Setting a spend threshold also lifts AOV
- It protects the brand's pricing image and avoids training customers to "wait for a sale"

**Additional observation**: Track the share of new customers acquired by this campaign. If new customers account for more than 30% and their repeat-purchase rate is normal,
the -7.6% ROI could turn positive once LTV is factored in. We recommend re-running the calculation on new-customer contribution after 60 days.
```
