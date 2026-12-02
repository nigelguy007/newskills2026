# Example: ABC (Activity-Based Costing) Analysis for a Wafer Foundry

> This example is a hypothetical case used to demonstrate the ABC analysis process. For real cases, rely on the materials provided by your instructor.

## Case Background

"Xuguang Semiconductor" (旭光半導體) is a mid-sized wafer foundry in Taiwan. In 2025 it ran into a contradiction:
- The financial statements show a gross margin of 28%, higher than its peers
- The sales department complains that "the more large-customer orders we take, the more overall profit declines"
- The R&D department reports that small-volume trial production orders have the highest profit margin

The CEO suspects a problem with the cost allocation system and has asked for ABC to be used to re-examine product costs across the three major customer groups.

## Current System

Manufacturing overhead of NT$ 1.2 billion is allocated by "machine hours":
- Total machine hours: 6 million hours
- Allocation rate: NT$ 200 per machine hour

| Customer Group | Revenue (NT$ 100M) | Machine Hours (10,000) | Traditional Allocated Overhead (NT$ 100M) | Traditional Gross Margin |
|---|---|---|---|---|
| A (high-volume standard process) | 30 | 400 | 8.0 | 32% |
| B (mid-volume, high-mix) | 15 | 150 | 3.0 | 25% |
| C (low-volume custom trial production) | 5 | 50 | 1.0 | 26% |

## ABC Analysis

### Step 1: Identify Activities

- Wafer exposure (machine running)
- Mask changeover (triggered when a product line is switched)
- Quality inspection (triggered per batch)
- Engineering support (custom process development)
- Order processing (triggered per order)

### Steps 2–4: Cost Pools, Drivers, Rates

| Activity | Cost Pool (NT$ 100M) | Driver | Total Driver Volume | Rate |
|---|---|---|---|---|
| Wafer exposure | 5.0 | Machine hours | 6 million | NT$ 83/hour |
| Mask changeover | 2.5 | Number of changeovers | 5,000 | NT$ 50,000/changeover |
| Quality inspection | 1.8 | Inspection batches | 12,000 batches | NT$ 15,000/batch |
| Engineering support | 2.0 | Engineering hours | 40,000 hours | NT$ 5,000/hour |
| Order processing | 0.7 | Number of orders | 3,500 orders | NT$ 20,000/order |
| **Total** | **12.0** | | | |

### Step 5: Allocation to Customer Groups

| Customer Group | Machine Hours | Changeovers | Inspection Batches | Engineering Hours | Orders | ABC Manufacturing Overhead (NT$ 100M) |
|---|---|---|---|---|---|---|
| A | 4 million | 800 | 2,000 | 5,000 | 500 | 3.32 + 0.40 + 0.30 + 0.25 + 0.10 = **4.37** |
| B | 1.5 million | 1,800 | 4,000 | 12,000 | 1,500 | 1.25 + 0.90 + 0.60 + 0.60 + 0.30 = **3.65** |
| C | 0.5 million | 2,400 | 6,000 | 23,000 | 1,500 | 0.42 + 1.20 + 0.90 + 1.15 + 0.30 = **3.97** |

### Recalculated Gross Margin

| Customer Group | Revenue | ABC Cost | ABC Gross Margin | Traditional Gross Margin | Difference |
|---|---|---|---|---|---|
| A | 30 | 4.37 | **42.6%** | 32% | +10.6pp |
| B | 15 | 3.65 | **21.3%** | 25% | −3.7pp |
| C | 5 | 3.97 | **−10.4%** | 26% | −36.4pp |

## Management Implications

1. **Customer C is actually losing money heavily**: Although small-volume custom work uses few machine hours, it consumes a great deal of changeover, inspection and engineering support, and traditional allocation completely underestimates this
2. **Customer A's profit contribution is underestimated**: The company should actively pursue similar orders, or test the market by raising prices for similar customers
3. **Pricing recommendations**:
   - Customer C: quotes must rise by 40%, or a minimum order quantity of 50,000 wafers should be set
   - Alternatively: price C's "engineering support fees" separately (NAV pricing)
4. **Organizational implications**: If the sales bonus scheme is based mainly on "revenue," it will keep encouraging the acceptance of loss-making orders; it should be changed to "ABC gross profit"

## Next Questions for the CEO

- Which Customer C accounts are "strategic customers" (for example, new customers who may scale up in the future)? They should be treated differently from loss-making orders
- Why has Customer B's gross margin fallen: is the cost structure genuinely this way (high variety), or could changeover costs be reduced by consolidating processes?
- Should the ABC analysis be extended to the "product line" level rather than only the "customer group" level?

## Limitations

- ABC rates vary with capacity utilization; this analysis uses annual averages and must be recalculated when the business cycle fluctuates
- The "engineering support" cost pool allocates 58% to Customer C; if engineering hours are not logged accurately, the cost estimate for Customer C could be substantially off
- This analysis does not include opportunity cost (for example, which orders could have used that capacity if Customer C's orders were declined)
