# Example: SaaS Startup Compensation Competitiveness Audit

## Scenario

**Company background:** Telepath AI is a Series B SaaS startup in Taiwan with about 90 employees. Its main product is an enterprise customer-service AI platform. HR Director Jess Chen is preparing the 2026 Q2 pay adjustment cycle. She suspects that the high turnover in engineering (6 departures in the past 12 months) is related to pay below the market.

**Available data:**
- Internal salary data: 38 engineers (ICs and TLs), base pay NT$1.2M–NT$2.6M
- Mercer Taiwan ICT Survey 2025-H2 (data collected June 2025)
- Employee gender data is available, but tenure records are incomplete (35% missing)

**User question:**
> "I want to know how competitive our engineers' pay is, and whether anyone is badly underpaid relative to the market. Please also look at the gender pay gap."

---

## Analysis

### Phase 1: Input Validation

**Job matching**

Telepath's internal job titles are mapped to the Mercer survey benchmark "Software Development / ICT — Taiwan small and mid-sized companies (< 500 employees)":

| Internal title | Headcount | Mercer Benchmark Code | Matching criteria |
|----------------|-----------|-----------------------|-------------------|
| Junior Engineer | 10 | SW-IC-2 | ≤ 2 years of software development experience, no people-management responsibility |
| Engineer | 14 | SW-IC-3 | 3–5 years, delivers features independently |
| Senior Engineer | 9 | SW-IC-4 | 6–9 years, cross-team influence |
| Tech Lead | 5 | SW-TL-5 | Leads a group of 3–6 people, still contributes individually |

> **Note:** One employee titled "Senior Engineer" whose actual work content is closer to Junior level was down-leveled to SW-IC-2 for the calculation. A job title is not the same as job content.

**Data currency check**

The Mercer 2025-H2 data was collected in June 2025, which is 10 months before today (April 2026). Salary growth in Taiwan's ICT market in 2025 was about 4.2% (Mercer projection).

Aging factor: `1 + 0.042 × (10/12) = 1.035`

**Gate passed:** Positions have been matched by job content; survey data must be aged before use.

---

### Phase 2: Core Algorithm

**Aged market benchmark values (NT$/year, multiplied by aging factor 1.035)**

| Job level | P25 (aged) | P50 (aged) | P75 (aged) |
|-----------|-----------|-----------|-----------|
| SW-IC-2 (Junior) | 1,056,000 | 1,242,000 | 1,449,000 |
| SW-IC-3 (Engineer) | 1,449,000 | 1,759,000 | 2,070,000 |
| SW-IC-4 (Senior) | 1,863,000 | 2,277,000 | 2,691,000 |
| SW-TL-5 (Tech Lead) | 2,277,000 | 2,898,000 | 3,312,000 |

**Compa-ratio calculation (average per job level)**

| Job level | Average actual internal pay (NT$) | Market P50 (NT$) | Compa-Ratio |
|-----------|----------------------------------|------------------|-------------|
| Junior (n=10) | 1,150,000 | 1,242,000 | **0.93** |
| Engineer (n=14) | 1,560,000 | 1,759,000 | **0.89** |
| Senior (n=9) | 2,050,000 | 2,277,000 | **0.90** |
| Tech Lead (n=5) | 2,780,000 | 2,898,000 | **0.96** |

**Individual-level flags (Below Band < P25)**

- Engineer level: 3 people have base pay below the market P25 (NT$1,449,000); one is as low as NT$1,250,000 (compa-ratio 0.71)
- Senior level: 2 people are below P25 (NT$1,863,000)

In total, **5 people are severely below market (< P25)**. We recommend putting them on the priority pay adjustment list.

---

**Gender pay analysis**

| Gender | Headcount | Average Compa-Ratio |
|--------|-----------|---------------------|
| Male | 28 | 0.91 |
| Female | 10 | 0.88 |

Raw gap: women's average compa-ratio is 3.4% lower.

> **After controlling for legitimate factors:** With 35% of tenure data missing, a full regression with controls cannot be run. Using the 65% of employees with available data (n=25), a simplified regression controlling for job level gives a gender coefficient of −0.028 (p = 0.09). **With the current sample this is not statistically significant (p < 0.05)**, but the missing data is itself a risk: tenure data must be completed before the analysis can be formally closed out.

---

### Phase 3: Verification

- Compa-ratio distribution: 0.71–1.08, overall on the low side (normal range 0.85–1.15)
- The 5 people below P25 are all Engineers / Seniors with 3 or more years of tenure, which makes them the group with the highest retention risk
- The gender gap is not significant with the existing data, but the analysis is limited by the missing tenure records — **the conclusion is incomplete and needs more data**

**Gate passed (conditional):** The main competitiveness analysis is complete; the gender pay analysis must be re-run once the tenure data is completed.

---

## Result

```json
{
  "summary": {
    "avg_compa_ratio": 0.91,
    "below_band_pct": 13,
    "above_band_pct": 3
  },
  "by_role": [
    {"role": "Junior Engineer",  "market_p50": 1242000, "avg_actual": 1150000, "compa_ratio": 0.93},
    {"role": "Engineer",         "market_p50": 1759000, "avg_actual": 1560000, "compa_ratio": 0.89},
    {"role": "Senior Engineer",  "market_p50": 2277000, "avg_actual": 2050000, "compa_ratio": 0.90},
    {"role": "Tech Lead",        "market_p50": 2898000, "avg_actual": 2780000, "compa_ratio": 0.96}
  ],
  "priority_adjustments": [
    {"employee_id": "E-017", "role": "Engineer",        "actual": 1250000, "market_p25": 1449000, "gap": -199000},
    {"employee_id": "E-031", "role": "Engineer",        "actual": 1310000, "market_p25": 1449000, "gap": -139000},
    {"employee_id": "E-044", "role": "Senior Engineer", "actual": 1740000, "market_p25": 1863000, "gap": -123000}
  ],
  "equity_flags": [
    {
      "dimension": "gender",
      "gap_pct": 3.4,
      "statistically_significant": false,
      "caveat": "35% of tenure data is missing, so the conclusion is uncertain; re-run the analysis once the data is completed"
    }
  ],
  "metadata": {
    "employees": 38,
    "survey_source": "Mercer Taiwan ICT Survey",
    "survey_date": "2025-H2",
    "aging_factor": 1.035,
    "analysis_date": "2026-04-10"
  }
}
```

### Recommended Actions

1. **Adjust immediately (Q2 cycle):** Put the 5 employees below P25 on the priority list. We recommend raising them to the P40–P50 range, with an estimated increase in annual payroll cost of about NT$900K.
2. **Engineer level is low overall (compa-ratio 0.89):** If the budget allows, raise the Engineer band midpoint to NT$1.75M to align with the market P50.
3. **Gender pay analysis:** Complete the tenure data within 90 days and re-run the regression, prioritizing the Engineer and Senior levels. The missing data is itself an audit item for the HR system.
4. **Link to turnover:** For the 6 employees who left, ask HR to confirm the distribution by job level. If the leavers are concentrated in the Engineer / Senior levels, that is highly consistent with compa-ratios of 0.89–0.90 and strengthens the case for the pay adjustment.
