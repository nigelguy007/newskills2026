# Example: Bullwhip Effect Diagnosis in a Taiwan Consumer Electronics Supply Chain

## Scenario

**Company background:** BrightTech Electronics is a mid-sized Taiwanese consumer electronics brand whose main products are Bluetooth earbuds and power banks. The supply chain has three tiers: retailers (physical channels and e-commerce) → regional distributors → BrightTech (manufacturer) → component suppliers.

**User question:**
> "Our production line has to cope with violent order swings every quarter. Retail sales are actually very stable. Even the Q4 Christmas peak is only about 20% above average, but the orders we receive from distributors sometimes spike by 80%. We suspect the bullwhip effect, but we don't know which tier the problem comes from or what is causing it."

**Available data:**
- 52 weeks of order data for each tier (2024-Q1 to 2024-Q4)
- Retail POS consumer demand data
- Promotion calendar (mid-year sale in June, Double 11 (雙11) in November, Christmas in December)
- Replenishment cycles by tier: retailers order weekly, distributors place batch orders every two weeks

---

## Analysis

### Phase 1 — Data Validation

| Tier | Data type | Weeks | Notes |
|------|---------|------|------|
| End-consumer demand | Retail POS | 52 weeks | ✅ Baseline |
| Retailer orders | To distributors | 52 weeks | ✅ |
| Distributor orders | To BrightTech | 52 weeks | ✅ |
| BrightTech purchasing | To component suppliers | 52 weeks | ✅ |

✅ Gate passed: 4 tiers of data, 52 periods (above the 26-period threshold).

---

### Phase 2 — Calculating the Bullwhip Ratio

**Raw statistics:**

| Tier | Weekly mean (units) | Standard deviation (σ) | CV (σ/μ) |
|------|------------|------------|---------|
| End-consumer demand | 2,400 | 240 | **0.10** |
| Retailer orders | 2,420 | 484 | **0.20** |
| Distributor orders | 2,450 | 931 | **0.38** |
| BrightTech purchasing | 2,480 | 1,686 | **0.68** |

**Bullwhip ratio (BWR = Var_upstream / Var_downstream):**

```
BWR（零售→經銷） = (0.20)² / (0.10)² = 0.0400 / 0.0100 = 4.00
BWR（經銷→製造） = (0.38)² / (0.20)² = 0.1444 / 0.0400 = 3.61
BWR（製造→供應） = (0.68)² / (0.38)² = 0.4624 / 0.1444 = 3.20
```

BWR >> 1 at all three tiers → **the bullwhip effect is confirmed, and it is most severe at the retailer→distributor tier.**

---

### Phase 3 — Root Cause Identification

**Cause 1: Order Batching — 45% contribution**

Distributors place batch orders every two weeks, accumulating 14 days of demand and sending it in one go. This causes:
- Huge orders in even-numbered weeks and almost no orders in odd-numbered weeks
- The "demand" BrightTech sees is an artificial biweekly pulse, not real sales

Validation: after removing the batching effect (spreading the two-week orders evenly at the mean), the distributor CV falls from 0.38 to 0.22, and the BWR falls from 3.61 to 1.21.

**Cause 2: Demand Signal Processing — 35% contribution**

Retailers use a 4-week moving average to forecast next quarter's orders and add a 30% safety factor. The moving average amplifies short-term fluctuations, and the safety factor pads orders further ahead of the peak season.

Calculation: the order variance amplification factor for a 4-week MA ≈ 1 + 2L/T (L = lead time of 2 weeks, T = 4 weeks) = **2.0x**, which matches the observed value.

**Cause 3: Forward Buying During Promotions (Price Fluctuations / Forward Buying) — 20% contribution**

In the three weeks before the mid-year sale (3rd week of June) and Double 11 (2nd week of November), distributor orders averaged **2.3x** the baseline, while POS sales over the same period were only 1.4x. The difference is the forward-buying volume, confirming that the promotion cycle drives speculative ordering.

---

### Phase 4 — Verification

- ✅ BWR is above 1 at all three tiers, confirming the bullwhip effect
- ✅ Order peaks are strongly correlated with identifiable events (promotions, batch cycles) (r = 0.82)
- ✅ The three root-cause contributions sum to 100%, with no anomalous residual

---

## Result

### Output JSON

```json
{
  "bullwhip_ratios": [
    {"tier": "retailer→distributor", "ratio": 4.00},
    {"tier": "distributor→manufacturer", "ratio": 3.61},
    {"tier": "manufacturer→supplier", "ratio": 3.20}
  ],
  "root_causes": [
    {"cause": "order_batching", "contribution_pct": 45, "detail": "Distributors place batch orders every two weeks; the manufacturer sees them as a biweekly pulse signal"},
    {"cause": "demand_signal_processing", "contribution_pct": 35, "detail": "Retailers use a 4-week MA + 30% safety factor; lead time 2 weeks; amplification factor 2.0x"},
    {"cause": "price_fluctuations", "contribution_pct": 20, "detail": "Forward buying in the 3 weeks before the mid-year sale and Double 11 promotions; order/sales ratio 2.3x vs 1.4x"}
  ],
  "mitigations": [
    {
      "action": "Have distributors switch to weekly ordering (shorten the batch cycle)",
      "expected_bwr_reduction": "4.00 → ~1.5",
      "effort": "low",
      "dependency": "ERP order system adjustment"
    },
    {
      "action": "Retailers share real-time POS data with BrightTech (CPFR)",
      "expected_bwr_reduction": "Overall chain CV reduced by ~40%",
      "effort": "medium",
      "dependency": "Data integration and commercial contracts"
    },
    {
      "action": "Use Committed-Quantity allocation during promotions to prevent over-ordering",
      "expected_bwr_reduction": "Eliminates ~60% of the pre-promotion stockpiling peak",
      "effort": "medium",
      "dependency": "Sales policy adjustment"
    }
  ],
  "metadata": {
    "periods": 52,
    "tiers_analyzed": 4,
    "analysis_date": "2025-01-15",
    "data_granularity": "weekly"
  }
}
```

### Priority Action Recommendations

1. **Immediately (this quarter):** Require all distributors to switch to weekly ordering. This is the lowest-cost, highest-impact single change, and is expected to bring the retailer→distributor BWR down from 4.0 to below 1.5.
2. **Short term (Q2):** Set up POS data sharing with the top three retailers, using it in place of MA forecasts as the replenishment signal.
3. **Medium term (Q3):** Add a Committed Quantity clause to promotion contracts, requiring orders above the allocation to be confirmed 6 weeks in advance, which removes the incentive to stockpile.

> **Note:** Even after adopting POS sharing, order batching and lead-time constraints will still leave some residual amplification (the BWR cannot fall to 1.0). The goal is to bring the overall chain CV from 0.68 down below 0.25, narrowing BrightTech's capacity planning error from the current ±40% to ±15%.
