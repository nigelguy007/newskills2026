# Taiwan Business Cycle — Historical Data & Structural Patterns

## Structural Features of Taiwan's Business Cycle

Taiwan's business cycle has three fundamental features that differ from the textbook model. You need to understand them before you can read the indicators correctly:

1. **Export-driven, domestic demand subordinate**: Taiwan's GDP export dependence is about 70%, and turning points in the cycle are almost always reflected first in external demand
2. **Semiconductor supercycle overlay**: The 3–4 year semiconductor inventory cycle overlaps with the 7–10 year macro business cycle, producing a dual-frequency oscillation
3. **Limited policy room**: The central bank (CBC) is constrained by its goal of keeping the NT dollar exchange rate stable, and the fiscal policy multiplier is low, so the cycle is harder to smooth with policy

---

## Official Business Cycle Dating Authority

The **National Development Council (國發會)** is responsible for Taiwan's official business cycle dating. It uses the **Business Monitoring Indicators (景氣對策信號)** and the **Leading Indicators Index (景氣領先指標)** as its main tools.

### Monitoring Indicator Signal Lights

| Signal light | Score | Business cycle meaning |
|--------|------|----------|
| Red | 38–45 | Overheated economy |
| Yellow-red | 32–37 | Active economy |
| Green | 23–31 | Stable economy |
| Yellow-blue | 17–22 | Weak economy |
| Blue | 9–16 | Depressed economy |

The score is the sum of 9 indicators: year-over-year growth of the M1B monetary aggregate, stock price index, industrial production index, non-agricultural employment, customs export value, imports of machinery and electrical equipment, manufacturing sales value, wholesale, retail and food service turnover, and manufacturing inventory.

---

## Historical Business Cycle Turning Points (1990–2024)

Source: National Development Council business cycle dating. Units are quarters.

| Cycle no. | Trough | Peak | Trough | Expansion (months) | Contraction (months) |
|----------|------|------|------|------------|------------|
| Cycle 10 | 1990 Q1 | 1995 Q1 | 1996 Q1 | 60 | 12 |
| Cycle 11 | 1996 Q1 | 2000 Q1 | 2001 Q4 | 48 | 21 |
| Cycle 12 | 2001 Q4 | 2004 Q1 | 2005 Q2 | 27 | 15 |
| Cycle 13 | 2005 Q2 | 2008 Q1 | 2009 Q1 | 33 | 12 |
| Cycle 14 | 2009 Q1 | 2011 Q3 | 2012 Q2 | 30 | 9 |
| Cycle 15 | 2012 Q2 | 2014 Q4 | 2016 Q1 | 30 | 15 |
| Cycle 16 | 2016 Q1 | 2018 Q3 | 2019 Q3 | 30 | 12 |
| Cycle 17 | 2019 Q3 | 2022 Q1 | 2023 Q2 | 30 | 15 |

**Pattern**: Taiwan's expansions average about 36 months and its contractions about 13 months. Contractions are shorter than in the US (which average about 18 months) because export orders recover quickly.

---

## Anatomy of the Major Contractions

### 2001 Tech Bubble (Cycle 11 contraction)

**Trigger**: US NASDAQ crash → reversal of the semiconductor inventory cycle → Taiwan's exports were cut in half

| Indicator | Peak (2000 Q1) | Trough (2001 Q4) | Change |
|------|---------------|---------------|------|
| GDP YoY growth | +7.7% | **−2.2%** | −9.9ppt |
| Export value (USD billions, annual) | 148 | 122 | −17.6% |
| Unemployment rate | 2.9% | 5.2% | +2.3ppt |
| TAIEX | 10,393 | 3,446 | −66.8% |
| Monitoring indicator signal | Red | Blue | Full deterioration |

**Sequence**: TAIEX led the decline → export orders fell (leading GDP by about 2 quarters) → industrial production fell → GDP turned negative → unemployment peaked with a lag.

---

### 2008–2009 Global Financial Crisis (Cycle 13 contraction)

**Trigger**: US subprime crisis → global credit crunch → Taiwan's export demand froze

| Indicator | Peak (2008 Q1) | Trough (2009 Q1) | Change |
|------|---------------|---------------|------|
| GDP YoY growth | +6.1% | **−8.6%** | −14.7ppt |
| Export value YoY growth | +14.2% | −34.9% | Sharp drop |
| Export orders YoY growth | +8.4% | −43.2% | Deepest decline |
| Unemployment rate | 3.8% | 6.1% | +2.3ppt |
| Monitoring indicator score | 36 | 9 (lowest) | Hit bottom |

**Policy response**: The CBC cut rates 6 times in a row starting in 2008 Q4 (2.25% → 1.25%). The Ministry of Finance issued consumption vouchers (NT$3,600 per person); the effect was limited, and the recovery relied mainly on a rebound in external demand.

---

### 2022–2023 Semiconductor Inventory Correction (Cycle 17 contraction)

**Trigger**: Post-COVID consumer electronics demand dropped sharply → semiconductor inventory glut → orders at companies other than TSMC fell off a cliff

| Indicator | Peak (2022 Q1) | Trough (2023 Q2) | Change |
|------|---------------|---------------|------|
| GDP YoY growth | +3.1% | **−2.9%** | Technical recession |
| IC export value | Record high | −19.4% YoY | Dragged down total exports |
| Export orders (information and communication) | +35% YoY | −28% YoY | Sharp reversal |
| Manufacturing inventory ratio | Rising | Normalizing | Destocking cycle |
| TAIEX | 18,619 | 12,629 | −32.2% |

**Characteristics**: This contraction was "K-shaped". TSMC (advanced nodes) stayed strong, while mature-node makers such as UMC and PSMC took the first hit. The decline in overall GDP was limited, but the sharp cut in semiconductor equipment capex was real pressure.

---

## Taiwan-Specific Leading Indicator System

The standard PMI / yield curve framework needs adjusting for Taiwan. Below is the **actual leading sequence for Taiwan's business cycle turning points**, ordered by lead time:

```
Longest lead (6–12 months)
  └─ 1. Export orders (YoY turning negative/positive)   ← the most reliable single indicator for Taiwan
  └─ 2. TAIEX (monthly moving-average trend)
  └─ 3. Global semiconductor shipments YoY (SIA data)
  └─ 4. US ISM Manufacturing PMI (proxy for Taiwan's export demand)

Medium lead (3–6 months)
  └─ 5. Taiwan Manufacturing PMI (Chung-Hua Institution for Economic Research / S&P Global)
  └─ 6. Imports of machinery and electrical equipment (willingness to invest in capital goods)
  └─ 7. Building permit applications
  └─ 8. M1B monetary aggregate YoY growth

Coincident confirmation (0–3 months)
  └─ 9. Industrial production index
  └─ 10. Retail turnover
  └─ 11. Export value

Lagging confirmation (3–6 months later)
  └─ 12. Unemployment rate
  └─ 13. Consumer price index (CPI)
  └─ 14. Corporate earnings
```

### Why Export Orders Are Taiwan's Best Single Leading Indicator

The export order survey is conducted 1–2 months ahead of actual shipments, and it reflects buyers' **expected demand** rather than current inventory. Historically, every time export orders posted three consecutive months of negative YoY growth, a business cycle contraction followed, with no exceptions (confirmed in 1996, 2001, 2008, 2015, 2019 and 2022).

**Practical thresholds**:
- Export orders YoY < 0% for 3 consecutive months → contraction probability > 80%
- Export orders YoY < −15% → a hard landing (deep contraction) is almost certain

---

## Semiconductor Inventory Cycle Overlay Analysis

Taiwan business cycle analysis has to track two cycles at the same time:

```
Macro business cycle (7–10 years)
  Amplitude: GDP ±3–9ppt

overlaid with

Semiconductor inventory cycle (3–4 years)
  Amplitude: IC exports ±20–40%
  
= The business cycle fluctuation actually observed in Taiwan
```

**Practical steps for judging the overlay state**:

1. Calculate the 12-month moving average trend of IC export value
2. If the trend is up and the macro cycle is expanding → double tailwind, strongest expansion momentum
3. If the trend is down and the macro cycle is contracting → double headwind, most severe contraction (as in both 2001 and 2008)
4. If the two point in opposite directions (one positive, one negative) → the economy is diverging, and looking only at macro indicators will lead to a misjudgment

**Judging the semiconductor cycle phase**:

| Indicator | Expansion signal | Contraction signal |
|------|---------|---------|
| Global semiconductor shipments YoY | > +10% | < −5% |
| Philadelphia Semiconductor Index (SOX), monthly | New highs | Falls below 200MA |
| Taiwan IC design industry export orders | 3 consecutive months of positive growth | 3 consecutive months of negative growth |
| DRAM spot price trend | Rising | Falling more than 30% |

---

## Identifying Taiwan's Business Cycle Phase: Decision Tree

```
Step 1: Export orders YoY, trend over 3 consecutive months
├─ Positive and accelerating → suspected [expansion], go to Step 2
├─ Positive but decelerating → suspected [peak], go to Step 2  
├─ Negative → suspected [contraction], go to Step 2
└─ Negative but decelerating (decline narrowing) → suspected [trough], go to Step 2

Step 2: Taiwan Manufacturing PMI
├─ > 52 → reinforces the expansion call
├─ 50–52 → mild expansion, watch the direction
├─ 48–50 → mild contraction, peak or early contraction
└─ < 48 → reinforces the contraction call

Step 3: TAIEX vs. 12-month moving average
├─ Above the average and the average is rising → expansion confirmed
├─ Below the average → peak / early contraction warning
└─ Down more than 20% and the average is turning down → contraction confirmed

Step 4: Unemployment trend (lagging confirmation)
├─ Falling → expansion may still be underway (but the peak may already have passed)
└─ Rising more than 0.5ppt (Taiwan version of the Sahm Rule) → contraction confirmed

Final call: a conclusion can be drawn when 2 of the first 3 steps agree
```

---

## Worked Example: Phase Diagnosis for 2025 Q4

The following is a hypothetical walkthrough (using the format of public figures as of the end of 2025):

**Input data** (hypothetical values, for demonstration only):

| Indicator | Value | Trend |
|------|------|------|
| Export orders YoY | −4.2% | 3 consecutive months of negative growth |
| Taiwan Manufacturing PMI | 48.5 | Below 50 for 4 consecutive months |
| TAIEX vs 12-month average | Below the average | Average still rising |
| Unemployment rate | 3.6%, +0.3ppt | Rising slowly |
| IC exports YoY | −12.3% | 5 consecutive months of negative growth |

**Step 1**: Export orders negative for 3 consecutive months → suspected contraction
**Step 2**: PMI 48.5 → reinforces contraction
**Step 3**: TAIEX below its average, but the average is still rising (mixed signal) → early contraction or late peak
**Step 4**: Unemployment is up only 0.3ppt, short of 0.5ppt → contraction not yet confirmed, the lagging indicator is behind

**Conclusion**: **Late peak / early contraction**. The leading indicators (export orders, PMI, IC exports) have all turned negative, but the lagging indicators have not caught up yet, which is typical of a business cycle turning point.

**Strategy implication**: Switch to the "peak phase" playbook: cut inventory, tighten accounts receivable, and postpone non-essential capex. Don't wait for two consecutive quarters of negative GDP growth before acting, because by then the best window to respond has already passed.

---

## GDP Revisions in Taiwan's Cycles

An important but often overlooked reality: Taiwan's preliminary GDP estimates differ significantly from the revised figures.

| Cycle period | Preliminary GDP trough value | Final revised value | Revision |
|----------|--------------|-----------|---------|
| 2001 Q3 | −2.8% | −4.2% | −1.4ppt |
| 2009 Q1 | −7.5% | −8.6% | −1.1ppt |
| 2020 Q1 | −1.6% | −0.4% | +1.2ppt |

**Implication**: If you wait for a GDP "technical recession" (two consecutive quarters of negative growth) to be confirmed before acting, you are usually already 2–3 quarters behind the best timing, and the preliminary figure itself may still be revised down. Decisions should rest on leading indicators.

---

## Synchronization Between Taiwan's and the US Business Cycles

| Contraction period | US recession | Taiwan recession start vs US |
|----------|---------|-------------------|
| 2001 | 2001 Q1 | Concurrent (Taiwan 2001 Q1) |
| 2008–2009 | 2007 Q4 | 2 quarters behind (Taiwan 2008 Q2) |
| 2020 | 2020 Q1 | 1 quarter behind (Taiwan 2020 Q1–Q2) |

**Pattern**: Taiwan's economy starts contracting 0–2 quarters after the US, because export orders take time to react. But recovery is usually faster, because manufacturing inventory cycles adjust efficiently.

**Practical implication**: Three consecutive months of the US ISM Manufacturing PMI below 48 is an accurate early warning for Taiwan's economy, and it usually leads Taiwan's PMI by 1–2 months.

---

## Data Source Index

| Indicator | Source | Update frequency |
|------|---------|---------|
| Business monitoring indicators | National Development Council | Monthly |
| Export orders | Department of Statistics, Ministry of Economic Affairs | Monthly |
| Manufacturing PMI | Chung-Hua Institution for Economic Research × S&P Global | Monthly |
| Export value | Customs Administration, Ministry of Finance | Monthly |
| Preliminary GDP | Directorate-General of Budget, Accounting and Statistics (DGBAS), Executive Yuan | Quarterly |
| Unemployment rate | DGBAS, Executive Yuan | Monthly |
| Semiconductor shipments | Semiconductor Industry Association (SIA) | Monthly |
| TAIEX | Taiwan Stock Exchange | Daily |
