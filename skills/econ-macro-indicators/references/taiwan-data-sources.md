# Taiwan Economic Data Sources

Taiwan's statistical infrastructure is fragmented across five agencies and several private providers. This document maps each indicator to its authoritative source, release schedule, and direct access path.

---

## Primary Government Sources

### 主計總處 DGBAS (Directorate-General of Budget, Accounting and Statistics)

URL: https://www.stat.gov.tw

**Indicators covered:**
- GDP (quarterly, released about 6 weeks after quarter-end)
- CPI / PPI (monthly, on the 6th-7th working day of the following month)
- Employment and unemployment rate (monthly)
- Wage statistics

**GDP release schedule:**
| Version | Release timing | Notes |
|------|----------|------|
| Flash (概估) | About 30 days after quarter-end | Initial estimate, often revised substantially |
| Preliminary (初估) | About 60 days after quarter-end | More stable |
| Revised (修正) | About 6 months after quarter-end | Close to the final figure |

**Iron Law reinforcement:** By the time the preliminary GDP estimate is published, 30-60 days have already passed since the quarter ended. The actual economic direction may already have turned. Do not make decisions based on single-quarter GDP from the Flash version.

**CPI data download path:**
```
stat.gov.tw → 統計查詢 → 物價 → 消費者物價指數 → 歷年資料 (Excel)
```

Direct download link format (updated monthly):
```
https://www.stat.gov.tw/public/data/dgbas03/bs3/price/cpipx.xls
```

---

### 中央銀行 CBC (Central Bank of the Republic of China)

URL: https://www.cbc.gov.tw

**Indicators covered:**
- Discount rate (重貼現率) — announced after each quarterly board meeting
- M1b / M2 money supply (monthly)
- Foreign exchange reserves (monthly, on the 5th of the following month)
- Official TWD exchange rate data

**Board meeting schedule:** The third Thursday of March, June, September and December each year.
The policy rate decision is announced at 15:30 on the day of the meeting, with a press release explaining the stance.

**Exchange rate data:**
CBC provides a historical series of TWD/USD interbank closing rates:
```
cbc.gov.tw → 統計 → 金融統計 → 匯率 → 日資料
```

**Note:** CBC publishes the "closing rate," not real-time quotes. For real-time rates, use Bloomberg or Reuters.

---

### 財政部 MOF (Ministry of Finance)

URL: https://www.mof.gov.tw

**Indicators covered:**
- Import and export trade statistics (monthly) — **an important leading indicator for Taiwan**
- Export orders (monthly; published by the MOEA Department of Statistics, but compiled by MOF)
- Tax revenue statistics

**Relationship between export orders and actual exports:**
```
Export orders (Leading) → Actual exports (Coincident, lagging by about 1-2 months)
```

When export orders fall more than 10% year over year for 3 consecutive months, this almost inevitably shows up in the export figures 2 months later.
Exports account for roughly 65-70% of Taiwan's GDP, so this transmission chain is one of Taiwan's most important early-warning systems.

---

### 經濟部統計處 MOEA Statistics

URL: https://www.moea.gov.tw → 統計資訊

**Indicators covered:**
- Export orders (monthly, around the 20th of the following month)
- Industrial production index (monthly)
- Manufacturing capacity utilization

**Export order categories (by product):**
| Product category | What it signals for Taiwan's economy |
|----------|-----------------|
| Information and communications products | Direct signal of downstream semiconductor demand |
| Electronic products | Includes IC design and passive components |
| Optical equipment | Demand for panels and lenses |
| Base metals | Broad indicator of industrial activity |

---

### 國發會 NDRC (National Development Council)

URL: https://index.ndc.gov.tw

**Indicators covered:**
- **Business Cycle Monitoring Indicators (景氣對策信號) (Traffic Light System)** — Taiwan's official business cycle signal
- Composite leading index
- Composite coincident index

**Reading the business cycle signal:**
| Signal | Score range | Meaning |
|------|----------|------|
| Red | 38-45 | Overheated economy |
| Yellow-red | 32-37 | Economy is active |
| Green | 23-31 | Economy is stable |
| Yellow-blue | 17-22 | Economy is weak |
| Blue | 9-16 | Economy is depressed |

The signal is a composite of 9 sub-indicators, published at the end of each month. It is the fastest official summary of the business cycle available in Taiwan.

**Components of the leading index (7 items):**
1. Export orders index
2. Real M1b money supply
3. Stock price index
4. Net employee entry rate in industry and services
5. Floor area of building permits issued
6. SEMI semiconductor book-to-bill ratio
7. Manufacturing business climate survey points

---

## Semi-Official and Private Indicators

### SEMI Taiwan Semiconductor Equipment Book-to-Bill

**Source:** SEMI (Semiconductor Equipment and Materials International)
**Frequency:** Monthly
**Meaning:** Semiconductor equipment orders ÷ shipments. A value above 1 means orders exceed shipments, indicating expansion among equipment makers.

This is one of the most important leading indicators for Taiwan's tech cycle, as it directly reflects fabs' capital expenditure plans.

### TSMC Monthly Revenue

**Source:** TSMC (2330) → Investor Relations → monthly revenue announcement
**Frequency:** Prior-month revenue is published by the 10th of each month

SKILL.md states: "TSMC's revenue guidance is a better leading indicator for Taiwan than PMI." The reasons are as follows:

1. TSMC accounts for about 10-12% of Taiwan's exports (directly)
2. TSMC's customers include Apple, NVIDIA and AMD — reflecting the leading edge of global tech demand
3. The earnings call provides "current quarter guidance," one of the few concrete pieces of forward guidance among Taiwan's data

**How to use it:**
- Monthly revenue YoY growth that stays positive → strong momentum in Taiwan's tech exports
- Guidance cut at the earnings call → export figures are likely to weaken over the next 1-2 quarters
- Cross-check against the information and communications category of export orders

### Taiwan Purchasing Managers' Index (PMI)

**Source:** Chinese Taipei Purchasing & Supply Management Association (CPSM) / S&P Global
**Frequency:** First working day of each month
**Coverage:** Manufacturing PMI (primary), non-manufacturing NMI

**Sub-index structure (manufacturing PMI):**
| Sub-index | Weight | Description |
|--------|------|------|
| New orders | 30% | Forward-looking demand, the most important |
| Production | 25% | Current output |
| Employment | 20% | Labor demand |
| Supplier delivery times | 15% | Inverted scoring (slower = tighter = adds to the score) |
| Inventories | 10% | Inventory level |

**Note:** The S&P Global and CPSM versions differ slightly in methodology. Do not mix figures across months from the two versions.

---

## Data Frequency and Release Calendar

Typical release timing for monthly indicators (in a given month):

| Release timing | Indicator | Source |
|----------|------|------|
| 1st working day of the month | PMI | CPSM/S&P Global |
| 5th | Foreign exchange reserves | CBC |
| 7th-8th | TSMC monthly revenue | TSMC |
| 7th-8th | CPI/PPI | DGBAS |
| 10th | Trade statistics | Ministry of Finance |
| Around the 20th | Export orders | Ministry of Economic Affairs |
| End of month | Business cycle signal | NDRC |
| End of month | M1b/M2 | CBC |

Quarterly GDP schedule (using Q3 as an example):
- Q3 ends: September 30
- Flash estimate published: end of October
- Preliminary estimate published: end of November
- Revised version: May-June of the following year

---

## Cross-Validation Framework

A single indicator is easy to misread. Given Taiwan's heavy dependence on exports, the following triangulation is the most effective:

```
[Demand side]          [Production side]          [Financial side]
Export orders     →   Industrial production index   ←   TSMC monthly revenue
     ↓                ↓                ↓
  Actual exports       GDP (manufacturing)       Stock prices/FX
```

**Interpretation rules:**

| Scenario | Export orders | PMI | TSMC guidance | Assessment |
|------|----------|-----|------------|------|
| A | ↑ | >50 | Raised | Expansion confirmed, leading indicators agree |
| B | ↓ | <50 | Cut | Contraction confirmed, adjust exposure to export industries |
| C | ↓ | <50 | Raised | **Divergence** — TSMC's specific products are strong, but broad demand is weak |
| D | ↑ | >50 | Cut | **Divergence** — TSMC is flagging a warning, while other lagging indicators have not yet reflected it |

Divergences in scenarios C/D usually converge within 1-2 months. Avoid strong directional calls during a divergence period.

---

## Common Pitfalls

**Inconsistent seasonal adjustment**
DGBAS provides both raw and seasonally adjusted versions of its employment figures. The Lunar New Year has a very large effect on employment, retail and exports in January-February. Always use the seasonally adjusted version for MoM comparisons; for YoY comparisons the raw version works (the base already contains the same seasonal effect).

**Confusing export orders with actual exports**
Export orders are the "value of orders received" (including goods not yet shipped), while exports are the "value of goods actually leaving the country." Orders can be canceled; exports cannot. Orders lead exports by about 1-2 months, but the two are calculated on different bases, so you cannot subtract one from the other to get "backlog awaiting shipment."

**Inertia in the business cycle signal**
Readings only have diagnostic meaning when the signal holds for 3 or more consecutive months. A single month of blue light does not indicate a recession; confirm with the detailed components of the leading index.

**Scope of TSMC's earnings call guidance**
TSMC's guidance reflects global demand for advanced nodes (3nm/5nm), not Taiwan's manufacturing sector as a whole. Mature nodes (28nm and above) may be moving in the opposite direction; for these, the earnings calls of UMC and Vanguard International Semiconductor (VIS) are more accurate.
