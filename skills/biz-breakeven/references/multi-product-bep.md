# Multi-Product Break-Even Analysis

Multi-product break-even is more complex than the single-product case, because each product has a different selling price, variable cost and sales share. The core question is: **whose Contribution Margin should be used to divide the fixed costs?**

The answer is the weighted-average CM (Weighted-Average Contribution Margin).

---

## Two Calculation Paths

### Path 1: Weighted-Average CM per Unit (sales mix known)

Suited to products that can be counted in "units" (cups, pieces, items) and whose sales mix is stable.

**Formula:**

```
Weighted CM per Unit = Σ (CM_i × Sales Mix %_i)
BEP Total Units = Fixed Costs / Weighted CM per Unit
BEP Units for Product i = BEP Total Units × Sales Mix %_i
```

### Path 2: Weighted-Average CM Ratio (multiple products, units not comparable)

Suited to products that cannot be measured in a common unit (for example, selling a monthly subscription and a one-off service together), using "revenue" as the common base.

**Formula:**

```
Weighted CM Ratio = Σ (CM Ratio_i × Revenue Mix %_i)
BEP Revenue = Fixed Costs / Weighted CM Ratio
BEP Revenue for Product i = BEP Revenue × Revenue Mix %_i
```

---

## Full Worked Example: Bubble Tea Shop (Three Products)

**Scenario:** A drink shop sells bubble milk tea, cheese-topped grape tea (多肉葡萄) and lemonade. Monthly fixed costs are NT$210,000.

### Step 1: Lay out each product's cost structure

| Product | Price | Variable cost | CM/cup | CM Ratio |
|---------|-------|---------------|--------|----------|
| Bubble milk tea | NT$65 | NT$28 | NT$37 | 56.9% |
| Cheese-topped grape tea | NT$75 | NT$35 | NT$40 | 53.3% |
| Lemonade | NT$45 | NT$15 | NT$30 | 66.7% |

### Step 2: Confirm the sales mix (Sales Mix)

Based on historical POS data, the volume shares of the three products are:

| Product | Volume share (Unit Mix) | Revenue share (Revenue Mix) |
|---------|------------------------|-----------------------------|
| Bubble milk tea | 50% | 47.5% |
| Cheese-topped grape tea | 30% | 32.8% |
| Lemonade | 20% | 13.1% |

> **Note**: Unit Mix ≠ Revenue Mix, because the products have different prices. If you use Path 2, you must use Revenue Mix; do not use Unit Mix by mistake.

### Step 3a: Path 1 calculation (unit-based)

```
Weighted CM per Unit
= (37 × 50%) + (40 × 30%) + (30 × 20%)
= 18.5 + 12.0 + 6.0
= NT$36.5 / cup

BEP Total Units = 210,000 / 36.5 = 5,753 cups/month

BEP by Product:
- Bubble milk tea: 5,753 × 50% = 2,877 cups
- Cheese-topped grape tea: 5,753 × 30% = 1,726 cups
- Lemonade:  5,753 × 20% = 1,151 cups
```

### Step 3b: Cross-check that revenue is consistent

```
BEP Revenue
= (2,877 × 65) + (1,726 × 75) + (1,151 × 45)
= 186,990 + 129,450 + 51,795
= NT$368,235 / month
```

### Step 4: Margin of Safety

If actual sales in a given month are 7,000 cups (assuming the same mix):

```
Actual Revenue = (3,500 × 65) + (2,100 × 75) + (1,400 × 45)
              = 227,500 + 157,500 + 63,000
              = NT$448,000

BEP Revenue = NT$368,235

Margin of Safety = (448,000 - 368,235) / 448,000 = 17.8%
```

---

## Sales Mix Shift Analysis

A change in sales mix is the most easily overlooked source of risk in multi-product break-even. If the actual mix drifts from the assumed one, the BEP moves with it.

### Scenario comparison: mix tilts toward a low-CM product

Suppose the shop runs a lemonade promotion one month and the Unit Mix becomes: bubble milk tea 30%, cheese-topped grape tea 20%, lemonade 50%:

```
New Weighted CM = (37 × 30%) + (40 × 20%) + (30 × 50%)
               = 11.1 + 8.0 + 15.0
               = NT$34.1 / cup

New BEP = 210,000 / 34.1 = 6,158 cups/month (↑ 405 cups)
```

Even with total volume unchanged, because the mix has moved toward the low-CM product, the break-even point rises by 7%.

### Decision table: effect of a mix shift

| Mix moves toward | Weighted CM | BEP Units | Profit impact |
|------------------|-------------|-----------|---------------|
| High-CM products | ↑ | ↓ | Positive |
| Low-CM products | ↓ | ↑ | Negative |
| Products with similar CM | Flat | Flat | Neutral |

---

## Three or More Products: Expand in a Table

With more than three products, hand calculation is error-prone. We recommend the column-expansion method:

```
Product  | Price | VarCost | CM   | UnitMix | Weighted CM
---------|-------|---------|------|---------|------------
A        | 65    | 28      | 37   | 0.50    | 18.50
B        | 75    | 35      | 40   | 0.30    | 12.00
C        | 45    | 15      | 30   | 0.20    |  6.00
---------|-------|---------|------|---------|------------
TOTAL    |       |         |      | 1.00    | 36.50  ← BEP divisor

BEP = Fixed Costs / 36.50
```

---

## Do Not Compute Each Product's BEP Separately and Add Them Up

This is the most common mistake.

### Why is it wrong?

If you calculate a BEP for each product separately and then sum the results:

```
BEP_A = 210,000 / 37 = 5,676 cups  ← assumes all fixed costs are covered by A alone
BEP_B = 210,000 / 40 = 5,250 cups  ← same, but fixed costs are double-counted
BEP_C = 210,000 / 30 = 7,000 cups
Total = 17,926 cups  ← badly overstated, because fixed costs were counted three times
```

**There is only one pool of fixed costs, and all products must cover it together.** The correct approach is to compute the total BEP with the weighted CM, then split it by mix ratio.

---

## When Fixed Costs Are Attributable: Direct Product-Line P&L

If some fixed costs can be attributed directly to a specific product line (for example, depreciation on equipment dedicated to one line), you can go a step further and compute **break-even for each product line**:

```
Product-Line BEP Units_i = Direct Fixed Costs_i / CM_i
```

Shared fixed costs (rent, management salaries) still need to be allocated on a weighted basis, or handled at the overall level.

**Warning**: This kind of split requires reliable cost attribution. If the attribution is arbitrary, it ends up less accurate than the weighted method. Unless you have full Activity-Based Costing behind it, do not force a split of shared costs.

---

## Python Calculation Snippet

The following snippet can be used to extend `compute()` in `scripts/breakeven.py` directly, or run standalone:

```python
def multi_product_bep(fixed_costs: float, products: list[dict]) -> dict:
    """
    products: list of {name, price, variable_cost, unit_mix}
    unit_mix values must sum to 1.0
    """
    assert abs(sum(p["unit_mix"] for p in products) - 1.0) < 1e-9, \
        "unit_mix must sum to 1.0"

    for p in products:
        p["cm"] = p["price"] - p["variable_cost"]
        p["cm_ratio"] = p["cm"] / p["price"]
        p["weighted_cm"] = p["cm"] * p["unit_mix"]

    weighted_cm = sum(p["weighted_cm"] for p in products)
    bep_units = fixed_costs / weighted_cm

    results = []
    for p in products:
        results.append({
            "name": p["name"],
            "bep_units": bep_units * p["unit_mix"],
            "bep_revenue": bep_units * p["unit_mix"] * p["price"],
            "cm": p["cm"],
            "cm_ratio": p["cm_ratio"],
        })

    return {
        "weighted_cm_per_unit": weighted_cm,
        "bep_total_units": bep_units,
        "bep_total_revenue": sum(r["bep_revenue"] for r in results),
        "products": results,
    }


# 使用範例
if __name__ == "__main__":
    result = multi_product_bep(
        fixed_costs=210_000,
        products=[
            {"name": "珍珠奶茶", "price": 65, "variable_cost": 28, "unit_mix": 0.50},
            {"name": "多肉葡萄", "price": 75, "variable_cost": 35, "unit_mix": 0.30},
            {"name": "檸檬水",   "price": 45, "variable_cost": 15, "unit_mix": 0.20},
        ]
    )
    import json
    print(json.dumps(result, ensure_ascii=False, indent=2))
```

**Expected output (excerpt):**

```json
{
  "weighted_cm_per_unit": 36.5,
  "bep_total_units": 5753.42,
  "bep_total_revenue": 368219.18,
  "products": [
    {"name": "珍珠奶茶", "bep_units": 2876.71, "bep_revenue": 186986.30, ...},
    {"name": "多肉葡萄", "bep_units": 1726.03, "bep_revenue": 129452.05, ...},
    {"name": "檸檬水",   "bep_units":  1150.68, "bep_revenue":  51780.82, ...}
  ]
}
```

---

## Common Pitfalls

**Pitfall 1: Applying the historical average mix to a promotion period**
Promotions usually change the Sales Mix. Before a promotion, estimate the new mix and recompute the BEP rather than reusing the usual figures.

**Pitfall 2: Mixing up Revenue Mix and Unit Mix**
Path 1 (weighted CM/Unit) requires Unit Mix; Path 2 (weighted CM Ratio) requires Revenue Mix. Mixing them produces a wrong weighted value.

**Pitfall 3: Mix not yet stable when a new product launches**
A new product's sales share swings widely early on. In that case, run a sensitivity analysis on the BEP (upper and lower bounds as the mix varies within a reasonable range) rather than relying on a single mix assumption.

**Pitfall 4: Treating seasonal swings as a mix change**
Sometimes the mix has not changed; instead one product's absolute demand is seasonal. First establish whether it is a structural mix change or seasonal fluctuation, then decide whether to adjust your fixed-cost assumptions.
