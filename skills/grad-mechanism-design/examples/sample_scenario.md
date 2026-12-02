I'm writing the example directly from the content and format of SKILL.md.

```markdown
# Example: Cloud GPU Capacity Auction at ApertureCloud

## Scenario

ApertureCloud is a Taiwanese IaaS provider that releases a batch of H100 GPU cluster capacity each month (this month: 120 GPU-hours) for enterprise customers to bid on. Allocation is currently first-come, first-served, but marketing director Irene reports that high-value customers often cannot get resources. Sales lead Jason worries that switching to an open-outcry auction would scare off small and mid-sized customers.

Engineer David has been assigned to design a new allocation mechanism with these goals:
1. **Maximize allocation efficiency** (resources go to the users who value them most)
2. **Do not systematically exclude small and mid-sized customers** (individual rationality constraint)
3. **ApertureCloud itself must not lose money** (budget balance)
4. **Users cannot profit by misreporting their needs** (incentive compatibility)

The enterprise customers bidding fall into three types (grouped by training workload):
- **Large AI labs** (type H): private valuation $8,000/100 GPU-hours, prior probability 30%
- **Mid-sized SaaS companies** (type M): private valuation $4,500/100 GPU-hours, prior probability 50%
- **Startup teams** (type L): private valuation $2,000/100 GPU-hours, prior probability 20%

David's initial proposal is a **multi-unit uniform-price auction**, in which winners all pay the highest losing bid. Evaluate this proposal and give a final recommendation.

---

## Analysis

### Step 1 — Define the Design Problem

| Element | Content |
|------|------|
| **Agents** | N enterprise customers, each knowing its own type (H/M/L) and knowing only the prior distribution over others' types |
| **Type space** | $\theta_i \in \{2000, 4500, 8000\}$, quasi-linear utility: $u_i = \theta_i \cdot x_i - t_i$ |
| **Outcome space** | Allocation vector $x \in \{0,1\}^N$ (each unit is 100 GPU-hours), total $\sum x_i \leq 120$ units |
| **Objective** | Primary: social efficiency (maximize $\sum \theta_i x_i$); secondary: positive revenue (budget balance) |

### Step 2 — Applying the Revelation Principle

David's uniform-price auction is an indirect mechanism. By the revelation principle, the equivalent direct mechanism is: each customer submits a reported valuation $\hat{\theta}_i$, and the mechanism allocates and computes transfer payments based on the reports.

**Equivalent direct-mechanism conversion**:
- **Allocation rule**: Sort by reported valuation from highest to lowest and allocate in order until capacity is exhausted
- **Payment rule** (if using Vickrey-Clarke-Groves / VCG): $t_i = \sum_{j \neq i} \theta_j x_j^{-i} - \sum_{j \neq i} \theta_j x_j$, i.e., each winner pays the "externality it imposes on others"

**The problem with the uniform-price auction**: In multi-unit auctions, the uniform-price auction creates a "demand reduction" incentive for bidders with large demand: large customers have an incentive to understate the quantity they need in order to push down the equilibrium price.

> **Conclusion**: David's proposal **does not satisfy DSIC** (dominant-strategy incentive compatibility) in the multi-unit setting.

### Step 3 — Constraint Verification

**Comparing three alternatives**:

**Option A: Uniform-price auction (David's original proposal)**

A concrete numerical illustration of the demand-reduction problem: suppose two H-type customers each need 60 units, and the 120-unit capacity exactly satisfies both. If they bid honestly at $8,000, the highest losing bid is the top M-type bid of $4,500, so each pays $4,500 × 60 = $270,000.

But if one H-type customer misreports that it needs only 30 units, the other H-type gets 60 units and the misreporter gets 30 units, with the remaining 30 units going to an M-type customer at $4,500. The equilibrium price is still $4,500, and the misreporter pays $135,000 instead of $270,000, a significant gain from deviating.

**Option B: VCG mechanism (Vickrey-Clarke-Groves)**

Each winner pays the external cost its allocation imposes on others' utility. Verified with a simplified three-type case:

- Suppose there is 1 H-type, 2 M-types, and 1 L-type bidding for 2 units (simplified for illustration)
- Efficient allocation: H and M₁ each get 1 unit
- VCG payment (H-type): if H is excluded, M₁ and M₂ each get 1 unit, and M₂'s utility = $4,500; once H is included, M₂ is shut out and loses $4,500. So the H-type pays $4,500 (not its valuation of $8,000)
- VCG payment (M₁): if M₁ is excluded, H and M₂ each get 1 unit, and M₂ gets utility of $4,500; once M₁ is included, M₂ is shut out and loses $4,500. M₁ pays $4,500 (equal to its valuation)

VCG **is DSIC**: whatever others bid, truthful reporting is a dominant strategy, because the payment depends only on others' reports.

**Option C: Myerson optimal mechanism (revenue maximization)**

To look after small and mid-sized customers (avoiding systematic exclusion), switch to a Myerson optimal auction: introduce the "virtual valuation" $\psi(\theta) = \theta - \frac{1-F(\theta)}{f(\theta)}$, allocate only to agents with positive virtual valuation, and set a reserve price.

Approximating with a uniform distribution:
- H-type virtual valuation: $8000 - \frac{0.70}{f_H}$; since the H-type distribution is discrete, direct calculation gives $\psi_H \approx \$6,333$ (positive, so it wins)
- M-type virtual valuation: $4500 - \frac{0.20}{f_M}$, $\psi_M \approx \$3,600$ (positive, so it wins)
- L-type virtual valuation: $2000 - \frac{0.00}{f_L}$; if there is no lower type below it, $\psi_L = \$2,000$ (it may still win, depending on parameters)

The Myerson mechanism **sacrifices some efficiency in exchange for higher revenue**, but individual rationality can still be satisfied (just set a sensible reserve price).

### Step 4 — Myerson-Satterthwaite Impossibility Check

This scenario has multiple buyers (N > 2) and a single seller, so it **does not fall directly within the scope of the bilateral-trade Myerson-Satterthwaite theorem**. Therefore, in a multi-buyer auction, efficiency + IR + IC + budget balance can be satisfied simultaneously (the seller earns positive revenue). VCG achieves efficiency and satisfies all constraints, but **cannot guarantee revenue maximization**.

---

## Result

```markdown
## Mechanism Design Analysis: ApertureCloud GPU Capacity Auction

### Design Problem
- **Agents**: Enterprise customers (three types: H/M/L), each knowing its own valuation but not others' types
- **Type space**: θ ∈ {$2,000, $4,500, $8,000} per 100 GPU-hours, prior probabilities (20%, 50%, 30%)
- **Outcome space**: Discrete allocation, total ≤ 120 GPU-hours
- **Objective**: Primary: allocation efficiency; secondary: positive revenue, participation by small and mid-sized customers

### Proposed Mechanism (Recommend VCG)
- **Allocation rule**: Sort by reported valuation and allocate from highest to lowest until capacity is exhausted (efficient allocation)
- **Payment rule**: Each winner pays the "utility loss of the remaining agents" caused by its presence
  - That is: $t_i = \sum_{j \neq i} \hat{\theta}_j x_j^{*,-i} - \sum_{j \neq i} \hat{\theta}_j x_j^{*}$

### Constraint Verification
| Constraint               | Satisfied? | Notes |
|--------------------------|------------|-------|
| Incentive Compatibility  | ✅ Yes (DSIC) | Truthful reporting is a dominant strategy, regardless of others' behavior |
| Individual Rationality   | ✅ Yes      | Winners pay ≤ their true valuation, so utility ≥ 0 |
| Budget Balance           | ✅ Yes (weak) | Seller does not lose money (VCG payments ≥ 0), but maximum revenue is not guaranteed |

### Impossibility Trade-offs
This scenario (multiple buyers, single seller) **can satisfy efficiency, IR, IC, and budget balance simultaneously**, and does not trigger the Myerson-Satterthwaite impossibility theorem (which concerns bilateral trade with private valuations).

If ApertureCloud instead pursues **revenue maximization**, it should switch to the Myerson optimal mechanism: introduce virtual-valuation screening and set a reserve price, sacrificing some efficiency to raise expected revenue. The choice between efficiency-oriented (VCG) and revenue-oriented (Myerson) designs is a **policy judgment for the designer**, not a technical question.

### Recommendation
**Adopt the VCG mechanism in place of the uniform-price auction.**

David's original proposal (uniform-price auction) does not satisfy DSIC in the multi-unit setting: large customers have an incentive to understate their reported demand. VCG fixes this problem, and implementation requires only:
1. Collect sealed bids
2. Sort by bid and allocate efficiently
3. Charge each winning unit at the "highest losing bid" (in the simplified version with one unit per customer, VCG = second-price)

Protection for small and mid-sized customers (L-type): VCG itself does not discriminate by size. A small customer wins as long as its valuation is competitive, and it pays less than its valuation, so it will not be excluded by "overcharging". If policy requires guaranteeing a certain share of capacity for small and mid-sized customers, a reserved quota should be written explicitly into the allocation rule (this is a policy add-on, not an IC issue of the mechanism itself).
```

**Note — key points David should explain to management**:
- The revelation principle guarantees that "truthful reporting is the optimal strategy", but it does not guarantee that the mechanism is simple to operate in practice; if customers do not understand VCG's payment logic, it should be accompanied by clear documentation
- If the auction later becomes repeated (once a month), agents' cross-period learning and the possibility of collusion must be considered; single-period DSIC does not guarantee long-run robustness
```
