# Example: Make-or-Buy Decision for an AI Inference Chip Test Process

## Scenario

**Company**: Nexora Semiconductor (pseudonym), a mid-sized Taiwanese IC design company that has been in volume production of its edge AI inference chip (EdgeMind-3) since 2025.

**Problem**: Nexora currently outsources chip final test (Final Test) to a third-party test house, Alphatest. EdgeMind-3 has a custom sparse compute unit, so Nexora engineers and Alphatest had to co-develop the test program, which took 6 months. Alphatest handles only one Nexora product per year, but customers are now asking for shipment lead times to be cut to 3 weeks (previously 8 weeks).

The VP of Operations asks: "Should we buy equipment and build our own test line, or keep outsourcing to Alphatest? If we keep outsourcing, how should we negotiate the contract terms?"

---

## Analysis

### Step 1: Assess Asset Specificity (the primary judgment variable)

**Human asset specificity: high**
The sparse-compute test vectors for EdgeMind-3 were designed by Nexora's in-house architects. Alphatest had to assign 2 engineers to 6 months of training before they could operate them. Outside Nexora's context, most of this knowledge loses its value.

**Physical asset specificity: medium to high**
EdgeMind-3 requires ATE (Automated Test Equipment) fitted with a custom load board and special probe cards. The NRE cost is about NT$8 million per set, and the specifications were designed exclusively by Nexora. If Alphatest lost Nexora's orders, its equipment utilization would drop sharply.

**Temporal specificity: high**
Customers require a 3-week lead time, and test capacity cannot be substituted outside the shipment window. If Alphatest has a scheduling conflict or an equipment failure, the cost of missed delivery falls directly on Nexora.

**Overall assessment: asset specificity → high (signals hierarchy)**

---

### Step 2: Assess Uncertainty

**Technological uncertainty: high**
EdgeMind-3 is revised every 12–18 months (die shrink + new sparse algorithms), and every revision requires the test program to be rewritten. It is hard for a contract to specify in advance the test specifications and rates two years out.

**Behavioral uncertainty (opportunism risk): medium to high**
Once Alphatest holds Nexora's test know-how, it may offer similar services to competing chip makers, or use switching costs to demand price increases during negotiations. In 2024, a rate negotiation broke down once, and Nexora ultimately gave in to an 18% increase.

**Market uncertainty: medium**
AI chip market demand is volatile, and quarterly shipment volumes can differ by ±40%, which makes fixed capacity planning difficult.

**Overall assessment: uncertainty → high**

---

### Step 3: Assess Frequency

EdgeMind-3 ships every quarter, test schedules are adjusted in 2–3 batches per month, and test terms must be renegotiated within each 18-month revision cycle. This is a **high-frequency, ongoing transaction**, so governance costs can be spread across many transactions, which supports building a more formal governance structure.

**Overall assessment: frequency → high**

---

### Step 4: Mapping to a Governance Structure

| Dimension | Assessment | Signal |
|-----------|-----------|--------|
| Asset specificity | High (human + physical + temporal) | → Hierarchy |
| Uncertainty | High (technological + behavioral) | → Hierarchy |
| Frequency | High | → Formal governance is worth the investment |

**Pure TCE prediction: Hierarchy (build an in-house test line)**

However, Nexora's annual revenue is currently NT$1.2 billion. Building a full in-house Final Test line (4 ATE units + a facility) would require initial capital expenditure of about NT$350 million, or 29% of annual revenue, so the financial constraint is significant. This is a **boundary condition**: TCE points to hierarchy, but the capital constraint makes pure hierarchy infeasible in the short term.

**Revised recommendation: Hybrid governance with explicit safeguards**

---

### Step 5: Designing Hybrid Safeguards

Because both asset specificity and uncertainty are high, the hybrid contract must build in the following protections:

1. **Dedicated capacity clause**: The contract specifies that Alphatest reserves 2 machines exclusively for Nexora, which may not be opened to outside scheduling. Nexora pays a monthly reservation fee of NT$800,000 as a "hostage" (deposit).

2. **IP isolation clause**: All of Nexora's test programs and load board design documents are classified as Nexora property. Alphatest engineers sign non-disclosure agreements and are barred from taking on direct competitors of EdgeMind (clearly defined, excluding chips with similar sparse-compute architectures).

3. **Rate lock + inflation adjustment formula**: The base rate is locked for 2 years, with adjustments capped at CPI + an equipment depreciation index, removing the bargaining risk that comes with behavioral uncertainty.

4. **Preserved switching path (partial insourcing option)**: Nexora purchases 1 ATE unit as an engineering validation station and trains 3 in-house test engineers. If Alphatest breaches the SLA more than 2 times per year, Nexora can shift to 70% in-house testing within 6 months.

5. **SLA + penalty clause**: Delivery later than 3 weeks triggers a daily penalty of 0.5% of the order value, capped at 10%.

---

## Result

```markdown
## TCE Governance Analysis: Nexora EdgeMind-3 Final Test

### Transaction Profile
| Dimension | Assessment | Evidence |
|-----------|-----------|----------|
| Asset Specificity | High — human (6-month training) + physical (NT$8M NRE custom load board) + temporal (3-week lead-time window) | Test program development history, equipment specifications |
| Uncertainty | High — technological (18-month revision cycle) + behavioral (2024 rate negotiation breakdown, risk of leakage to competitors) | Product roadmap, contract negotiation records |
| Frequency | High — multiple batches per month, shipments every quarter | Production scheduling data |

### Governance Recommendation
- **Recommended structure**: Hybrid (long-term dedicated contract + partial in-house capability)
- **Rationale**: Pure hierarchy is the TCE-optimal solution, but NT$350M in capex, equal to 29% of annual revenue, makes it infeasible given the financial constraint. Pure market would expose Nexora to hold-up risk, because asset specificity is high and Alphatest could lock Nexora in. A hybrid uses contractual safeguards to replicate the protection hierarchy provides.
- **Required safeguards**:
  1. Dedicated capacity clause (monthly reservation fee NT$800K)
  2. IP isolation + non-compete clause for competitors
  3. Rate lock for 2 years (capped by a CPI-linked formula)
  4. In-house ATE × 1 unit + 3 engineers (partial insourcing option)
  5. SLA penalty of 0.5% per day

### Risk of Misalignment
- **Current governance**: Hybrid (but without safeguards, close to pure market)
- **Foreseeable inefficiencies**:
  - Hold-up risk: Alphatest has already used switching costs to raise prices by 18%, and the next revision negotiation will replay this
  - Temporal specificity is unprotected: scheduling conflicts directly cause missed customer delivery dates
  - IP leakage paths are not closed: test know-how may flow to competitors
- **Corrective path**: Sign the hybrid contract described above; if the SLA is breached 2 or more times within 18 months, start an in-house build evaluation (by then, accumulated in-house capability will lower the capex threshold)
```
