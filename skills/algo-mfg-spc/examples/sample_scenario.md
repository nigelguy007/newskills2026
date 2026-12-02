Below is the complete content of `sample_scenario.md`. Please save it as `algo-mfg-spc/examples/sample_scenario.md`:

```markdown
# Example: Solder Ball Height Process Control at a Semiconductor Packaging Plant

## Scenario

At a semiconductor packaging plant in Taichung (Packtech Co.) that produces BGA (ball grid array) packages, quality engineer Emily is responsible for monitoring solder ball height (Ball Height). The specification is 300 ± 25 µm (i.e., 275–325 µm).

Recently, a customer complained that soldering yield has dropped on some lots, and Emily suspects the process is drifting. She collected 30 sampled subgroups over the past 6 weeks (each subgroup has 5 measurements, from the same machine and the same shift) and asked Asgard to analyze them: "Please build an X-bar/R control chart for me and determine whether the process is in a state of statistical control."

Raw data (subgroup mean X̄ and range R, in µm):

| Subgroup | X̄     | R  |
|------|-------|----|
| 1    | 300.2 | 8  |
| 2    | 299.8 | 6  |
| 3    | 301.1 | 9  |
| 4    | 300.5 | 7  |
| 5    | 299.6 | 10 |
| 6    | 300.9 | 8  |
| 7    | 301.3 | 11 |
| 8    | 300.1 | 6  |
| 9    | 299.4 | 9  |
| 10   | 300.7 | 8  |
| 11   | 301.0 | 7  |
| 12   | 300.3 | 6  |
| 13   | 301.5 | 9  |
| 14   | 301.8 | 10 |
| 15   | 302.2 | 8  |
| 16   | 302.6 | 11 |
| 17   | 303.1 | 9  |
| 18   | 303.8 | 10 |
| 19   | 304.2 | 12 |
| 20   | 304.9 | 11 |
| 21   | 305.1 | 10 |
| 22   | 305.5 | 13 |
| 23   | 306.0 | 11 |
| 24   | 306.4 | 12 |
| 25   | 306.9 | 10 |
| 26   | 307.2 | 14 |
| 27   | 307.8 | 12 |
| 28   | 308.1 | 13 |
| 29   | 308.6 | 11 |
| 30   | 309.0 | 12 |

---

## Analysis

### Phase 1: Input Validation

- Number of subgroups: 30 ✓ (meets the ≥25 threshold)
- Subgroup size: 5 ✓ (within the standard X-bar/R range of applicability)
- Time order: arranged in production-week sequence ✓
- Measurement system: the previous Gauge R&R report shows %R&R = 7.3% ✓ (< 10% threshold)
- **Gate passed**: proceed to Phase 2

---

### Phase 2: Core Algorithm

**Basic statistics:**

```
grand mean (X̄̄) = (300.2 + 299.8 + ... + 309.0) / 30
               = 9,093.6 / 30
               = 303.12 µm

average range (R̄) = (8 + 6 + ... + 12) / 30
                  = 296 / 30
                  = 9.87 µm
```

**Control chart constants lookup for n=5:**

| Constant | Value for n=5 |
|------|--------|
| A₂   | 0.577  |
| D₃   | 0 (LCL_R is set to 0) |
| D₄   | 2.114  |

**X-bar control chart limits:**

```
UCL_X̄ = X̄̄ + A₂ × R̄ = 303.12 + 0.577 × 9.87 = 303.12 + 5.70 = 308.82 µm
CL_X̄  = 303.12 µm
LCL_X̄ = X̄̄ - A₂ × R̄ = 303.12 - 5.70 = 297.42 µm
```

**R control chart limits:**

```
UCL_R = D₄ × R̄ = 2.114 × 9.87 = 20.86 µm
CL_R  = 9.87 µm
LCL_R = D₃ × R̄ = 0 (D₃=0 when n=5)
```

---

### Phase 3: Verification — Western Electric Interpretation

**Point-by-point check of the X-bar chart:**

| Rule | Triggering points | Description |
|------|--------|------|
| Point beyond control limit (±3σ) | Subgroup 29 (308.6), subgroup 30 (309.0) | Exceeds UCL_X̄ = 308.82 |
| 7 consecutive points trending upward | Subgroups 14–22 (X̄ rises steadily from 301.8 to 306.0) | 8 points monotonically increasing, triggering the trend rule |
| 7 consecutive points on the same side | Subgroups 16–30 (all points above the center line) | 15 consecutive points above center, triggering the shift rule |

**R chart:**

- All ranges fall within [6, 14] µm, well below UCL_R = 20.86 µm
- The R chart is in control, which means within-subgroup variation is stable → the problem is a systematic mean drift, not an increase in random scatter

**IRON LAW confirmation:**

Although the means of subgroups 1–20 are still within the specification (275–325 µm), the process entered an out-of-control state starting at subgroup 14. Control limits (±3σ from the process mean) ≠ specification limits. The out-of-control condition must be dealt with first, and only then should process capability be evaluated.

---

## Result

```json
{
  "chart": {
    "type": "xbar_r",
    "center_line": 303.12,
    "ucl": 308.82,
    "lcl": 297.42,
    "r_bar": 9.87,
    "ucl_r": 20.86,
    "lcl_r": 0.0
  },
  "signals": [
    {
      "subgroup": 14,
      "rule": "trend_7_consecutive_increasing",
      "value": 301.8,
      "note": "8 consecutive increasing points starting at subgroup 14, through subgroup 22 (306.0)"
    },
    {
      "subgroup": 16,
      "rule": "run_7_same_side",
      "value": 302.6,
      "note": "15 consecutive points above the center line starting at subgroup 16"
    },
    {
      "subgroup": 29,
      "rule": "point_beyond_ucl",
      "value": 308.6
    },
    {
      "subgroup": 30,
      "rule": "point_beyond_ucl",
      "value": 309.0
    }
  ],
  "stability": "out_of_control",
  "metadata": {
    "subgroups": 30,
    "subgroup_size": 5,
    "estimated_shift_start": 14,
    "direction": "upward"
  }
}
```

**Recommended engineer actions:**

1. **Stop the line immediately and verify** (subgroups 29–30 are already beyond the UCL): check whether the solder paste printer's squeegee pressure or the paste thickness setting has been abnormal since week 7
2. **Trace process records around subgroup 14**: shift handovers, stencil cleaning, and solder paste lot changes are the most common causes of gradual drift
3. **A stable R chart is good news**: within-subgroup variation has not grown, which indicates the measurement system is normal, and the cause of the drift is most likely a single systematic factor (not random)
4. **Re-establish the baseline after correction**: after excluding the abnormal lots, recalculate the control limits from new stable subgroups; do not reuse the limits from this data set, which contains the drift
```

---

A few notes on the design decisions:

- **Data design**: Subgroups 1–13 are deliberately designed as the stable period (means within 299–302 µm), from subgroup 14 on the process drifts steadily upward, and subgroups 29–30 break through the UCL. Three Western Electric rules are triggered at the same time, showing how multiple signals coexist in real situations
- **R chart deliberately stable**: this stresses that "mean drift ≠ increased scatter", which is the most common misunderstanding about X-bar/R charts
- **IRON LAW section**: it states explicitly that the process was already out of control at subgroup 14 while still within specification, echoing the core iron law that "control limits ≠ specification limits"
- **Action recommendations**: from the clue that the R chart is stable, they infer "a single systematic cause", demonstrating how SPC results can be used to narrow the investigation
