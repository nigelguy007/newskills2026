# Example: Taiwan Bubble Tea Market — Impact of Higher Import Tariffs on Sugar

## Scenario

The user is an operations director for "Pearl Era" (珍珠時代), a 30-store hand-shaken drink chain in Taiwan. In March 2026, the government announced an import tariff of NT$8 per kilogram on imported sugar (the current rate is NT$2), taking effect on July 1, 2026.

The user's question:
> "Sugar tariffs are going from NT$2 to NT$8. How much do I need to raise the price of a bubble milk tea? Will consumers buy less? How should I forecast the market changes ahead?"

Background figures:
- Current market equilibrium price: NT$65 per cup (500ml medium)
- Current monthly market volume: about 40 million cups (Taiwan-wide market)
- Sugar used per cup of bubble milk tea: about 20 grams
- About 60% of the sugar used in Taiwan's hand-shaken drinks is imported

---

## Analysis

### Step 1: Define the Market

- **Good**: Freshly made hand-shaken bubble milk tea in Taiwan (medium, 500ml)
- **Scope**: Taiwan national market, from Q3 2026

---

### Step 2: Identify the Shock

- **Event**: Import sugar tariff raised by NT$6/kg (from NT$2 → NT$8)
- **Curve affected**: **Supply curve**
  - Sugar is an input of hand-shaken drinks (input cost)
  - Higher input cost → supply curve shifts left (decreases)
- **Demand curve**: Unaffected (no change in consumer income, preferences or substitute prices)

---

### Step 3: Calculate the Supply Curve Shift (Cost Shock per Cup)

```
Sugar used per cup: 20 g = 0.02 kg
Share of imported sugar: 60%
Affected sugar per cup: 0.02 kg × 60% = 0.012 kg

Tariff increase: NT$6 / kg
Cost increase per cup: 0.012 kg × NT$6 = NT$0.072 ≈ NT$0.07 / cup
```

Leftward shift of the supply curve: **NT$0.07 / cup** (at every quantity level, the minimum price sellers are willing to accept rises by NT$0.07)

---

### Step 4: Estimate the Change in Equilibrium (Tax Incidence by Elasticity)

**Demand elasticity estimate** (hand-shaken drinks):
- Bubble milk tea is a non-essential good with substitutes (coffee, bringing your own water, other drinks)
- Estimated price elasticity of demand: `Ed ≈ -1.2` (slightly elastic)

**Supply elasticity estimate** (short run):
- Existing stores have fixed equipment, so short-run output can be expanded or reduced only to a limited extent
- Estimated price elasticity of supply: `Es ≈ 0.6` (relatively inelastic in the short run)

**Tax incidence formula**:
```
Buyer's share = Es / (Es + |Ed|) = 0.6 / (0.6 + 1.2) = 0.33
Seller's share = |Ed| / (Es + |Ed|) = 1.2 / (0.6 + 1.2) = 0.67
```

**Conclusion**:
- Of the NT$0.07 per-cup cost increase, sellers absorb about NT$0.047 and pass about NT$0.023 on to consumers
- The retail price is expected to rise by **NT$0.02–0.03 per cup** (a tiny amount, nowhere near enough to move a whole price step)

> **⚠️ Key insight**: This shock is far smaller than the industry's usual "minimum price adjustment unit" (NT$5). In the short run, "Pearl Era" **will not raise prices because of this tariff alone**, and will instead wait until accumulated costs reach a sufficient threshold.

---

### Step 5: Change in Quantity

```
Price increase of NT$0.023 → percentage rise = 0.023 / 65 = 0.035%
Change in quantity demanded = Ed × percentage rise = -1.2 × 0.035% = -0.042%
Decline in monthly market volume: 40 million × 0.042% ≈ 17,000 cups (whole market)
```

The effect on quantity is practically negligible.

---

## Result

# Supply-Demand Analysis: Taiwan Hand-Shaken Bubble Tea Market (Import Sugar Tariff Increase)

## Market Definition
- **Good**: Freshly made hand-shaken bubble milk tea (medium, 500ml)
- **Scope**: Taiwan national market, 2026 Q3

## Shock Identification
- **Event**: Import sugar tariff NT$2→NT$8 (+NT$6/kg), effective 2026-07-01
- **Affected curve**: Supply curve
- **Direction**: Left shift (supply decreases)
- **Mechanism**: Input costs rise, so sellers need a higher price at the same output to maintain profit; the supply curve shifts up by NT$0.07/cup

## Equilibrium Impact
|  | Before | After | Change |
|---|--------|-------|--------|
| Price | NT$65.00 | NT$65.02 | ↑ NT$0.02 |
| Quantity (monthly) | 40 million cups | 39.98 million cups | ↓ about 17,000 cups |

## Analysis

The direct impact of this tariff increase on the hand-shaken drink market is **extremely limited**:

1. **Cost shock per cup is only NT$0.07**: Sugar is only a small part of the ingredients in each cup, and imported sugar accounts for only 60% of it. Once diluted, the tariff shock is far below the industry's actual price-adjustment threshold (NT$5).

2. **Sellers absorb most of the cost**: Because short-run supply elasticity (0.6) is lower than demand elasticity (1.2), sellers bear about 67% of the tax burden. Profit margins are squeezed slightly, but not enough to trigger a price change.

3. **Long-run effects need to be reassessed**: If other cost shocks pile up in the same period (higher raw material prices, minimum wage increases), the cumulative effect may cross the price-increase threshold. Long-run supply elasticity is higher (sellers can adjust recipes or find alternative sugar sources), so the pass-through share may fall.

4. **Recommendations for "Pearl Era"**:
   - Short term: No need to adjust prices; monitor the sugar share of usage and evaluate the feasibility of alternative sweeteners
   - Medium term: If there are other cost pressures during the year, fold the tariff cost into the annual price increase
   - Supplier negotiation: Lock in domestic sugar mill quotas or sign forward contracts early to hedge against import sugar price volatility

---

> **Gotcha reminder**: The user's original question, "How much should I raise prices when the tariff goes up?", carries a flawed assumption that "cost increase = price increase". A correct analysis uses elasticity to work out the share consumers actually bear, rather than passing the entire cost increase straight through.
