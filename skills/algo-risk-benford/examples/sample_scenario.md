# Example: Q3 Expense Reimbursement Anomaly Detection at a Taiwanese Retail Chain

## Scenario

**Company:** Quanhong Home Co., Ltd. (全虹家居股份有限公司), a mid-sized Taiwanese home goods retail chain with 30 stores
**Time:** October 2025, Q3 audit season
**Requested by:** CFO Amanda Chen

During a routine internal audit, the CFO noticed that the total expense reimbursements submitted by store managers in Q3 (July–September 2025) were unusually high, reaching NT$14.2M, up 31% from the same period last year. She suspects that some managers may be deliberately splitting expenses to stay under the NT$5,000 per-claim review limit, and asked for a Benford's Law analysis of the 4,837 expense claims.

---

## Analysis

### Phase 1: Input Validation

| Check | Result |
|-------|--------|
| Record count | 4,837 records (passes the ≥ 500 threshold) |
| Value range | NT$12 – NT$48,600 |
| Order-of-magnitude span | 10¹ – 10⁴ (spans 3 orders of magnitude, ✓ Benford's Law applies) |
| Data type | Naturally occurring expense amounts (not serial numbers or postal codes) |
| Records after filtering | 4,819 remain after removing zero and negative values |

**Phase 1 Gate: Passed.** The data type is appropriate and the sample size is sufficient to proceed with the analysis.

---

### Phase 2: First-Digit Frequency Calculation

First digits extracted from the 4,819 valid records:

| First Digit | Observed Count | Observed Frequency (%) | Benford Expected (%) | Deviation (%) |
|:-----------:|:--------------:|:----------------------:|:--------------------:|:-------------:|
| 1 | 1,241 | 25.76 | 30.10 | **−4.34** |
| 2 | 893 | 18.53 | 17.61 | +0.92 |
| 3 | 614 | 12.74 | 12.49 | +0.25 |
| 4 | **1,032** | **21.42** | 9.69 | **+11.73** ⚠️ |
| 5 | 298 | 6.18 | 7.92 | −1.74 |
| 6 | 287 | 5.95 | 6.69 | −0.74 |
| 7 | 218 | 4.52 | 5.80 | −1.28 |
| 8 | 157 | 3.26 | 5.12 | −1.86 |
| 9 | 79 | 1.64 | 4.58 | **−2.94** |

**Significant anomaly: the observed frequency of first digit 4 (21.42%) is more than double the expected frequency (9.69%).**

---

### Phase 3: Statistical Tests

**MAD (Mean Absolute Deviation) calculation:**

```
MAD = (|−4.34| + |0.92| + |0.25| + |11.73| + |1.74| + |0.74| + |1.28| + |1.86| + |2.94|) / 9
    = 25.80 / 9
    = 0.0287
```

> MAD of 0.0287 **far exceeds** the non-conformity threshold of 0.015 → Verdict: **Non-Conforming**

**Chi-square test:**

```
χ² = Σ [(observed − expected)² / expected]
   = (−4.34)²/30.10 + … + (11.73)²/9.69 + …
   ≈ 127.4, df = 8, p < 0.0001
```

| Statistic | Value | Verdict |
|-----------|-------|---------|
| MAD | 0.0287 | Non-Conforming |
| χ² | 127.4 | Significant (p < 0.0001) |
| KS statistic | 0.118 | Significant (critical value 0.049 @ α=0.05) |

**Phase 3 Gate: All statistics indicate strong non-conformity, with the main anomaly concentrated in first digit 4.**

---

### Deeper Investigation: Approval Threshold Effect

The per-claim review policy:
- **Up to NT$5,000:** approved by the store manager alone
- **Above NT$5,000:** requires co-signature from the regional manager

Among the 1,032 claims with first digit 4, we further filtered for amounts between **NT$4,000 and NT$4,999**:

| Amount Range | Count | Share |
|--------------|:-----:|:-----:|
| NT$4,000–NT$4,499 | 134 | 13% |
| NT$4,500–NT$4,799 | 201 | 19% |
| NT$4,800–NT$4,899 | 118 | 11% |
| **NT$4,900–NT$4,999** | **412** | **40%** ⚠️ |
| NT$4,000–NT$4,999 subtotal | **865** | **84%** |

**84% of the claims with first digit 4 fall in the NT$4,000–NT$4,999 range, and the NT$4,900–NT$4,999 band is the densest.** This is a classic pattern of threshold avoidance, indicating that claimants are deliberately keeping amounts just under the NT$5,000 review threshold.

---

## Result

```json
{
  "conformity": "non-conforming",
  "mad": 0.0287,
  "chi_squared": {
    "statistic": 127.4,
    "p_value": 0.0001,
    "df": 8
  },
  "digit_analysis": [
    {"digit": 1, "observed_pct": 25.76, "expected_pct": 30.10, "deviation": -4.34},
    {"digit": 2, "observed_pct": 18.53, "expected_pct": 17.61, "deviation": 0.92},
    {"digit": 3, "observed_pct": 12.74, "expected_pct": 12.49, "deviation": 0.25},
    {"digit": 4, "observed_pct": 21.42, "expected_pct": 9.69,  "deviation": 11.73},
    {"digit": 5, "observed_pct":  6.18, "expected_pct":  7.92, "deviation": -1.74},
    {"digit": 6, "observed_pct":  5.95, "expected_pct":  6.69, "deviation": -0.74},
    {"digit": 7, "observed_pct":  4.52, "expected_pct":  5.80, "deviation": -1.28},
    {"digit": 8, "observed_pct":  3.26, "expected_pct":  5.12, "deviation": -1.86},
    {"digit": 9, "observed_pct":  1.64, "expected_pct":  4.58, "deviation": -2.94}
  ],
  "metadata": {
    "records": 4819,
    "dataset": "Quanhong Home Q3 2025 expense reimbursement claims",
    "flag": "First digit 4 severely over-represented (+11.73pp); dense NT$4,900–NT$4,999 band suggests threshold avoidance"
  }
}
```

### Recommended Next Steps

1. **Not conclusive:** A MAD of 0.0287 is a strong red flag, but it does not confirm fraud. Further evidence is needed.
2. **Immediate spot check:** Request the original invoices and business justifications for the 412 claims between NT$4,900 and NT$4,999.
3. **Store-level cross-check:** Aggregate the concentration of first digit 4 by store to identify the 3–5 store managers contributing the most.
4. **Second-digit analysis:** Run a second-digit test on the first-digit-4 subset to narrow down the suspicious range further (see `references/higher-digit-tests.md`).
5. **Time series:** Compare the distributions for the same stores in Q1 and Q2 to confirm whether the anomaly is new behavior in Q3.
