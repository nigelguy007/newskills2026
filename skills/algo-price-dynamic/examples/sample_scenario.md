# Example: Dynamic Pricing for the Final 72 Hours of a Concert

## Scenario

**TicketFlow** is a Taiwanese ticketing platform that distributes tickets for an indie band concert at Taipei Arena (Taipei Little Dome, 小巨蛋) (seats: 13,500).

Event date: 2026-04-18 (Saturday)
Current time: 2026-04-15 10:00 (72 hours before the show)

Product manager Cathy comes with the following data and asks:

> "We've sold 11,200 tickets so far, with 2,300 left. Search volume has suddenly spiked this week, and scalper listings on competitor platforms are asking NT$2,800. Our official price is still NT$1,800. How should we adjust it? Will raising it too much set off a wave of complaints?"

Current platform data:
- Official price: NT$1,800 (uniform pricing for general zone)
- Sold: 11,200 / 13,500 (83% occupancy)
- Remaining inventory: 2,300 tickets
- Search volume, last 24 hours: +340% (vs. 7-day average)
- Ticket purchase conversion rate, last 24 hours: 18% (normally 6%)
- Competing scalper platform average price: NT$2,800
- Price ceiling (authorized by the organizer): NT$2,500
- Price floor (contract protection): NT$1,800

---

## Analysis

### Phase 1: Input Validation

| Data stream | Status | Notes |
|--------|------|------|
| Demand signal | ✅ Real-time | Search volume +340%, conversion rate 3× baseline |
| Inventory status | ✅ Real-time | 17% remaining (2,300 tickets), a high-scarcity range |
| Competitor pricing | ✅ Available | Scalper average NT$2,800 (not an official competitor, for reference only) |
| Business rules | ✅ Confirmed | Floor NT$1,800 / Ceiling NT$2,500 |

**Gate passed**: All three data streams are same-day data, and the business rules define the boundaries.

---

### Phase 2: Core Algorithm — Demand Curve Method

**Step 1: Estimate current demand elasticity**

Take the price-volume curves of comparable shows from the platform's historical data. Conservative estimate:

| Assumed price | Estimated remaining 72H conversion rate | Estimated additional tickets sold |
|----------|---------------------|-------------|
| NT$1,800 (unchanged) | 18% | 414 tickets |
| NT$2,000 | 14% | 322 tickets |
| NT$2,200 | 10% | 230 tickets |
| NT$2,500 (ceiling) | 6% | 138 tickets |

> The conversion-rate decline assumes an elasticity coefficient ε ≈ −0.8 (non-essential entertainment, short time window, few substitutes)

**Step 2: Calculate expected revenue at each price point**

```
R = 售價 × 預估增售張數

R(1,800) = 1,800 × 414 = 744,720
R(2,000) = 2,000 × 322 = 644,000
R(2,200) = 2,200 × 230 = 506,000
R(2,500) = 2,500 × 138 = 345,000
```

> On pure revenue maximization, NT$1,800 is still the highest — **but this ignores the scarcity premium and the risk of selling out inventory**.

**Step 3: Adjust for the inventory constraint**

The remaining 17% of inventory (< 20% threshold) triggers a scarcity markup. Rules:
- Inventory 15–20%: +10% base markup
- Less than 96H before the event: +5% time markup
- Surging demand signal (search +300%+): +5% demand markup

Total markup: +20% → The recommendation is to adjust from the NT$1,800 base to **NT$2,160**, rounded to **NT$2,200**.

**Step 4: Fairness and complaint risk assessment**

- Use "time-segmented" pricing (not individual price discrimination): publicly announce "ticket price adjustment for the final 72 hours"
- NT$2,200 vs. scalper NT$2,800: the official price is still 21% lower, which gives buyers a legitimate reason to purchase
- Do not track individual users to adjust prices, to avoid GDPR/personal data concerns about personalized price discrimination
- **Counter the wait-and-see training effect**: state clearly "no price drops before the event" to deter buyers from waiting

**Step 5: Protection against a price war with competitors**

Scalpers are not formal competitors, so we do not follow their pricing logic. Never automatically match NT$2,800 —
the trust premium of official tickets (authenticity guarantee, exchange and refund protection) is itself the differentiator.

---

### Phase 3: Validation Plan

| Metric | Monitoring frequency | Alert threshold |
|------|----------|----------|
| New sales per hour | Hourly | Falling below 20 tickets/H triggers a price-cut review |
| Customer service complaint volume | Real-time | More than 50 per day triggers a review of the pricing strategy |
| Remaining inventory | Real-time | Dropping below 500 tickets triggers a ceiling review |
| Scalper competitor price | Every 4 hours | Reference only, no automatic linkage |

---

## Result

```json
{
  "recommended_price": 2200,
  "current_price": 1800,
  "reasoning": {
    "demand_signal": "high",
    "search_volume_change_pct": 340,
    "inventory_remaining_pct": 17,
    "hours_to_event": 72,
    "competitor_avg": 2800,
    "scarcity_bonus_pct": 10,
    "time_urgency_bonus_pct": 5,
    "demand_signal_bonus_pct": 5
  },
  "expected_impact": {
    "revenue_change_pct": 22,
    "volume_change_pct": -44,
    "incremental_revenue": "NT$506,000 (72H window)"
  },
  "fairness_controls": {
    "segmentation": "time-based only — no individual targeting",
    "public_announcement": true,
    "floor_honored": true,
    "price_ceiling_respected": true
  },
  "metadata": {
    "strategy": "demand-curve + scarcity-constraint",
    "update_frequency": "hourly",
    "next_review": "2026-04-15T18:00+08:00",
    "anti_gouging_note": "NT$2,200 is 21% below grey-market price; within reasonable markup"
  }
}
```

**Recommended actions for Cathy:**

1. **Raise the price to NT$2,200 immediately**, and display "72 hours before the event, ticket prices have been updated" on the purchase page
2. Check sales every hour; if a single hour falls below 20 tickets, drop back to NT$2,000 and reassess
3. When remaining tickets fall below 500, consider moving to the NT$2,500 ceiling (requires written consent from the organizer)
4. **Do not** show different prices to different users for the same seating zone (personalized price discrimination)
5. After the event, collect the elasticity data from this run to update the demand curve model for future shows
