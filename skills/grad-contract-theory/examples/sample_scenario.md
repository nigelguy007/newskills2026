# Example: SaaS Sales Rep Compensation Design at Meridian Analytics

## Scenario

Meridian Analytics (B2B SaaS, $40M annual revenue) is redesigning the compensation structure for its enterprise sales reps. The current plan is a fixed base salary of $120K, plus a $30K bonus paid when the quarterly quota is met. The problem: senior AEs (account executives) complain that the bonus design is unfair, and several star sellers visibly slow down once they hit quota (suspected ratchet effect). The Head of Sales has asked for an analysis: does the current contract create incentive distortions? How should it be redesigned?

Additional information:
- AEs are responsible for both **new business** (new logo) and **renewals/expansion**, the latter being harder to quantify
- The sales cycle is 3–9 months, and performance is noisy (large epsilon)
- The company is under retention pressure: competitors are poaching with a $140K base salary

## Analysis

### Step 1 — Classify the Information Problem

**Type: Moral hazard + multi-tasking**

| Dimension | Description |
|------|------|
| Hidden action | Meridian cannot observe how much time an AE allocates to new logo vs. expansion |
| Signal noise | Quarterly performance = true effort + market volatility, with low R² |
| Multi-tasking distortion | The bonus is tied only to new logo ARR, so expansion effort is sacrificed |

Principal = Meridian (risk-neutral)  
Agent = AE (risk-averse, utility function u(w) = w − c(e), c'' > 0)  
Hidden variable = effort allocation vector e = (e_new, e_expansion)

---

### Step 2 — Specify Constraints

**Constraint analysis implied by the current contract:**

| Constraint | Current state | Problem |
|------|----------|------|
| IC (new logo) | Holds before quota is met; fails after quota is met | The binary bonus drives the incentive to zero once quota is hit |
| IC (expansion) | **Not designed**: no incentive for expansion | Holmstrom multi-tasking theorem: measurable tasks are over-incentivized, unmeasurable tasks are neglected |
| IR / PC | $120K base < competitor's $140K | The retention IR constraint is tightening, and the company must pay extra rent |
| Limited Liability | AEs cannot pay a negative bonus | LL is binding, and the agent retains an information rent |

**Ratchet effect diagnosis:**  
Slowing down after hitting the quarterly quota → confirmed. The current contract is static, but Meridian refers to this year's performance when setting next year's quota. The rational AE's optimal strategy: after hitting quota in Q3, push the pipeline into Q1 to avoid raising the baseline.

---

### Step 3 — Solve the Optimal Contract

#### 3a. Handling Multi-tasking (Holmstrom-Milgrom 1991)

Holmstrom-Milgrom multi-tasking theorem: if task 2 (expansion) is hard to measure,  
the optimal contract **lowers** the incentive intensity on task 1 (new logo) rather than raising it.

→ The problem cannot be solved simply by raising the new logo commission rate.

**Solution: build a composite performance index**

```
Performance Score = 0.60 × (New ARR / Quota) + 0.40 × (Net Revenue Retention)
```

- New ARR quota: based on territory potential and partially decoupled from historical performance (resolves the ratchet)
- NRR (Net Revenue Retention): jointly confirmed with CS (Customer Success), computed on a rolling 12-month basis
- Both signals are informative about overall effort, consistent with the Holmstrom informativeness principle

#### 3b. Replace the Binary Threshold with a Continuous Bonus Curve

**Current (binary bonus):**
- < 100% quota → $0 bonus
- ≥ 100% quota → $30K bonus

**New design (piecewise linear, preserving LL):**

| Performance Score | Bonus calculation |
|-------------------|----------|
| 0% – 50% | $0 (base salary protection, LL binding) |
| 50% – 100% | $0.40 × (score − 50%) × $100K = $400 per 1% |
| 100% – 150% | 2× accelerator: $800 per 1%, capped at $60K |
| > 150% | Uncapped, continuing at $600 per 1% (to prevent excessive risk-taking) |

**Base salary adjustment:** raise to $130K (narrowing the gap with the competitor's $140K and ensuring the IR constraint is not violated)

#### 3c. Resolving the Ratchet Effect

Quota setting changes to:
- 70% weight: territory-based model (number of customers × ARPU × penetration rate)
- 30% weight: rolling average of the previous two years' performance

This makes the quota determined mainly by observable territory characteristics, reducing the AE's incentive to strategically depress performance.

---

### Step 4 — Assess Completeness and Renegotiation

**Contract completeness:**  
A sales contract is an **incomplete contract**: it is impossible to specify in advance all market conditions (competitor price cuts, customer budget freezes).

Hart residual control rights recommendations:  
- Give AEs the right to request a quota adjustment in "special circumstances" (force majeure clause), subject to manager approval
- This design protects the AE's relationship-specific investments (customer relationships) and encourages a long-term orientation

**Renegotiation-proofness:**  
The continuous bonus curve plus the NRR metric makes the contract hard to renegotiate strategically mid-period, because both signals are updated continuously.

---

## Result

```markdown
## Contract Design Analysis: Meridian Analytics AE Compensation

### Information Problem
- **Type**: Moral hazard + Multi-tasking
- **Principal**: Meridian Analytics (risk-neutral)
- **Agent**: Account Executives (risk-averse)
- **Hidden variable**: Effort allocation between new logo acquisition vs. expansion/retention

### Constraints
| Constraint              | Expression                                         | Binding? |
|-------------------------|----------------------------------------------------|----------|
| Incentive Compatibility | AE prefers (e_new, e_expansion) > shirking          | Fails post-quota under current design |
| Participation (IR)      | E[w] ≥ $140K outside option                        | Tight; requires $130K base |
| Limited Liability       | w(x) ≥ 0 for all outcomes                          | Yes — clamps downside |

### Optimal Contract Structure
- **Fixed component**: $130K base salary（+$10K vs. current，protect IR）
- **Variable component**: Piecewise linear bonus on composite score (60% New ARR / 40% NRR)；range $0–$60K standard，uncapped accelerator above 150%
- **Informativeness**: Both new ARR and NRR are informative signals of the full effort vector; using only new ARR violates the informativeness principle for expansion effort

### First-Best vs. Second-Best Gap
- **First-best outcome**: AE exerts optimal effort on both tasks; principal observes effort directly and pays fixed wage; zero efficiency loss
- **Second-best distortion**: AE still bears income risk (NRR has noise from macro churn); expansion effort slightly under-incentivized vs. first-best due to measurement lag
- **Welfare loss**: Estimated 8–12% of potential expansion ARR per year, offset by elimination of post-quota sandbagging (~15% pipeline shift observed in Q3 data)

### Recommendation
1. **Adopt composite score** immediately for Q3 cycle — NRR data already exists in Salesforce/Gainsight
2. **Transition bottom 20% AEs** on enhanced PIP track (LL still holds, no clawbacks)
3. **Decouple quota from personal history** — territory model reduces ratchet incentive within 2 quarters
4. **Add relational contract layer**: quarterly calibration meeting where AE can flag territory anomalies (incomplete contract residual control)
5. **Monitor for crowding-out**: if NRR improves but new logo drops >10%, rebalance composite weights
```

**Expected effects:**
- Eliminates Q3 pipeline sandbagging, with Q4 new business projected to rise by $1.2–1.8M
- Expansion ARR rises with the NRR incentive, with net dollar retention projected to improve from 108% → 113%
- AE attrition falls (IR constraint satisfied), saving roughly $200K/year in recruiting costs
