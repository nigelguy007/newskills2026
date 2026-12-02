# Example: TaipeiMart Search Ad Slot Auction

## Scenario

TaipeiMart is a mid-sized Taiwanese e-commerce platform with 2 sponsored ad slots on its search results page. Product manager Vivian is evaluating whether to replace the current GSP auction with VCG, on the grounds that "VCG guarantees truthful bidding and will give advertisers more confidence." She provided data from one auction this week and wants to know the allocation under the VCG mechanism, what each advertiser pays, and how the revenue compares with GSP.

**Input data:**

| Advertiser | Brand | Bid per click (true value) |
|------------|-------|---------------------------|
| A | 3C Flagship Store | $12 |
| B | Beauty Select | $9 |
| C | Outdoor Sports Store | $4 |

Slot CTR:
- Slot 1 (top): 0.6
- Slot 2 (second): 0.3

---

## Analysis

### Phase 1: Input Validation

- All values are non-negative: $12, $9, $4 ✓
- CTR is decreasing: 0.6 > 0.3 ✓
- Passes the gate; proceed to the allocation calculation.

---

### Phase 2: Welfare-Maximizing Allocation

**Compute the social welfare Σ(value_i × CTR_slot_j) for every possible allocation:**

| Allocation | Calculation | Social welfare |
|------------|-------------|----------------|
| A→S1, B→S2 | 12×0.6 + 9×0.3 | 7.20 + 2.70 = **9.90** |
| A→S1, C→S2 | 12×0.6 + 4×0.3 | 7.20 + 1.20 = 8.40 |
| B→S1, A→S2 | 9×0.6 + 12×0.3 | 5.40 + 3.60 = 9.00 |
| B→S1, C→S2 | 9×0.6 + 4×0.3 | 5.40 + 1.20 = 6.60 |

**Optimal allocation: A→Slot1, B→Slot2 (welfare = 9.90)**

---

### Phase 3: Compute VCG Payments (Externality Pricing)

**Advertiser A's payment:**

With A removed, B($9) and C($4) remain:
- Optimal allocation: B→Slot1, C→Slot2 → others' welfare = 9×0.6 + 4×0.3 = 5.40 + 1.20 = **6.60**

With A present, the others' welfare (B in Slot2, C unallocated) = 9×0.3 + 0 = **2.70**

**Payment_A = 6.60 − 2.70 = $3.90**

---

**Advertiser B's payment:**

With B removed, A($12) and C($4) remain:
- Optimal allocation: A→Slot1, C→Slot2 → others' welfare = 12×0.6 + 4×0.3 = 7.20 + 1.20 = **8.40**

With B present, the others' welfare (A in Slot1, C unallocated) = 12×0.6 + 0 = **7.20**

**Payment_B = 8.40 − 7.20 = $1.20**

---

**Formula check (position-by-position difference method):**

Payment_A = value_{B} × (CTR_1 − CTR_2) + value_{C} × CTR_2
           = 9 × (0.6 − 0.3) + 4 × 0.3
           = 2.70 + 1.20 = **$3.90** ✓

Payment_B = value_{C} × CTR_2
           = 4 × 0.3 = **$1.20** ✓

---

### Phase 3: IR Verification

| Advertiser | Value | VCG payment | Surplus |
|------------|-------|-------------|---------|
| A | $12 | $3.90 | $8.10 ✓ |
| B | $9 | $1.20 | $7.80 ✓ |

Individual rationality (IR) is satisfied; every payment ≤ value.

---

### GSP Comparison (Current Mechanism)

GSP rule: the winner pays the next-highest bid × the corresponding CTR difference:

| Advertiser | GSP payment | VCG payment |
|------------|-------------|-------------|
| A | 9 × 0.6 = $5.40 | $3.90 |
| B | 4 × 0.3 = $1.20 | $1.20 |
| **Total platform revenue** | **$6.60** | **$5.10** |

> VCG platform revenue is **23% lower** than GSP, but for advertisers, bidding truthfully is a dominant strategy.

---

## Result

```json
{
  "allocation": [
    {
      "advertiser": "A（3C 旗艦館）",
      "slot": 1,
      "ctr": 0.6,
      "vcg_payment_per_click": 3.90,
      "total_welfare_contribution": 7.20
    },
    {
      "advertiser": "B（美妝優選）",
      "slot": 2,
      "ctr": 0.3,
      "vcg_payment_per_click": 1.20,
      "total_welfare_contribution": 2.70
    }
  ],
  "metadata": {
    "total_welfare": 9.90,
    "total_vcg_revenue": 5.10,
    "total_gsp_revenue": 6.60,
    "revenue_gap": -1.50,
    "mechanism": "vcg"
  }
}
```

**Recommendation for Vivian:**

In theory, VCG ensures truthful bidding, but in this auction the platform earns $1.50 (about 23%) less than under GSP. This is not an anomaly; it is a structural feature of VCG. Externality pricing makes advertisers pay for "the harm they impose on others" rather than for competitive bidding pressure, so payments tend to run low.

- **If the goal is advertiser trust and ecosystem health**: VCG has the advantage, since it spares advertisers the fatigue of strategic bidding.
- **If the goal is short-term platform revenue**: Keep GSP; VCG loses about 23% of revenue in this case.
- **Practical caution**: If Advertiser C colludes with A or B to suppress bids, it can lower the other party's payment (VCG's collusion weakness). At TaipeiMart's scale, this risk should be assessed.
