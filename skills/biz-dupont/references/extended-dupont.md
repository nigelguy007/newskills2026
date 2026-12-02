# Extended DuPont Analysis (5-Factor Decomposition)

The 5-factor DuPont breaks Net Profit Margin from the 3-factor model into three sub-factors. This lets the analyst see how much tax burden, interest burden, and operating profitability each contribute to ROE.

---

## Formula Structure

### 3-Factor (Basic)

```
ROE = Net Profit Margin × Asset Turnover × Equity Multiplier
    = (Net Income / Revenue) × (Revenue / Total Assets) × (Total Assets / Equity)
```

### 5-Factor (Extended)

```
ROE = Tax Burden × Interest Burden × Operating Margin × Asset Turnover × Equity Multiplier

    = (Net Income / EBT)
    × (EBT / EBIT)
    × (EBIT / Revenue)
    × (Revenue / Total Assets)
    × (Total Assets / Equity)
```

Where:
- **EBT** = Earnings Before Tax
- **EBIT** = Earnings Before Interest and Tax

### Factor Definitions Quick Reference

| Factor | Formula | Range | Intuition |
|------|------|------|----------|
| Tax Burden | Net Income / EBT | 0–1 | How much of each $1 of pre-tax earnings is kept; the higher the tax rate, the lower the value |
| Interest Burden | EBT / EBIT | Usually < 1 | How much of each $1 of EBIT remains after interest; the heavier the debt, the lower the value |
| Operating Margin | EBIT / Revenue | Can be negative | Profitability of the core business itself, unaffected by taxes and capital structure |
| Asset Turnover | Revenue / Total Assets | — | Same as 3-factor, unchanged |
| Equity Multiplier | Total Assets / Equity | ≥ 1 | Same as 3-factor, unchanged |

> **Note**: The intuition behind Tax Burden and Interest Burden is the share that is "kept," not the share that is "deducted." A Tax Burden of 0.75 means 75% is retained after tax, for an effective tax rate of about 25%.

---

## When to Use 5-Factor Instead of 3-Factor

| Situation | Recommendation |
|------|------|
| Comparing multinational companies (different tax rates) | **Use 5-factor** to isolate differences in Tax Burden |
| Comparing peers with very different levels of interest-bearing debt | **Use 5-factor** to isolate Interest Burden |
| Quick diagnosis, trend for a single company | 3-factor is sufficient |
| Company has very little debt and a stable tax rate | 5-factor adds complexity with limited benefit |
| Negative shareholders' equity | Both fail; use ROIC or ROCE instead |

---

## Step-by-Step Calculation Procedure

### Step 1: Pull Values from the Income Statement

```
Revenue        = Net operating revenue
EBIT           = Operating income
                 If not shown in the statements, restore it as EBT + Interest Expense
EBT            = Pre-tax income
Net Income     = Net income for the period
```

### Step 2: Pull Values from the Balance Sheet

```
Total Assets   = Total assets (average of beginning and end of period recommended)
Equity         = Total shareholders' equity (average recommended here as well)
```

### Step 3: Calculate the Five Factors

```python
tax_burden       = net_income / ebt           # special handling needed if ebt < 0
interest_burden  = ebt / ebit                 # flag if ebit < 0
operating_margin = ebit / revenue
asset_turnover   = revenue / total_assets
equity_multiplier = total_assets / equity

roe_check = (tax_burden * interest_burden * operating_margin
             * asset_turnover * equity_multiplier)
# roe_check should equal net_income / equity (allowing for floating-point error)
```

### Step 4: Verify the Product

The numerators and denominators of the intermediate terms cancel:

```
(Net Income/EBT) × (EBT/EBIT) × (EBIT/Revenue) × (Revenue/Assets) × (Assets/Equity)
= Net Income / Equity
= ROE  ✓
```

If the result differs from the directly calculated ROE by more than 0.1%, first check whether balance sheet figures from different points in time have been mixed.

---

## Full Worked Example

### Scenario: Two Taiwanese manufacturers, A and B

| Income Statement / Balance Sheet Item | Company A | Company B |
|------------------|--------|--------|
| Revenue | 10,000 | 10,000 |
| EBIT | 1,200 | 1,200 |
| Interest Expense | 100 | 600 |
| EBT | 1,100 | 600 |
| Tax (25%) | 275 | 150 |
| Net Income | 825 | 450 |
| Total Assets | 8,000 | 8,000 |
| Equity | 5,000 | 2,000 |

### Calculating the 5 Factors

| Factor | Company A | Company B |
|------|--------|--------|
| Tax Burden | 825/1,100 = **0.750** | 450/600 = **0.750** |
| Interest Burden | 1,100/1,200 = **0.917** | 600/1,200 = **0.500** |
| Operating Margin | 1,200/10,000 = **12.0%** | 1,200/10,000 = **12.0%** |
| Asset Turnover | 10,000/8,000 = **1.25×** | 10,000/8,000 = **1.25×** |
| Equity Multiplier | 8,000/5,000 = **1.60×** | 8,000/2,000 = **4.00×** |
| **ROE** | 0.750×0.917×0.12×1.25×1.60 = **16.5%** | 0.750×0.500×0.12×1.25×4.00 = **22.5%** |

### Diagnosis

- The two companies have **identical Operating Margin, Asset Turnover, and Tax Burden**, so their core-business profitability is the same.
- The entire ROE gap comes from **Interest Burden (0.917 vs 0.500)** and **Equity Multiplier (1.60× vs 4.00×)**: Company B borrows heavily, and interest consumes half of its EBIT, but the leverage pushes ROE up.
- A 3-factor analysis would show Net Profit Margin (A: 8.25% vs B: 4.50%) and suggest A is more profitable, which hides the fact that B's ROE comes purely from financial leverage.

> **Iron Law reinforcement**: Company B has an Equity Multiplier of 4.0× and an Interest Burden of 0.50, which meets the red-flag condition of "leverage as the primary ROE driver." The report must state the leverage risk explicitly and must not characterize the 22.5% ROE alone as strong performance.

---

## Techniques for Isolating Cross-Tax-Rate Comparisons

When comparing companies in countries with different tax rates (for example Taiwan vs Singapore vs the US):

### Approach: Fix the Tax Rate Before Comparing

1. Determine a **standardized tax rate** for each company (an industry average such as 20% can be used)
2. Calculate **standardized Net Income** = EBT × (1 − standardized tax rate)
3. Calculate the 3-factor ROE using the standardized figures
4. The remaining difference is the operating/leverage gap after removing the tax-rate effect

### Alternatively: Compare the 5-Factor Sub-Factors Directly

| Company | Tax Burden | Interest Burden | Op. Margin | Turnover | Multiplier | ROE |
|------|-----------|----------------|-----------|---------|------------|-----|
| Taiwan company (20% tax rate) | 0.80 | 0.92 | 10% | 1.5× | 2.0× | 22.1% |
| Singapore peer (17% tax rate) | 0.83 | 0.95 | 10% | 1.5× | 2.0× | 23.5% |
| US company (21% tax rate) | 0.79 | 0.88 | 10% | 1.5× | 2.0× | 20.9% |

Conclusion: Operating Margin, Turnover, and Multiplier are identical across the three, so the ROE gap is purely a difference in tax rates and interest-rate environment, not a gap in core competitiveness.

---

## Handling Special Cases

### Case 1: Negative EBIT

Interest Burden = EBT / EBIT can still be computed mathematically when EBIT < 0, but its direction reverses (for example, EBT = -80 and EBIT = -100 give an Interest Burden of 0.80, which seems to say the "interest burden is light" when in fact the company is making a loss).

**How to handle it**:

- Flag it as "loss year; direction of the 5-factor decomposition is distorted"
- Report in absolute terms instead: EBIT loss = X, Interest Expense = Y, EBT loss = X+Y
- Do not draw a factor trend chart; use a waterfall chart to show the profit/loss gap

### Case 2: Negative EBT with Positive Net Income

This happens when the tax benefit (recognition of a deferred tax asset) exceeds the EBT loss. Tax Burden is then > 1.

**How to handle it**: Flag it as a "tax benefit year" and add an explanation of the one-time tax item. The 5-factor identity still holds mathematically, but the interpretation needs special explanation.

### Case 3: Negative Shareholders' Equity

Equity Multiplier is meaningless (it may be negative or extremely large).

**Alternative approaches**:

| Alternative Metric | Formula | Why It Applies |
|---------|------|---------|
| ROIC | NOPAT / Invested Capital | Removes the effect of capital structure |
| ROCE | EBIT / Capital Employed | Capital Employed = Assets − Current Liabilities |
| ROA | Net Income / Total Assets | Avoids the Equity problem entirely |

---

## Relationship to the 3-Factor Model

The product of the first three terms of the 5-factor model equals the Net Profit Margin of the 3-factor model:

```
Net Profit Margin (3-factor)
= Tax Burden × Interest Burden × Operating Margin (5-factor)
= (Net Income/EBT) × (EBT/EBIT) × (EBIT/Revenue)
= Net Income / Revenue  ✓
```

The **5-factor model is therefore a strict superset of the 3-factor model**; any 3-factor analysis can be "upgraded" to 5-factor simply by obtaining the additional EBIT and EBT figures.

---

## Quick Decision Tree: Which Factor Needs a Deeper Look?

```
ROE declining
│
├─ Operating Margin declining?
│   ├─ Yes → Core business problem: pricing power, cost control, product mix
│   └─ No ↓
│
├─ Asset Turnover declining?
│   ├─ Yes → Efficiency problem: days sales outstanding, inventory turnover, idle capacity
│   └─ No ↓
│
├─ Interest Burden declining?
│   ├─ Yes → Heavier interest burden: new borrowing? rising interest rates?
│   └─ No ↓
│
├─ Tax Burden declining?
│   ├─ Yes → Higher tax rate or expired incentives: confirm tax changes
│   └─ No ↓
│
└─ Equity Multiplier declining?
    └─ Yes → Deleveraging: debt repayment, dilution from capital raise; ROE falls but finances are healthier
               (a falling ROE in this case is not necessarily bad)
```
