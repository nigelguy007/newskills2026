# Example: Injection Molding Process Optimization — Finding the Key Factors Driving Defect Rate

## Scenario

**Company:** Yufeng Precision Plastics (昱豐精密塑膠), Taichung plant
**Date:** March 2026. Quality assurance manager Kelly asks manufacturing engineer Aaron for help.

Yufeng is a Tier-2 automotive parts supplier. Its product is an ABS door trim clip. Over the past three months the defect rate has climbed from 1.2% to 4.7%, and the customer, Toyota TW, has issued a CAR (Corrective Action Request). Initial checks found no obvious problem with the raw material lots or the mold.

Kelly says: "We suspect a process parameter problem, but we don't know which factor matters most. We run three shifts a week, and I can give you two days of trial time at most, about 20 shots or fewer."

**Response variable:** Deviation of the clip's notch width (mm). The specification is ±0.15 mm; anything outside it counts as a defect.
**Goal:** Identify the significant factors and find the process setting with the lowest defect rate.

---

## Analysis

### Phase 1: Input Validation (Factor and Level Definition)

After discussing with the equipment engineer, Aaron selects 3 adjustable factors:

| Factor | Symbol | Low level (−1) | High level (+1) | Unit |
|------|------|------------|------------|------|
| Injection speed | A | 45 | 75 | mm/s |
| Holding pressure | B | 60 | 90 | MPa |
| Barrel temperature | C | 220 | 250 | °C |

**Excluded factors (held fixed):** Cooling time (fixed at 18 s) and clamping force (fixed at 280 T). Equipment limits prevent changing them within the trial window.

**Gates check:**
- ✅ 3 factors × 2 levels = 2³ = 8 runs; with 2 full replicates that is 16 runs, within the 20-shot budget
- ✅ Every level is within the equipment's safe operating range
- ✅ A full factorial design is used (not a fractional one). With so few factors, all interactions can be estimated

---

### Phase 2: Core Algorithm

#### Design matrix (in randomized execution order)

The run order comes from a random number table, to keep shift effects (day shift vs. night shift) from contaminating the results.

| Run order | A (speed) | B (holding pressure) | C (temperature) | Deviation Rep1 | Deviation Rep2 |
|--------|----------|----------|----------|----------|----------|
| 1  | +1 (75) | −1 (60) | +1 (250) | 0.08  | 0.11  |
| 2  | −1 (45) | −1 (60) | −1 (220) | 0.19  | 0.21  |
| 3  | +1 (75) | +1 (90) | −1 (220) | 0.12  | 0.14  |
| 4  | −1 (45) | +1 (90) | +1 (250) | 0.07  | 0.09  |
| 5  | +1 (75) | −1 (60) | −1 (220) | 0.22  | 0.20  |
| 6  | −1 (45) | −1 (60) | +1 (250) | 0.16  | 0.18  |
| 7  | +1 (75) | +1 (90) | +1 (250) | 0.06  | 0.05  |
| 8  | −1 (45) | +1 (90) | −1 (220) | 0.13  | 0.15  |

> **Note:** Machine parameters were reset before every run's shot (true replication), rather than measuring the same shot twice (repetition).

#### ANOVA summary

Main effects and interactions are computed for each term (effect = mean at high level − mean at low level):

| Effect | Estimate (mm) | p-value | Significant? |
|------|------------|---------|--------|
| A (injection speed) | +0.031 | 0.092  | ✗ (borderline) |
| B (holding pressure) | −0.082 | 0.001  | ✅ Significant |
| C (barrel temperature) | −0.061 | 0.005  | ✅ Significant |
| A×B | −0.018 | 0.210  | ✗ |
| A×C | +0.012 | 0.380  | ✗ |
| **B×C** | **−0.049** | **0.018** | **✅ Significant** |
| A×B×C | +0.007 | 0.640  | ✗ |

**R² = 0.91.** Residual normality is acceptable (Shapiro-Wilk p = 0.43), and the residuals vs. fitted values plot shows no systematic trend.

#### Interpreting the B×C interaction (holding pressure × temperature)

| | C = 220°C | C = 250°C |
|---|---|---|
| B = 60 MPa | 0.195 mm | 0.132 mm |
| B = 90 MPa | 0.140 mm | **0.068 mm** |

→ At 250°C, raising the holding pressure has a pronounced effect (deviation drops by 0.064 mm). At 220°C the effect of holding pressure is smaller (a drop of only 0.055 mm). **You cannot rely on single-factor main effects alone. This is exactly the interaction that OFAT (one-factor-at-a-time) would miss.**

---

### Phase 3: Verification

**Predicted optimal setting (from the regression model):**
- A = 75 mm/s (high injection speed; not significant, but the direction is favorable)
- B = 90 MPa (high holding pressure)
- C = 250°C (high barrel temperature)
- **Predicted deviation: 0.058 mm** (well inside the ±0.15 mm specification, with ample margin)

**Confirmation experiment (3 runs at the optimal settings):**

| Confirmation run | Measured deviation |
|---------|---------|
| 1 | 0.062 mm |
| 2 | 0.055 mm |
| 3 | 0.061 mm |
| **Mean** | **0.059 mm** |

Predicted 0.058 mm vs. measured 0.059 mm: the difference is under 2%, so the **model is confirmed**.

---

## Result

```json
{
  "significant_factors": [
    {"factor": "保壓壓力 (B)", "effect": -0.082, "p_value": 0.001},
    {"factor": "料管溫度 (C)", "effect": -0.061, "p_value": 0.005}
  ],
  "interactions": [
    {"factors": "保壓壓力×料管溫度 (B×C)", "effect": -0.049, "p_value": 0.018}
  ],
  "optimal": {
    "射出速度_mm_s": 75,
    "保壓壓力_MPa": 90,
    "料管溫度_C": 250,
    "predicted_deviation_mm": 0.058
  },
  "metadata": {
    "design": "2^3_full_factorial",
    "runs": 8,
    "replicates": 2,
    "r_squared": 0.91,
    "confirmation_runs": 3,
    "confirmation_mean_mm": 0.059
  }
}
```

**Conclusions and actions:**

1. **Adjust the process parameters immediately** to the optimal setting (holding pressure 90 MPa, barrel temperature 250°C). The deviation is expected to fall to about 0.06 mm, and the theoretical defect rate approaches 0%.
2. **Injection speed is not a primary factor** (p = 0.092). It can stay at its current setting and does not need to be raised.
3. **Reply to the customer's CAR:** The root cause was low holding pressure (the long-standing 60 MPa setting was never adjusted for seasonal changes in material temperature). Through the temperature–holding-pressure interaction, this pushed the deviation out of specification. An SOP has been established to lock the holding pressure at 90 MPa.
4. **Follow-up monitoring:** Monitor the deviation with an X̄-R control chart, setting the upper control limit at 0.12 mm (leaving a 0.03 mm buffer).

Skipped: I left the Chinese keys and values inside the JSON code block untouched, since they are code/data; say so if you want them translated too.
