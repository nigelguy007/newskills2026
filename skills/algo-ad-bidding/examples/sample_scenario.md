# Example: Home Brand Switching from Manual CPC to Target CPA

## Scenario

**Company:** HomePlus, a home living e-commerce brand (a Taiwanese local brand with annual revenue of about NT$80 million)

**Ad account status (March 2026):**
- Platform: Google Ads, mainly Search ads
- Budget: NT$150,000 / month
- Current strategy: Manual CPC, average bids of NT$12–35 (depending on keyword group)
- Monthly conversions: 112 (tracked event: completed checkout)
- Current average CPA: NT$580
- Target CPA: NT$500 (the KPI set by the marketing manager)
- Conversion tracking: Google Ads Tag + GA4 import, verified with no double counting

**User question:**
> Manual bidding takes a lot of time, and the account has 112 conversions a month, so we want to switch to automated bidding. What is a suitable Target CPA? When can we make the switch? Which metrics should we watch after switching?

---

## Analysis

### Phase 1: Input Validation

| Check | Value | Assessment |
|-------|-------|------------|
| Monthly conversions | 112 | ✅ Above the 50-conversion threshold, so Target CPA is usable |
| Conversion tracking accuracy | Google Tag + GA4 verification passed | ✅ Data quality is trustworthy |
| Revenue data available | Yes (checkout amount), but it varies widely across SKUs | Target ROAS is worth considering, but first stabilize the baseline with CPA |
| Business goal | Lower CPA (580→500) + maintain volume | Efficiency first → Target CPA is a good fit |
| Monthly budget | NT$150,000 | CPA target of NT$500 → theoretical maximum volume: 300 conversions; current volume is 112, so budget is not the bottleneck |

**Gate passed:** Conversion data is sufficient, tracking is correct, and the strategy choice is clear.

---

### Phase 2: Core Algorithm Application

**Strategy choice: Target CPA**

Per the Iron Law on data thresholds:
- 112 conv/month >> 50 threshold → Target CPA is usable
- Revenue data is available → can upgrade to Target ROAS in the future, but the current gap in average SKU price (NT$800–NT$4,500) makes a ROAS target hard to set, so control efficiency with CPA first

**Setting the initial Target CPA:**

Do not set the target directly at NT$500 (too aggressive). Start from current performance and converge gradually:

```
初始 Target CPA = 當前 CPA × 1.0 ~ 1.1
              = NT$580 × 1.05
              = NT$609（建議設 NT$600）
```

Reason: During the learning period the algorithm needs enough auction room to find conversions. If the target is set 14% below current performance, impressions will shrink sharply during learning and it will be hard to collect enough signal.

**Convergence plan (3 months):**

| Period | Target CPA | Expected action |
|--------|------------|-----------------|
| Weeks 1–2 (learning period) | NT$600 | No adjustments allowed, monitor only |
| Weeks 3–4 | NT$575 | After the learning period ends, lower it if CPA < NT$600 |
| Weeks 5–8 | NT$530 | Converge further once stable |
| Weeks 9–12 | NT$500 | KPI target reached |

**Bidding logic (how Target CPA works):**

In each auction, the algorithm predicts the conversion probability (P_conv) from the following signals:
- User device, time of day, location
- Search intent (query semantics)
- Audience attributes (remarketing lists, similar audiences)
- Historical interaction behavior

Bid formula:
```
bid = Target CPA × P_conv
    = NT$600 × P_conv

高意圖用戶（P_conv = 0.08）→ bid = NT$48
低意圖用戶（P_conv = 0.01）→ bid = NT$6
```

Goal: the average CPA across all auctions converges to NT$600.

---

### Phase 3: Verification Metrics

Monitoring checklist for the learning period (first 14 days):

| Metric | Baseline | Alert threshold | Action |
|--------|----------|-----------------|--------|
| Daily conversions | ~3.7 per day | < 1 per day for 5 consecutive days | Check whether the budget is limiting delivery and whether the CPA target is too tight |
| Impression share | (record before switching) | Drops > 40% | Target CPA may be too low; hold off on lowering it |
| Actual CPA | NT$580 | > NT$800 | Learning-period fluctuation is acceptable; intervene only if it goes above this |
| Conversion tracking working | Data every day | 0 conversions for 2 consecutive days | Immediately check whether the Tag has stopped firing |

**Gate:** After day 14, if actual CPA falls within NT$480–720 (target ±20%), the learning period is considered passed.

---

### Gotchas (applicable to this case)

1. **Learning-period fluctuation:** Tell the marketing manager that CPA may spike to NT$800+ in weeks 1–2. This is normal, so do not change the target during this period.

2. **Conversion delay:** HomePlus's analysis shows consumers complete a purchase an average of 1.8 days after clicking. The Google Ads conversion window should be set to **30 days** (not the default 7 days) so the algorithm gets the full signal.

3. **Budget is not the bottleneck:** Currently 112 conversions × NT$580 = NT$64,960 in actual spend, far below the NT$150,000 budget. Target CPA will not scale up volume just because the budget is ample. It only bids when it can find auctions that meet the CPA target. Do not expect spend to double automatically after switching.

4. **Seasonal shocks:** Around Father's Day in August and around Double 11 (11.11), the bidding environment changes dramatically. Set a **Seasonality Adjustment** in Google Ads in advance so the algorithm does not misjudge the situation.

---

## Result

```json
{
  "recommendation": {
    "strategy": "target_cpa",
    "target": 600,
    "currency": "TWD",
    "confidence": "high",
    "rationale": "112 conv/month exceeds 50-conversion threshold; start at NT$600 (current CPA x1.05) to preserve learning signal, then step down to NT$500 over 12 weeks"
  },
  "expected_performance": {
    "cpa_range": [480, 720],
    "volume_change": "-5% to +20%",
    "note": "Volume may dip during 14-day learning period before recovering"
  },
  "convergence_plan": {
    "week_1_2": {"target_cpa": 600, "action": "freeze — learning period"},
    "week_3_4": {"target_cpa": 575, "action": "reduce if actual CPA < 600"},
    "week_5_8": {"target_cpa": 530, "action": "reduce if stable"},
    "week_9_12": {"target_cpa": 500, "action": "KPI target reached"}
  },
  "metadata": {
    "monthly_conversions": 112,
    "current_cpa": 580,
    "learning_period_days": 14,
    "conversion_window_recommended_days": 30,
    "budget_monthly_twd": 150000,
    "budget_is_binding": false
  }
}
```

**Recommended timing for the switch:** Avoid promotional periods (such as Double 11 and holidays). Switch on a Tuesday or Wednesday morning when traffic is steady, so the learning-period data is not contaminated by abnormal traffic.
