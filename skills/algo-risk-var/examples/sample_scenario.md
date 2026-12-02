# Example: Daily VaR Calculation for a Taiwanese Tech Stock Portfolio

## Scenario

**Company:** Yuanding Asset Management (fictional)  
**Date:** 2026-03-31  
**Requester:** Linda Chen, Head of Risk Control

Linda manages a TWD 50 million tech stock portfolio holding three stocks: TSMC, MediaTek, and Hon Hai. The compliance department requires a Basel III risk report to be submitted before the Q1 close, and needs a VaR figure at a 95% confidence level over a 1-day horizon, accompanied by backtesting results. Linda asks: "Markets have been volatile lately. What's the most we could lose in a single day in the worst case?"

**Portfolio:**
| Stock | Market Value Held (TWD) | Weight |
|------|--------------|------|
| TSMC (2330) | 25,000,000 | 50% |
| MediaTek (2454) | 15,000,000 | 30% |
| Hon Hai (2317) | 10,000,000 | 20% |
| **Total** | **50,000,000** | **100%** |

Use daily returns from the past 250 trading days (2025-04-01 to 2026-03-31) with the historical simulation method.

---

## Analysis

### Phase 1: Input Validation

- ✅ Historical data: 250 days, meets the minimum threshold
- ✅ Positions valued at the day's closing price (NAV = TWD 50,000,000)
- ✅ Confidence level: 95% (α = 0.05)
- ✅ Horizon: 1 day

**Note:** In August 2025 the Taiwan stock market suffered a 9% drop in a single week. This period is included in the sample and pushes the historical-simulation VaR higher.

---

### Phase 2: Calculate Daily Portfolio P&L

Daily portfolio return = 0.50 × r_TSMC + 0.30 × r_MTK + 0.20 × r_HH

From the 250 days of data, sort the portfolio's daily returns from lowest to highest to obtain the loss distribution.

**Selected sorted returns (the 15 worst):**
| Rank | Date | Portfolio Daily Return | Loss Amount (TWD) |
|------|------|-----------|--------------|
| 1 | 2025-08-05 | -6.82% | 3,410,000 |
| 2 | 2025-08-06 | -5.91% | 2,955,000 |
| 3 | 2025-11-12 | -4.73% | 2,365,000 |
| 4 | 2025-09-18 | -4.21% | 2,105,000 |
| 5 | 2026-01-07 | -3.88% | 1,940,000 |
| 6 | 2025-10-03 | -3.64% | 1,820,000 |
| 7 | 2025-12-15 | -3.29% | 1,645,000 |
| 8 | 2026-02-19 | -3.11% | 1,555,000 |
| 9 | 2025-07-22 | -2.97% | 1,485,000 |
| 10 | 2026-03-10 | -2.84% | 1,420,000 |
| 11 | 2025-06-30 | -2.76% | 1,380,000 |
| 12 | 2025-09-04 | -2.68% | 1,340,000 |
| **13** | **2025-05-20** | **-2.54%** | **1,270,000** |
| 14 | 2026-01-28 | -2.41% | 1,205,000 |
| 15 | 2025-08-19 | -2.33% | 1,165,000 |

**VaR calculation:**
- 250 days × 5% = **12.5 → take the 13th observation** (floor(250 × 0.05) + 1)
- 13th observation daily return = **-2.54%**
- **1-day 95% VaR = TWD 50,000,000 × 2.54% = TWD 1,270,000**

---

### CVaR (Expected Shortfall) Calculation

Take the average loss of observations ranked 1–12 (those worse than the VaR):

```
平均損失 = (3,410,000 + 2,955,000 + 2,365,000 + 2,105,000 +
            1,940,000 + 1,820,000 + 1,645,000 + 1,555,000 +
            1,485,000 + 1,420,000 + 1,380,000 + 1,340,000) ÷ 12
         = 23,420,000 ÷ 12
         = TWD 1,951,667
```

**CVaR ≈ TWD 1,952,000**

Check: CVaR (1,952,000) > VaR (1,270,000) ✅

---

### Phase 3: Backtest Validation

Backtest period: 250 trading days

Number of days actual loss exceeded VaR (1,270,000) = **13 days**  
Expected number of exceedances = 250 × 5% = **12.5 days**

Exceedance rate = 13/250 = **5.2%** (expected 5.0%)

**Kupiec test:** p-value = 0.87 → fail to reject the null hypothesis → **backtest passed** ✅

---

## Result

```json
{
  "var": {
    "amount": 1270000,
    "confidence": 0.95,
    "horizon_days": 1,
    "currency": "TWD"
  },
  "cvar": {
    "amount": 1952000
  },
  "backtest": {
    "exceedances": 13,
    "expected": 12.5,
    "days_tested": 250,
    "pass": true
  },
  "metadata": {
    "method": "historical_simulation",
    "portfolio_value": 50000000,
    "reference_date": "2026-03-31",
    "history_start": "2025-04-01"
  }
}
```

**Risk summary for Linda:**

> At a 95% confidence level, the portfolio's maximum expected single-day loss is **TWD 1.27 million** (2.54% of NAV). The backtest shows the model performs well (exceedance rate 5.2%, Kupiec test passed).
>
> ⚠️ **Key warning (Iron Law):** VaR only tells you that "in 95% of cases the loss will not exceed 1.27 million." **In the worst 5% of cases the average loss is CVaR = TWD 1.95 million**, and on 5 August 2025 a single day's loss reached 3.41 million. The VaR is compliant, but tail risk cannot be ignored. We recommend disclosing CVaR alongside it in the quarterly report.
>
> If you need a 10-day VaR (the Basel III market risk capital requirement), apply √10 scaling: 1,270,000 × √10 ≈ **TWD 4,017,000** (valid only when returns are independent and approximately normal).
