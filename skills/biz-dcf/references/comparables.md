# Comparable Company Multiples (Market Comparables Method, 市場比較法)

A DCF intrinsic-value estimate needs to be cross-checked against the market comparables method (Comparables). When the DCF gives you a valuation, you should ask: "Do the trading multiples of similar companies in the market support this number?" If the two differ by more than 30%, you must explain why.

---

## Core Logic

The market comparables method assumes that "similar companies should have similar valuation multiples." You find a group of comparable companies (Peer Group), calculate their valuation multiples, and then apply them to the target company's financial metrics.

```
Valuation multiple = Enterprise Value (EV) or equity market cap / some financial metric
Target company valuation = target company financial metric × comparable company multiple (median)
```

---

## Common Multiples

### EV-based Multiples (suitable for comparison across capital structures)

| Multiple | Formula | Best-suited industries |
|------|------|-----------|
| EV/EBITDA | EV ÷ EBITDA | Manufacturing, telecom, traditional retail |
| EV/EBIT | EV ÷ EBIT | Asset-light service businesses |
| EV/Revenue | EV ÷ Revenue | High-growth SaaS, loss-making companies |
| EV/FCF | EV ÷ Free Cash Flow | Mature cash-cow businesses |

### Equity-based Multiples (give equity value directly)

| Multiple | Formula | Notes |
|------|------|---------|
| P/E | Share price ÷ EPS | Requires positive earnings; affected by capital structure |
| P/S | Market cap ÷ Revenue | Commonly used for early-stage SaaS |
| P/B | Share price ÷ Book value per share | Financial stocks, asset-heavy companies |

### SaaS / Subscription-specific

| Multiple | Formula | Description |
|------|------|------|
| EV/ARR | EV ÷ Annual Recurring Revenue | The most common SaaS valuation basis |
| EV/NRR | EV ÷ Net Revenue Retention | Reflects expansion capability |

**IRON LAW link**: EV/EBITDA is a direct input to the DCF exit multiple method (Exit Multiple). If you use EV/EBITDA = 12x as the DCF Terminal Value, but comparable companies in the market trade at only 8x, your Terminal Value is overstated by 50%.

---

## Steps: Building a Comparable Company Multiples Analysis

### Step 1: Screen Comparable Companies

Comparable companies must be close to the target company on the following dimensions:

1. **Industry**: The same business model (not just the same SIC code)
2. **Size**: Revenue between 0.3x and 3x of the target company's
3. **Growth**: Similar revenue growth rate (±10 percentage points)
4. **Geographic market**: If the target is a Taiwanese company, look for Taiwan/Asia-Pacific comparables first, then global ones
5. **Profitability**: EBITDA margin in a similar range

Keep **5–10 companies** in the end. Fewer than 5 gives insufficient statistical significance; more than 10 may include companies that are not similar enough.

### Step 2: Collect Financial Data

```
EV = Market cap + Net debt
Net debt = Total debt - Cash and cash equivalents
```

Data source priority: Bloomberg / FactSet → S&P Capital IQ → public financial statements + manual calculation

**Note**: Whether you use **LTM (Last Twelve Months)** or **NTM (Next Twelve Months)** must be consistent. Growth stocks usually use NTM, to avoid inflated multiples for high-growth companies caused by low historical figures.

### Step 3: Calculate the Multiple Distribution

After calculating each comparable company's multiple, look at the distribution:

| Statistic | Purpose |
|--------|------|
| **Median** | Primary valuation anchor (more robust to outliers than the mean) |
| 25th percentile | Conservative valuation floor |
| 75th percentile | Optimistic valuation ceiling |
| Mean | For reference only; easily skewed by one or two outliers |

### Step 4: Apply the Multiples

```
Target company EV (median) = Target company EBITDA × Peer Group EV/EBITDA median
Target company Equity Value = EV - Target company net debt
Value per share = Equity Value ÷ Shares outstanding
```

---

## Worked Example: Valuing a Taiwanese SaaS Company

**Target company:** TaiwanSaaS Co.
- ARR: NT$500M, YoY growth 25%
- EBITDA: NT$75M (margin 15%)
- Net debt: NT$-80M (net cash)
- Shares outstanding: 50M shares

### Comparable Company Multiples Table

| Company | EV (NTM) | ARR | EV/ARR | EBITDA | EV/EBITDA | ARR YoY |
|------|---------|-----|--------|--------|-----------|---------|
| PeerA | $2,400M | $200M | 12.0x | $30M | 80.0x | 30% |
| PeerB | $1,800M | $180M | 10.0x | $18M | 100.0x | 22% |
| PeerC | $900M | $120M | 7.5x | $24M | 37.5x | 18% |
| PeerD | $3,500M | $350M | 10.0x | $70M | 50.0x | 28% |
| PeerE | $600M | $80M | 7.5x | $8M | 75.0x | 15% |
| **Median** | | | **10.0x** | | **75.0x** | |
| **25th pct** | | | **7.5x** | | **50.0x** | |
| **75th pct** | | | **10.0x** | | **80.0x** | |

> EV/EBITDA multiples are extremely high (37.5x–100x) because these companies are still in a heavy-investment phase. For high-growth SaaS, **EV/ARR** should be the primary anchor.

### Valuation Calculation

**Using EV/ARR (primary method):**

```
EV (median) = NT$500M × 10.0x = NT$5,000M
EV (25th)   = NT$500M × 7.5x  = NT$3,750M
EV (75th)   = NT$500M × 10.0x = NT$5,000M

Equity Value (median) = NT$5,000M - (-NT$80M) = NT$5,080M
Value per share (median) = NT$5,080M ÷ 50M = NT$101.6
```

**Valuation range: NT$75–NT$102 (per share)**

### Cross-Check Against DCF

Suppose the DCF yields NT$110 per share:
- Gap ≈ 8%, within a reasonable range (<15%) ✓
- If the DCF yields NT$180, the gap is 63%: the DCF's Terminal Value assumptions need to be re-examined

---

## Multiple Selection Decision Tree

```
Does the company have positive EBITDA?
├── Yes → Prefer EV/EBITDA, supplemented by EV/Revenue
│         Growth rate > 20%?
│         ├── Yes → Pair with EV/ARR or EV/Revenue
│         └── No → EV/EBITDA is sufficient
└── No → Does the company have stable revenue?
          ├── Yes → EV/Revenue (use EV/ARR for SaaS)
          └── No → Use multiples with caution; switch to DCF or the Venture Method
```

---

## Common Pitfalls

### 1. Mixing Different Time Bases
If PeerA uses LTM and PeerB uses NTM, the resulting multiples are not comparable. **The whole group must use a consistent time basis.**

### 2. Not Adjusting for Non-Recurring Items
EBITDA that includes one-time restructuring costs, litigation settlements, and the like will distort the multiple. Use **Adjusted EBITDA**, but state the adjustment items in the report.

### 3. Directly Applying US SaaS Multiples to Taiwan/Asia-Pacific Companies
US SaaS multiples reached 30–40x ARR at the 2021 peak and fell back to 5–10x in 2023. Market liquidity and investor preferences differ significantly by geography. If you cannot find enough Taiwanese comparables, you may use global companies but apply a **10–25% discount** (reflecting differences in market liquidity).

### 4. Treating the Median as a Point Estimate
Comparable company analysis gives a **range**, not an exact answer. Always present the 25th–75th percentile range rather than reporting only the median.

### 5. Ignoring Quality Gaps Between the Target and Its Peers
The target company's NRR is 120%, but the Peer Group averages only 95% NRR? The target deserves a **premium**; apply the upper end of the multiple range or explain the basis for the premium. The reverse also holds.

### 6. Using EV/EBITDA on Highly Leveraged Companies Without Flagging It
For highly leveraged companies, the EBITDA multiple can look low (because high leverage depresses the equity portion of EV), creating the illusion of being "cheap." Also present P/E or EV/FCF as a confirmation.

---

## How to Integrate with the DCF

| Scenario | Recommended approach |
|------|---------|
| DCF and Comparables differ by < 15% | Use the DCF as the primary basis, with Comparables as corroboration |
| Gap of 15–30% | Re-examine the assumptions of both; you may need to add Premiums/Discounts |
| Gap > 30% | You must explain the source of the gap (growth assumptions? market sentiment?); if it cannot be explained, the report should present both ranges |

**DCF Exit Multiple consistency check:**
If your DCF Terminal Value uses EV/EBITDA = 12x, but Comparables show a market multiple of 8x, you need to:
1. Lower the DCF's exit multiple, or
2. Explain why the target company should command a premium 5–10 years from now

---

## Quick Reference: Typical Multiple Ranges by Industry

> The following are **2023–2024 reference ranges**; recalibrate when market conditions differ.

| Industry | Primary multiple | Normal range | Notes |
|------|---------|---------|------|
| SaaS (growth stage) | EV/ARR | 5–15x | Varies with growth rate and NRR |
| SaaS (mature stage) | EV/EBITDA | 20–40x | |
| Taiwan electronics manufacturing | EV/EBITDA | 6–12x | |
| Taiwan semiconductors | P/E | 15–30x | |
| E-commerce platforms | EV/Revenue | 1–4x | |
| Traditional retail | EV/EBITDA | 5–10x | |
| Financials (banks) | P/B | 0.8–1.5x | |

**Important**: These ranges are a starting point, not the answer. Actual analysis must be based on the actual multiples of comparable companies in the current market.
