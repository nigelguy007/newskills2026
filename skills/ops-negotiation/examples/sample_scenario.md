# Example: SaaS Renewal Negotiation — Vendor Raises Price 40%

## Scenario

User input:

> We're coming up on the annual renewal for our data warehouse SaaS (a Snowflake competitor called DataVault). They quoted us an increase from $120K to $168K a year, citing higher hardware costs, which is a 40% jump. I think that's too expensive, but our data pipeline is deeply integrated with it and switching platforms would be costly. The sales rep says "this is the final quote." What should I do?

## Analysis

### Step 1: Clarify the BATNA

**Our BATNA**

| Alternative | Feasibility | Estimated cost |
|---------|--------|---------|
| Migrate to BigQuery | 6-9 months of engineering work | One-time migration cost ~$80K + BigQuery annual fee ~$95K |
| Migrate to Redshift | Same | Migration ~$70K + Redshift annual fee ~$88K |
| Stay put and accept $168K | No additional cost | $168K/year |

**BATNA score**: The Redshift option is the best alternative. The annual fee is $88K, but once the migration cost is amortized (over 3 years = $23K/year), the **actual cost is $111K/year**.

This means migration only pays off if DataVault is willing to come down below $111K. But factoring in engineering disruption and business risk, anything between $115K and $120K is still acceptable.

**Their BATNA**

DataVault's alternative is "losing this customer":
- Your $120K annual fee is stable revenue for them
- A deeply integrated customer is highly sticky, and churn is rare
- The customer acquisition cost (CAC) for replacing an enterprise customer is typically 1-2 times the annual fee
- **Their BATNA is poor**: losing you hurts more than adjusting your quote

---

### Step 2: Calculate the ZOPA

| Element | Us | Them (estimated) |
|------|------|------------|
| Opening price | $120K (renewal with no increase) | $168K |
| Reservation point (worst acceptable) | $120K (no increase is our floor) | ~$130K (below this, it may not clear internal approval) |
| Aspiration point | $115K (a slight reduction to reflect contract adjustments) | $160K |
| ZOPA | **$130K–$120K**, overlap exists ✅ |

A ZOPA exists, but the room is narrow. The negotiation should focus on creating value (terms, duration, feature bundles) rather than pure price-cutting.

---

### Step 3: Separate Positions from Interests

| | Position (surface) | Interest (underlying) |
|--|------------|------------|
| **Us** | No price increase | Budget predictability, avoiding engineering migration risk, preserving team capacity |
| **Them** | $168K is the final quote | Hit ARR targets, maintain gross margin, avoid setting a bad precedent other customers could use against them |

**Key insight**: "Final quote" is a position. The interest behind it is "we can't let other customers use this as negotiating leverage." The solution is to make a price reduction "justified" rather than a plain concession.

---

### Step 4: Expand the Options (Creative Solutions)

1. **Longer contract for a lower price**: Sign a 3-year term at $135K/year, giving DataVault longer ARR visibility
2. **Prepayment discount**: Pay 2 years upfront and ask for a 10% discount → $302K (equivalent to $151K/year)
3. **Feature upgrades in exchange for accepting the increase**: Accept $148K, but require enterprise SSO + a priority support SLA (otherwise paid separately)
4. **Reduce usage**: Drop back to $120K, but cut the compute credit allotment by 20% (forcing them to reassess the value)
5. **Bring in competitor quotes**: Get indicative quotes from BigQuery or Redshift to use as an anchor

---

### Step 5: Objective Criteria

- Market norm for annual SaaS increases: 3-8% (40% is far beyond normal)
- Comparable quote from a DataVault competitor (BigQuery enterprise) for the same specs: $105K–$115K/year
- Inflation index (2025): about 3.2%, not enough to justify a 40% increase
- Has your usage grown year over year? If it's flat, the increase is even harder to justify

---

## Result

# Negotiation Prep: DataVault Annual Renewal

## Position Analysis

| Element | Us | DataVault (estimated) |
|---------|------|-----------------|
| BATNA | Redshift migration (actual cost $111K/year including amortization) | Loss of a $120K ARR customer (CAC reset $120-240K) |
| Reservation price | $120K (no-increase floor; anything higher must be traded for concrete value) | ~$130K (below this, gross margin targets may be breached) |
| Aspiration price | $115K + feature upgrades | $168K |
| ZOPA | **$130K–$120K**, with added terms able to widen the room |

## Interests (Not Positions)

| Our interests (in priority order) | DataVault's interests (estimated) |
|-----------------|---------------------|
| 1. Controllable budget, not above $130K | 1. Hit the Q2 ARR expansion target |
| 2. Avoid migration disruption to team capacity | 2. Avoid setting a public precedent of price-increase concessions |
| 3. Keep the data pipeline stable | 3. Maintain gross margin |
| 4. Flexible contract terms (ability to scale down) | 4. Retain a highly sticky customer |

## Creative Options

1. **3-year term at $135K/year**: DataVault gets certainty, and we stay within budget
2. **Accept $145K, but get enterprise SSO + priority SLA** (originally a $18K add-on): the effective increase is only $7K
3. **Reduced-quota plan**: Stay at $120K but cut compute credits by 15%, and renegotiate the usage baseline together
4. **Bring in a BigQuery quote** as a counter-anchor, and require DataVault to justify its premium

## Objective Criteria

- Market norm for annual SaaS increases: 3–8% (40% cannot be explained by inflation)
- BigQuery enterprise quote for the same specs: $105–115K/year (a written quote can be obtained)
- Our YoY usage growth rate: if < 10%, a 40% increase has no basis at all

## Strategy

- **Opening**: State your intent to renew, but make clear that a 40% increase is untenable in the market, and attach the indicative BigQuery quote
- **Counter-anchor**: Propose $118K + a 3-year term, with the rationale "long-term commitment in exchange for reasonable pricing"
- **Order of concessions**:
  1. Concede on term first (from signing 1 year to signing 2 years)
  2. Then concede on price (from $118K up to $128K)
  3. Finally, ask for a feature upgrade as the closing condition
- **No unilateral concessions**: With every concession, say "If you can adjust the price to X, we can accommodate you on Y"
- **Walk-away signal**: If they insist on $150K or more with no real added feature value, start a Redshift migration assessment, tell DataVault, and watch their reaction
- **Handling the "final quote"**: Respond with "I understand this puts pressure on your side internally. Let's see whether we can adjust the structure rather than just change the number." This bypasses the position and goes straight to the interests.
