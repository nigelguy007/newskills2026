---
name: biz-management-accounting
description: 'Covers internal management accounting tools: activity-based costing with cost pools and drivers, price and usage variance breakdowns, transfer pricing methods and controllability-based performance evaluation. Use when the user asks "is this product really profitable", "how should divisions charge each other", or "why did costs overrun".'
metadata:
  category: WP-15 Business School—Finance
  tags:
  - management-accounting
  - cost-accounting
  - abc-costing
  - variance-analysis
  - transfer-pricing
  - responsibility-accounting
  - emba
  audience: Working students in Taiwan EMBA programs
license: MIT
---

## When to use

- Checking whether overhead allocation distorts product profitability
- Splitting a material cost overrun into price and usage variances
- Setting an internal transfer price between two business units

# Management Accounting Toolkit

## Positioning

**Management accounting ≠ financial accounting**: financial accounting serves external parties (shareholders, regulators, tax authorities), while management accounting serves internal ones (managers' decisions and performance evaluation). This skill focuses on four core tools to help EMBA students complete assignments on "cost analysis / variance review / internal pricing / departmental performance."

**Boundaries with existing Asgard skills**:
- `biz-financial-ratios` / `biz-dupont` / `data-financial-analysis` — external financial statement analysis
- `biz-breakeven` — break-even for a single product; does not handle multi-product cost allocation
- This skill — **internal management decisions**: manufacturing overhead allocation, budget-vs-actual variances, internal transactions, performance evaluation

## When to Use

**Trigger conditions**
- The case asks "is this product actually profitable?" or "is the cost allocation method fair?"
- A manufacturing case requires analysis of transfer pricing or responsibility centers
- A term report needs to evaluate departmental performance or diagnose the cost structure
- Management decision simulations (outsourcing decisions, product mix, resource allocation)

**Not applicable**
- External financial statement analysis → use `biz-financial-ratios`
- Company-wide break-even → use `biz-breakeven`
- Capital budgeting decisions → use `biz-dcf`
- Unit economics (customer acquisition / retention) → use `biz-unit-economics`

## IRON LAW — The Three Iron Laws of Management Accounting

```
IRON LAW 1: The cost allocation method determines decision quality
A wrong allocation method makes profitable products look unprofitable and unprofitable products look profitable.
Before adopting ABC, always ask: "Is the current cost system distorting product-line decisions?"
```

```
IRON LAW 2: No benchmark, no variance analysis
"Material costs overran by NT$3 million this month" means nothing.
It must be broken down into price variance × usage variance to identify who is responsible and what to improve.
```

```
IRON LAW 3: Performance evaluation may rely only on controllable costs
Evaluating managers on costs they cannot control = system failure + collapsed morale.
Responsibility accounting rests on the "controllability principle," and any performance system that violates it will inevitably produce distorted behavior.
```

## Rationalization Table — When Claude Thinks "This Case Is an Exception," Ask Yourself First

| What you might think | Why the Iron Law still applies |
|---|---|
| "The case only gives traditional cost data, so just use it" | Even with limited data, the conclusion must be flagged: "this cost system may distort product decisions"; silence = endorsement |
| "This month's variance is under 5%, no need to break it down" | The value of variance analysis lies in diagnosing responsibility, not in the amount; even small variances should be split into price × usage |
| "The boss wants to rank the plant manager by BU total profit, so just do it" | If it includes uncontrollable costs, the conclusion must note that "the evaluation is unfair"; the controllability principle does not bend |

## Four Core Tools

### Tool 1: ABC (Activity-Based Costing)

**Use for**: companies with multiple products / multiple processes / a high share of indirect costs, where traditional allocation (by labor hours or machine hours) distorts costs.

**Five-step method**
1. **Identify activities**: e.g., "machine setup," "quality inspection," "order processing"
2. **Assemble cost pools**: group manufacturing overhead by activity
3. **Select cost drivers**: number of setups, inspection hours, number of orders
4. **Calculate activity rates**: cost pool amount ÷ total driver volume
5. **Allocate to products**: driver volume consumed by the product × rate

**Key judgments**
- If the difference between traditional allocation and ABC exceeds 15%, product costs are severely distorted
- Small-volume customized products are often "under-costed" by traditional systems, while high-volume standard products are "over-costed"

### Tool 2: Variance Analysis

**Use for**: budget-vs-actual variance review, cost control, assigning responsibility

**Main variance types**

| Variance | Formula | Responsible party |
|---|---|---|
| Material price variance | (Actual unit price − standard unit price) × actual quantity | Purchasing department |
| Material usage variance | (Actual quantity − standard quantity) × standard unit price | Production department |
| Labor efficiency variance | (Actual hours − standard hours) × standard wage rate | Floor supervisor |
| Manufacturing overhead volume variance | (Budgeted capacity − actual capacity) × fixed overhead rate | Plant administration / senior management |
| Manufacturing overhead spending variance | Actual expense − budgeted expense | Plant administration |

**Analysis process**
1. Obtain the standard cost card and the actual figures
2. Break down each variance
3. Interpret: size of the variance, favorable / unfavorable, responsible department
4. Propose improvement actions

### Tool 3: Transfer Pricing

**Use for**: internal transactions between business units / profit centers within a group

**Comparison of four pricing methods**

| Method | Advantages | Disadvantages | Suitable when |
|---|---|---|---|
| Market price | Fair, incentive-compatible | Requires an active external market | The intermediate product has an external market |
| Cost-plus | Simple, easy to implement | The buyer faces no bargaining pressure | No external market price exists |
| Negotiated price | Fits the circumstances of both parties | Time-consuming, may be unfair | Both sides have comparable bargaining power |
| Dual pricing | Both buyer and seller are satisfied | Headquarters must cover the difference; accounting is complex | Strategically nurturing internal transactions |

**Decision tree**
- Is there an active external market? → **Market price**
- No external market, but the cost structure is transparent? → **Cost-plus** (the markup must be reasonable)
- Cost structure is opaque and both sides are evenly matched? → **Negotiated price** + a headquarters arbitration mechanism
- Is the internal transaction strategically significant (e.g., nurturing a new business unit)? → **Dual pricing**

**Tax note**: Multinational groups' transfer pricing must comply with the OECD arm's-length principle; in Taiwan, the Transfer Pricing Assessment Regulations (移轉訂價查核準則) apply.

### Tool 4: Responsibility Accounting

**Four types of responsibility centers**

| Type | Controllable variable | Evaluation metric | Typical unit |
|---|---|---|---|
| Cost center | Cost | Budget variance, unit cost | Plant administration, R&D |
| Revenue center | Revenue | Sales attainment rate | Sales team |
| Profit center | Revenue − controllable costs | Departmental profit | Business unit |
| Investment center | Profit + asset usage | ROI, RI, EVA | Subsidiary |

**Core debates on evaluation metrics**
- **ROI** (return on investment): simple, but leads to "rejecting investments that benefit the whole company yet lower this unit's ROI"
- **RI (residual income)**: profit − cost of capital × invested assets; resolves ROI's suboptimization problem
- **EVA**: an advanced version of RI that adjusts accounting items to bring it closer to economic reality

## Analysis Process (Integrating the Four Tools)

> Skip the steps that do not apply to the nature of the case; the following is the full set of candidate paths, not a checklist to run in full.

```
Problem diagnosis (what do you see in the case?)
    ↓
Choose the primary tool:
  Distorted product costs → ABC
  Large budget-vs-actual variance → Variance analysis
  Conflict between departments → Transfer pricing
  Dispute over the evaluation system → Responsibility center
    ↓
Apply the five-step method / the variance breakdown / the decision tree
    ↓
Tie back to the management issue (decision recommendations, system adjustments)
    ↓
Write into the EMBA case report
```

## Output Format

```markdown
# Management Accounting Analysis: {Company / Case Name}

## 1. Problem Diagnosis
- Problems with the current cost system / performance system
- Distortions caused to decisions

## 2. Tool Selection and Rationale
- Selected: {ABC / Variance analysis / Transfer pricing / Responsibility center}
- Reasons for not choosing the other tools

## 3. Analysis Results
### {Tool name}
{Tables, figures, breakdowns}

## 4. Management Implications
- Impact on product mix / pricing / investment decisions
- Recommendations for organizational structure / evaluation system

## 5. Implementation Recommendations
- Short term (within 3 months)
- Medium term (6–12 months)
- Long term (institutional adjustments)

## 6. Limitations and Further Analysis
- Assumptions and boundaries of this analysis
- Other frameworks recommended as extensions (e.g., BSC, EVA)
```

## Examples

### Correct application
**Scenario**: After a Taiwanese electronics OEM manufacturer adopted ABC, it found that the per-unit cost of "small-batch customized orders" was 42% higher than under the traditional system, while "high-volume standard orders" were 18% lower.

**Analysis**:
1. The traditional system allocated manufacturing overhead by direct labor hours → it did not reflect the actual consumption of "machine setup," "inspection," and "order processing"
2. Customized orders have small batch sizes but frequent setups → ABC reveals the true cost
3. Management implication: raise quotes on customized orders by 30–40%, or set a minimum order quantity threshold

**What it gets right**: it ties back to a decision (pricing adjustment) rather than stopping at the calculation.

### Incorrect application
- After calculating ABC, merely reporting "Product A's cost rose 20%" → violates Iron Law 1; no decision recommendation tied back
- In variance analysis, merely reporting "material costs overran by NT$5 million" → violates Iron Law 2; price / usage variances not broken down
- Evaluating a startup business unit with the "group average cost of capital" → violates Iron Law 3; does not reflect that unit's risk structure

## Gotchas

- **ABC over-engineering**: more than 20 activity categories makes the cost of maintaining the system exceed the value of the information. For EMBA case work, 5–8 activities are enough.
- **Outdated standard costs**: when standards are not updated, variance analysis misreads "errors in the standard" as "poor execution." Review them at least every six months.
- **Transfer pricing can distort behavior**: under cost-plus, the supplying unit may "inflate costs"; under market price, it may "refuse internal transactions and prioritize external sales." Be careful about backfiring effects when pairing with KPIs and compensation.
- **Responsibility centers are not independent kingdoms**: emphasizing controllability does not mean encouraging parochialism. Maximizing departmental profit often sacrifices group interests, so pair it with a BSC or strategy map.
- **The ROI denominator trap**: as the book value of assets declines with depreciation, ROI rises naturally, creating the illusion that "old plants have great ROI." RI / EVA can mitigate this but cannot fully solve it.
- **Management accounting data lacks credibility**: because it is used internally and not audited, managers often "dress it up" to influence evaluations. System design must include integrity mechanisms (e.g., cross-audits, job rotation).

## References

- ABC theory and evolution: Kaplan & Anderson's Time-Driven ABC → see `references/abc-evolution.md`
- Transfer pricing and tax practice in Taiwan's manufacturing industry → see `references/tw-transfer-pricing.md`
- Instructor preferences (case orientation by school's EMBA program) → see `references/emba-teaching-preferences.md`
- Additional extensions: for EVA, see the official Stern Stewart documentation; for BSC, see Asgard `biz-bsc`

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
