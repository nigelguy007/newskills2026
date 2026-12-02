# Example: Semiconductor Packaging Plant Compressor Shutdown Crisis

## Scenario

David Chen, a process engineer at a semiconductor packaging plant in Tainan (an ASE supplier with a monthly capacity of 8 million IC units), wrote in the company's internal Slack:

> "Our nitrogen compressors have had 3 unplanned shutdowns this quarter. Each time we have to wait for spare parts and call in an outside contractor to repair them. The longest outage lasted 11 hours. The entire wire bonding line in the clean room sat idle, and the loss exceeded NT$1.8 million. The boss wants me to come up with a proposal, and I have to present it next week."

Current situation:
- Equipment: 4 Atlas Copco GA110 screw compressors (2 primary, 2 standby)
- Maintenance mode: **Reactive** (fix it only after it breaks)
- Existing monitoring: only a pressure gauge and an outlet temperature alarm (trips the unit at an upper limit of 105°C)
- Cost per shutdown: NT$164,000 per hour (idle labor + order delays)

---

## Analysis

### Step 1: Equipment Criticality Analysis

| Equipment | Downtime cost/hour | Failure frequency | Cascading effect? | Priority |
|------|-------------|---------|------------|-------|
| Nitrogen compressor (GA110) | NT$164,000 | 3 per quarter → **12 per year** | **Yes** (entire wire bonding line stops) | **H** |
| Process cooling water pump | NT$80,000 | 1 per year | Yes | H |
| Facility air-conditioning AHU | NT$20,000 | 0.5 per year | No | M |

The compressor is the top priority: high cost × high frequency × cascading effect. **The ROI for predictive maintenance is clearest here.**

---

### Step 2: Failure Modes × Sensor Selection

The main failure modes of a screw compressor:

| Failure mode | Signal signature | Sensor type | Estimated P-F interval |
|---------|---------|----------|------------|
| Main shaft bearing wear | Abnormal vibration frequencies (shaft-speed harmonics) | Vibration (accelerometer) | 4–8 weeks |
| Air/oil filter clogging | Rising intake pressure differential, rising current | Differential pressure + current | 1–3 weeks |
| Cooler fouling | Slow rise in outlet temperature | Temperature (already in place) | 2–4 weeks |
| Motor winding aging | Current imbalance, falling power factor | Three-phase current | 2–6 weeks |

**Highest-priority installation: vibration sensors** (they catch 80% of rotating machinery failures)
**Second: differential pressure sensors** (the cheapest, with immediate results)

---

### Step 3: Applying the P-F Curve

```
設備狀況
  │
  │  ● P 點：振動 RMS 超過 7.1 mm/s（ISO 10816 Zone C 邊界）
  │    ╲       ← 這裡產生 WARNING alert，安排計畫維修
  │     ╲
  │      ╲  P-F 區間 ≈ 4–6 週
  │       ╲
  │        ● F 點：軸承失效 → 緊急停機（現在的狀況）
  │
  └──────────────────────────────── 時間
```

*(Diagram legend: Y-axis = equipment condition; Point P = vibration RMS exceeds 7.1 mm/s (ISO 10816 Zone C boundary), where a WARNING alert is raised and planned maintenance is scheduled; P-F interval ≈ 4–6 weeks; Point F = bearing failure → emergency shutdown (the current situation); X-axis = time.)*

At present, David's plant goes straight from "normal" to point F (a trip shutdown). The goal: detect the problem at point P and gain a 4–6 week window for planned maintenance.

---

### Step 4: Sensor Deployment Plan

Installation points on each GA110:
- **Drive-end bearing**: ICP accelerometer (horizontal + vertical)
- **Non-drive-end bearing**: ICP accelerometer (horizontal)
- **Intake-side filter**: differential pressure transmitter

Data transmission: MQTT → the plant's existing OT network → InfluxDB (Edge Server)

---

### Step 5: Model Strategy (Phased by Data Maturity)

**Months 0–6 (baseline building)**:
- Collect "healthy state" vibration data
- Set threshold alarms:
  - Vibration RMS > 4.5 mm/s → **Yellow light** (schedule an inspection)
  - Vibration RMS > 7.1 mm/s → **Red light** (repair this week)
  - Temperature > 95°C → **Yellow light** (the existing 105°C limit is too late)

**Months 6–12 (ML model)**:
- If 2–3 "documented degradation events" accumulate during this period, train an Isolation Forest anomaly detector
- No "run-to-failure" labeled data is needed, only normal operating data

**After month 12 (RUL estimation)**:
- Use the slope of the vibration trend to estimate remaining useful life (exponential degradation model)
- Feed the result into the CMMS to generate work orders automatically

---

## Result

### Predictive Maintenance Plan: Nitrogen Compressors (GA110 × 4 units)

#### Equipment Criticality

| Equipment | Downtime cost/hour | Failure frequency | Cascading effect? | Priority |
|------|-------------|---------|----------|-------|
| GA110 compressor (×4) | NT$164,000 | 12 per year | Yes | **H** |

#### Sensor Plan

| Equipment | Failure mode | Sensor type | P-F interval |
|------|---------|----------|---------|
| GA110 drive end | Bearing wear | Vibration accelerometer (ICP) | 4–6 weeks |
| GA110 intake | Filter clogging | Differential pressure transmitter | 1–3 weeks |
| GA110 motor | Winding aging | Three-phase current sensor | 2–6 weeks |

#### Investment and ROI

| Item | Amount |
|------|------|
| Sensors (4 units × 3 points) | NT$480,000 |
| Edge Server + InfluxDB | NT$120,000 |
| Installation work | NT$80,000 |
| **Total investment** | **NT$680,000** |

| Metric | Before | After (est.) | Annual savings |
|------|-------|------------|-------|
| Unplanned downtime | 48 hours/year | 8 hours/year | NT$6,560,000 |
| Preventive maintenance cost | NT$800,000/year | NT$500,000/year | NT$300,000/year |
| **Total annual savings** | — | — | **NT$6,860,000** |
| **Payback period** | — | — | **≈ 1.2 months** |

#### Implementation Timeline

- **Week 1–2**: Procure and install sensors, validate the data pipeline
- **Week 3–4**: Bring threshold alarms online, integrate notifications into the LINE Works work-order group
- **Month 2–6**: Build the health baseline and collect vibration trends
- **Month 7+**: Evaluate an ML anomaly detection model (depending on data quality)

> **Key points for David's report**: When presenting to the boss next week, emphasize "a sensor investment of NT$680,000 with a 1.2-month payback," and point out the key to the cultural shift: maintenance foremen need to believe in "issuing a work order as soon as a yellow light appears," rather than acting only after the equipment has stopped. Technology is only half of it; the other half is changing the habit of "run it until it breaks."
