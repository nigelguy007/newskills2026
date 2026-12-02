Writing the file content directly:

```markdown
# Example: PFMEA for an EV Charging Gun Waterproofing Assembly

## Scenario

**Company:** Delta Electronics (台達電子), EV Charging Division  
**Product:** Level 2 AC charging gun (7.4 kW, home use)  
**Background:** Quality assurance engineer Emily Chen is responsible for improving quality on the charging gun assembly line (Line 4). Over the past two quarters, 14% of field returns were related to waterproof seal failure, with customer complaints about water entering the charging plug and interrupting charging. The QA manager has asked for a PFMEA to be completed before the next process improvement release, to identify the high-priority risks and define verification actions.

**Emily's question:**
> "I have the process flow chart for Line 4, which has 7 stations. I want to start by running an FMEA on the waterproofing-related stations, find the points with the highest RPN, and decide which controls to add."

---

## Analysis

### Phase 1: Scope Definition and Input Confirmation

- **Type:** PFMEA (Process FMEA, not Design FMEA)
- **Scope:** Waterproofing-related stations on Line 4: O-Ring assembly (WS-3), ultrasonic welding (WS-5), air-tightness test (WS-6)
- **Cross-functional team:** Process engineer, QA, production line supervisor, supplier quality
- **Reference documents:** Assembly work standard (SOP-L4-003), field return statistics (Q3–Q4 2025)

**Gate check:** Scope, team, SOP and field data are all in place.

---

### Phase 2: Failure Mode Analysis

The main failure modes for the three stations are listed below, using **Classic RPN** with an **AIAG-VDA AP** determination.

#### WS-3: O-Ring Assembly

| Failure Mode | Effect (Customer) | Root Cause | Current Prevention Control | Current Detection Control | S | O | D | RPN | AP |
|---------|------------|---------|------------|------------|---|---|---|-----|----|
| O-Ring missing | Water enters charging gun, charging interrupted | Manual assembly with no error-proofing | Visual SOP | Operator visual check | 9 | 4 | 7 | **252** | **High** |
| O-Ring twisted | Incomplete seal, slow water ingress | Insertion angle not controlled | None | Air-tightness test (WS-6) | 8 | 5 | 5 | **200** | **High** |
| Wrong O-Ring size (mixed material) | Seal failure | Similar part numbers, easy to mix up when picking by hand | Shelf labels | None (size difference hard to see by eye) | 8 | 2 | 8 | 128 | Medium |

#### WS-5: Ultrasonic Welding

| Failure Mode | Effect (Customer) | Root Cause | Current Prevention Control | Current Detection Control | S | O | D | RPN | AP |
|---------|------------|---------|------------|------------|---|---|---|-----|----|
| Weak weld (insufficient weld strength) | Housing separates, waterproofing broken | Amplitude / pressure time drift | Parameter check every shift | Destructive sampling (1 piece per 200 pcs) | 9 | 3 | 6 | **162** | **High** |
| Over-weld | Housing cracks, stress-driven water ingress | No automatic cutoff at the upper parameter limit | None | Visual inspection | 7 | 2 | 5 | 70 | Low |
| Misalignment | Uneven joint surface, local leakage | Worn fixture | Periodic fixture maintenance (monthly) | Visual inspection | 8 | 3 | 6 | 144 | Medium |

#### WS-6: Air-Tightness Test (Current Detection Control)

| Failure Mode | Effect (Customer) | Root Cause | Current Prevention Control | Current Detection Control | S | O | D | RPN | AP |
|---------|------------|---------|------------|------------|---|---|---|-----|----|
| Test misjudgment (False Pass) | Defective units shipped | Leak threshold set too loose (>5 cc/min) | None | Automatic pass/fail by test machine | 9 | 3 | 5 | **135** | **High** |
| Fixture leak | Lower detection rate, masks real leaks | Aged fixture O-Ring | No scheduled replacement interval | None | 8 | 4 | 8 | **256** | **High** |

---

### Phase 3: Scoring Reasonableness Review

**Severity review:**
- O-Ring missing, S=9 → direct water ingress that can interrupt charging or even cause a short circuit; S=9 is confirmed as reasonable (it is not lowered because an air-tightness test exists)
- Severity is not reduced by the existence of downstream detection controls. This confirms the Iron Law.

**Detection review:**
- Detection control for WS-6 fixture leak: "None" → D=8, consistent with the principle that no detection means a high D value
- Operator visual check for missing O-Ring: D=7 (manual visual inspection has low reliability)

**Priority confirmation (High AP):**
1. Fixture leak (RPN=256, AP=High): masks all downstream detection and has the widest impact
2. O-Ring missing (RPN=252, AP=High)
3. O-Ring twisted (RPN=200, AP=High)
4. Weak weld (RPN=162, AP=High)
5. Air-tightness test misjudgment (RPN=135, AP=High)

---

### Phase 4: Recommended Improvement Actions

| # | Failure Mode | Improvement Action | Expected Effect | Owner | Target Date |
|---|---------|---------|---------|-------|---------|
| A1 | Fixture leak | Establish a fixture O-Ring replacement interval (every 500 units) and add it to the PM checklist | D: 8→4 | ME Engineer Lin (林工程師) | 2026-04-30 |
| A2 | O-Ring missing | Introduce sensor-based error-proofing (install a pressure sensor at the assembly station to confirm the O-Ring is seated) | O: 4→1, D: 7→2 | Process Team Lead Wang (王組長) | 2026-05-15 |
| A3 | O-Ring twisted | Design a guide-groove fixture to constrain insertion direction | O: 5→2 | Design Engineer | 2026-05-31 |
| A4 | Weak weld | Introduce real-time monitoring (record amplitude + energy for every unit) and set SPC control limits | O: 3→1, D: 6→2 | QA Emily Chen | 2026-04-25 |
| A5 | Air-tightness test misjudgment | Tighten the leak threshold to ≤2 cc/min and re-validate Gauge R&R | D: 5→2 | QA Emily Chen | 2026-04-20 |

---

## Result

```json
{
  "fmea_items": [
    {
      "ws": "WS-6",
      "failure_mode": "Fixture leak",
      "effect": "Lower detection rate, defective units shipped",
      "cause": "Aged fixture O-Ring, no replacement interval",
      "severity": 8,
      "occurrence": 4,
      "detection": 8,
      "rpn": 256,
      "ap": "high",
      "action": "Establish a fixture O-Ring replacement interval (every 500 units) and add it to the PM checklist"
    },
    {
      "ws": "WS-3",
      "failure_mode": "O-Ring missing",
      "effect": "Water enters charging gun, charging interrupted",
      "cause": "Manual assembly with no error-proofing",
      "severity": 9,
      "occurrence": 4,
      "detection": 7,
      "rpn": 252,
      "ap": "high",
      "action": "Install pressure-sensing error-proofing to confirm the O-Ring is seated"
    },
    {
      "ws": "WS-3",
      "failure_mode": "O-Ring twisted",
      "effect": "Incomplete seal, slow water ingress",
      "cause": "Insertion angle not controlled",
      "severity": 8,
      "occurrence": 5,
      "detection": 5,
      "rpn": 200,
      "ap": "high",
      "action": "Design a guide-groove fixture to constrain insertion direction"
    },
    {
      "ws": "WS-5",
      "failure_mode": "Weak weld",
      "effect": "Housing separates, waterproofing broken",
      "cause": "Amplitude / pressure time drift",
      "severity": 9,
      "occurrence": 3,
      "detection": 6,
      "rpn": 162,
      "ap": "high",
      "action": "Introduce real-time SPC monitoring of amplitude and energy"
    },
    {
      "ws": "WS-6",
      "failure_mode": "Air-tightness test misjudgment (False Pass)",
      "effect": "Defective units shipped",
      "cause": "Leak threshold set too loose",
      "severity": 9,
      "occurrence": 3,
      "detection": 5,
      "rpn": 135,
      "ap": "high",
      "action": "Tighten threshold to ≤2 cc/min and re-run Gauge R&R"
    }
  ],
  "summary": {
    "total_modes": 8,
    "high_priority": 5,
    "medium": 2,
    "low": 1
  },
  "metadata": {
    "type": "PFMEA",
    "scope": "Line 4 waterproofing stations WS-3, WS-5, WS-6",
    "product": "Level 2 AC charging gun 7.4 kW",
    "revision": "Rev A — 2026-04-10"
  }
}
```

**Key conclusions:**
- The highest-priority item (A1) is the **fixture leak**, because it invalidates the current detection control and inflates the Detection scores of all other failure modes. It must be fixed first, otherwise the WS-6 data cannot be trusted at all.
- The 14% of waterproofing failures in field returns are mainly driven by missing and twisted O-Rings. After the improvements, the RPN is expected to fall to 18 (S=9, O=1, D=2), and the field return rate should drop significantly.
```
