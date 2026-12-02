# Example: Capacity Bottleneck at a Medical Consumables Manufacturer

## Scenario

**Company**: MedPack Taiwan (a medical consumables OEM in central Taiwan, 320 employees)
**Problem statement** (asked by the Operations Director):

> "We've landed a big order: a hospital chain wants 80,000 sterile dressing kits per month. Right now we can only produce 52,000 kits a month. All five stations on the line are running, and every supervisor says they're swamped, but total output just won't go up. I've already had Purchasing request a quote for a new automatic sealing machine (Station 4). The quote is NT$3.8 million, and the owner is asking whether it's worth it."

### Current Line Data (Monthly Capacity vs. Demand)

| Station | Process | Monthly Design Capacity (kits) | Actual Monthly Output (kits) | Utilization | WIP in Front of Station (kits) |
|------|------|----------------|----------------|--------|--------------|
| S1 | Cutting & Folding | 95,000 | 93,000 | 98% | 1,200 |
| S2 | Material Assembly | 88,000 | 85,000 | 97% | 8,400 |
| S3 | Ethylene Oxide Sterilization (EO) | **52,000** | **51,800** | **99.6%** | **14,700** |
| S4 | Automatic Sealing & Labeling | 120,000 | 65,000 | 54% | 420 |
| S5 | Visual Inspection & Packing | 90,000 | 62,000 | 69% | 380 |

> Note: Each batch in the S3 sterilization chamber requires an 18-hour cycle (load into chamber 2 hr → EO exposure 8 hr → aeration 8 hr). It can run 28 batches per month, with a maximum load of 1,850 kits per batch. 28 × 1,850 = 51,800 kits.

---

## Analysis

### Step 1 — IDENTIFY the Constraint

**Bottleneck: S3 Ethylene Oxide Sterilization Chamber**

Basis for the judgment:
- **Highest utilization**: 99.6%, with almost no idle time
- **Largest WIP in front of the station**: 14,700 kits queued (equal to a full week of S2's output)
- **Its output directly equals system output**: S4 and S5 could actually produce more than their current monthly output (65,000 / 62,000), but because S3 only releases 51,800 kits, downstream stations are limited in step
- **The fallacy of targeting the S4 sealing machine for purchase**: S4's utilization is currently only 54%. Even if upgraded to 160,000 kits/month, system output would still be 51,800 kits. The NT$3.8 million investment contributes nothing to output.

```
S1(93k) → S2(85k) → [S3 ★ 51.8k] → S4(65k→51.8k) → S5(62k→51.8k) → Shipping 51,800
                              ↑ Bottleneck, determines output of the whole line
```

---

### Step 2 — EXPLOIT: Maximize the Existing Bottleneck's Capacity

Goal: Add no equipment, and squeeze every minute out of S3.

**Current-state analysis**:
- Within each 18-hr batch cycle, about 2.5 hr of scheduled time is actually wasted (1.5 hr of chamber cleaning between batches + 1 hr waiting for loading)
- On average it runs only 28 batches a month, rather than the theoretical maximum of 30 (720 hr ÷ 24 hr/batch = 30 batches)

**Exploit actions**:

| Action | Current | Target | Expected Gain |
|------|------|------|---------|
| Standardize the cleaning procedure (5S) | 1.5 hr/batch | 0.8 hr/batch | Saves 0.7 hr/batch |
| Pre-loading preparation (have the next batch of materials staged outside the chamber) | Wait 1 hr | 0.3 hr | Saves 0.7 hr/batch |
| Total cycle reduction per batch | 18 hr | **16.6 hr** | Monthly batches: 43 → theoretical output **79,550 kits** |

> ⚠️ Note: The sterilization chamber's loading density cannot be increased (regulations set a maximum of 1,850 kits per batch, which has already been reached). The only variable that can be worked on is shortening non-productive time.

**Estimated monthly output after Exploit**: 43 batches × 1,850 kits = **79,550 kits** ≈ enough to meet the 80,000-kit order demand (0.6% shortfall, which can be made up with an occasional overtime batch).

---

### Step 3 — SUBORDINATE: Other Stations Yield to S3

Key point: S1 and S2 **should not run flat out**, or they will keep creating WIP pile-ups in front of S3.

**DBR settings**:

| Element | Setting | Notes |
|------|--------|------|
| **Drum** | 1,850 kits / 16.6 hr ≈ 111.4 kits/hr | S3's rhythm; the whole line sets its pace by this |
| **Buffer** | Keep 3,700 kits in front of S3 (= 2 batches of staged material) | Ensures S3 never waits for material; the current 14,700 kits of WIP should be gradually worked down to this level |
| **Rope** | S1 release rate set at 115 kits/hr (including a 3% margin) | Ties upstream to the drum and prevents over-release |

**Slowing down S2**: S2 currently produces 85,000 kits a month, 33,000 more than S3 can take, causing WIP to accumulate. S2 should be reduced to 82,000 kits/month (≈ running 22 hr a day instead of 24 hr), with the spare capacity used for preventive maintenance.

---

### Step 4 — ELEVATE (Conditional)

**Conclusion: Elevate is not needed this time.**

After Exploit + Subordinate, estimated monthly output is 79,550 kits, which already meets the order demand (80,000 kits).

**The NT$3.8 million S4 sealing machine purchase should be put on hold**, for these reasons:
1. S4's utilization is currently 54%, and even after an upgrade it would still be limited by S3
2. The S3 bottleneck is resolved at the Exploit stage, so no capital expenditure is needed
3. If future orders exceed 79,550 kits, evaluate a second sterilization chamber (estimated at about NT$6.2 million, but with far better ROI than the sealing machine)

---

### Step 5 — REPEAT (Early Warning)

Once the Exploit actions are in place, S3's monthly capacity rises to ~79,550 kits. At that point the whole line needs to be re-examined:

- **Candidate for the new bottleneck**: S2 assembly (monthly design capacity 88,000; if orders rise to 90,000+ kits, S2 becomes the new constraint)
- **Monitoring metric**: Re-run the utilization and WIP statistics monthly, and start a new round of the five steps as soon as WIP begins to accumulate at any station

---

## Result

```markdown
# TOC Analysis: MedPack Taiwan Sterile Dressing Kit Production Line

## System Map
S1 Cutting(93k) → S2 Assembly(85k) → **S3 Sterilization★(51.8k)** → S4 Sealing(54%) → S5 Inspection → Shipping

## Constraint Identification
- Bottleneck: S3 Ethylene Oxide Sterilization Chamber
- Evidence: 99.6% utilization, 14,700 kits of WIP in front of the station (all other stations < 1,300 kits)
- Current system monthly output: 51,800 kits (target: 80,000 kits)

## Five Focusing Steps
| Step | Action | Expected Benefit |
|------|------|---------|
| 1. Identify | The S3 sterilization chamber is the only bottleneck | — |
| 2. Exploit | Standardize chamber cleaning + pre-stage loading: cycle 18 hr → 16.6 hr | +53% monthly batches (28→43), output 79,550 kits |
| 3. Subordinate | Cap S1 release at 115 kits/hr; reduce S2 to 82,000 kits/month | WIP falls from 14,700 to 3,700 kits |
| 4. Elevate | Not needed for now; evaluate a second sterilization chamber if future demand exceeds 80,000 kits | — |
| 5. Repeat | Re-run the utilization analysis after Exploit is in place; S2 is the next candidate bottleneck | — |

## DBR Implementation
- Drum: S3, 111.4 kits/hr (1,850 kits per 16.6 hr batch)
- Buffer: Keep 3,700 kits in front of S3 (2 batches of staged material)
- Rope: S1 release rate ≤ 115 kits/hr

## Purchasing Recommendation
- ❌ S4 sealing machine (NT$3.8 million): put on hold; S4 is not the bottleneck, so the investment would be ineffective
- ✅ S3 Exploit improvements (estimated labor + SOP cost < NT$150,000): return on investment far higher than any equipment purchase
```

---
