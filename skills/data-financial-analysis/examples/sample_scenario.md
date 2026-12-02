# Example: Financial Health Diagnosis of Taiwanese SaaS Startup CloudMesh Inc., FY2024

## Scenario

CloudMesh Inc. is a Taiwan-listed B2B SaaS company (mainly providing a supply chain collaboration platform). Its CFO is preparing the board report for next week. She hands the FY2024 annual report to Claude and asks: "Our revenue looks like it grew fast this year, but we're always short of cash. The board is sure to ask about this. Help me explain what this financial report is really telling us."

Financial figures (TIFRS, in millions of TWD):

**Income Statement (FY2024 vs FY2023)**
- Operating revenue: 480 vs 320 (+50%)
- Gross profit: 312 vs 208 (gross margin 65% vs 65%)
- Operating expenses: 290 vs 195
- Operating income: 22 vs 13 (+69%)
- Net income: 18 vs 11

**Balance Sheet (12/31/2024 vs 12/31/2023)**
- Accounts receivable: 144 vs 64
- Inventory: 0 (pure SaaS)
- Total assets: 680 vs 420
- Short-term borrowings: 80 vs 20
- Long-term debt: 120 vs 60
- Shareholders' equity: 310 vs 260

**Cash Flow Statement (FY2024)**
- Operating cash flow: -28
- Investing cash flow: -95 (capital expenditures -40, capitalized development costs -55)
- Financing cash flow: +110 (new borrowings +120, dividends -10)
- Ending cash: 42 (beginning cash 55)

---

## Analysis

### Step 1: Income Statement — Looks Impressive on the Surface

- Revenue +50%, gross margin held at 65% (solid pricing power, SaaS COGS well controlled)
- But the expense ratio: FY2024 expenses/revenue = 290/480 = **60%**, FY2023 = 195/320 = **61%** → the economies-of-scale effect on expenses is very weak
- Operating margin: 22/480 = **4.6%** (4.1% last year) → an improvement, but at this stage a SaaS company would normally be expected to show faster operating leverage
- **Preliminary conclusion**: The company is profitable, but profit growth lags revenue growth

### Step 2: Balance Sheet — Leverage Is Climbing Fast

| Metric | FY2024 | FY2023 |
|------|--------|--------|
| D/E ratio (total liabilities / shareholders' equity) | 1.19 | 0.62 |
| Current ratio (estimated) | about 1.2 | about 1.8 |
| Days sales outstanding | 144/480×365 = **109 days** | 64/320×365 = **73 days** |

- Accounts receivable jumped from 64M to 144M, an increase of **125%**, far outpacing the 50% revenue growth
- **Days sales outstanding worsened from 73 to 109 days** → customers are paying more slowly, or the sales team is rushing contracts at quarter-end
- Debt structure: short-term borrowings rose from 20M → 80M and long-term debt from 60M → 120M, so total borrowings are **200M** (80M last year)

### Step 3: Cash Flow Statement — This Is the Core of the Problem

| Item | FY2024 |
|------|--------|
| Operating cash flow | **-28M** (negative) |
| Capital expenditures (hardware, data center) | -40M |
| Capitalized development costs | -55M |
| Free cash flow | **-68M** |
| Plugged with borrowings | +120M |

- Net income is +18M, but operating cash flow is **-28M**: a 46M gap between the two
- Explanation of the gap: the 80M increase in accounts receivable (cash not yet collected) is the main culprit
- Capitalized development costs of 55M: need to confirm they meet the TIFRS IAS 38 capitalization criteria, otherwise there is a suspicion of flattering profits
- **Core issue: CloudMesh's growth is funded by debt, not by cash it has earned itself**

### Step 4: Cross-Statement Verification

| Signal | Data | Warning |
|------|------|------|
| Revenue +50%, operating CF turned from positive to negative | Revenue recognized but cash not collected | 🔴 Receivables quality needs confirmation |
| Net income +18M vs operating CF -28M | 46M gap | 🔴 Accruals driving profit |
| Development costs of 55M fully capitalized | If expensed, net income would be about -37M | 🟡 Large accounting policy impact |
| Borrowings +120M propping up cash | Liquidity risk if credit tightens | 🔴 Reduced financial flexibility |

---

## Result

```markdown
# Financial Statement Analysis: CloudMesh Inc. — FY2024

## Income Statement Highlights
| Metric | FY2024 | FY2023 | Change |
|--------|--------|--------|--------|
| Revenue | $480M | $320M | +50% |
| Gross Margin | 65% | 65% | 0 pp |
| Operating Margin | 4.6% | 4.1% | +0.5 pp |
| Net Income | $18M | $11M | +64% |

## Balance Sheet Highlights
| Metric | FY2024 | FY2023 |
|--------|--------|--------|
| Total Assets | $680M | $420M |
| Total Debt | $200M | $80M |
| D/E Ratio | 1.19x | 0.62x |
| AR Days Outstanding | 109 days | 73 days |

## Cash Flow Highlights
| Category | Amount |
|----------|--------|
| Operating CF | -$28M |
| Investing CF | -$95M |
| Financing CF | +$110M |
| Free Cash Flow | -$68M |

## Red Flags
- Days sales outstanding worsened by 36 days (+49%), growing far faster than revenue, so cash collection ability is declining
- Net income +18M vs operating cash flow -28M: the 46M gap comes almost entirely from uncollected accounts receivable
- Capitalized development costs of 55M need an IAS 38 compliance check; if they should be expensed, FY2024 would actually show a loss
- Total borrowings rose 2.5x within a year (80M → 200M), and D/E climbed from 0.62 to 1.19, raising financial leverage risk
- The company's cash is supported by financing rather than operations; if market credit conditions tighten, liquidity will come under pressure

## Overall Assessment
**Financial health: Yellow warning (receivables and capitalization policy need immediate follow-up)**

CloudMesh's 50% revenue growth is real, and the stable gross margin shows healthy SaaS pricing power.
But the "profit without cash" structure needs to be confronted: the core issue is deteriorating receivables (customer payment cycles are lengthening),
which prevents book profit from converting into cash. The company is currently filling the cash gap with borrowings, and this path is not sustainable.

**Three questions the board should ask:**
1. How much of the receivables is more than 90 days overdue? Has the payment behavior of key customers changed?
2. Which specific items were capitalized as development costs? Did they pass the IAS 38 technical feasibility test?
3. Is there a clear path for operating cash flow to turn positive in FY2025, or a backup credit facility to cover liquidity needs?
```
