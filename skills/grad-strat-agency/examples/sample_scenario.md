# Example: CEO Incentive Plan Redesign at a SaaS Startup

## Scenario

**NovaSphere** is a Taiwanese B2B SaaS company that closed a NT$120 million Series A in 2021, led by the venture fund **Apex Ventures** (35% stake). Founder and CEO Chen Ming-che holds 28%, the employee stock ownership trust (ESOP) holds 12%, and the remaining 25% is held by retail angel investors.

The company reached ARR of NT$80 million in 2025, but its growth rate has slid from 45% to 18% over the last two quarters. Apex board director Lisa Wang has noticed several anomalies:

1. Chen Ming-che pushed the compensation committee for a large increase in his fixed salary (from NT$2.8 million to NT$4.2 million), citing "market rates"
2. The sales expense ratio rose from 22% to 31%, yet new-customer ARR grew by only NT$6 million
3. The monthly board report is "always upbeat," and the loss of key customers only surfaces in the quarterly report
4. Chen Ming-che has started interviewing for CXO roles at other companies (according to headhunter chatter)

Lisa has asked an internal Apex consultant to diagnose: **Is this a capability problem or an incentive alignment problem? How should the governance structure be redesigned?**

---

## Analysis

### Step 1 — Identify the Principal-Agent Relationships

NovaSphere has a **multi-layered principal-agent** structure:

| Principal | Agent | Delegation | Key Conflict |
|-----------|-------|-----------|--------------|
| Apex Ventures (VC) | Chen Ming-che (CEO) | Day-to-day operations and growth | Chen's preference for cash salary vs. the VC's IRR maximization |
| All shareholders | Chen Ming-che (CEO) | Long-term shareholder value creation | CEO's perquisite consumption and risk-averse tendencies |
| Board of directors | Management team | Executing strategy, reporting accurately | Information filtering, polishing of monthly reports |
| Chen Ming-che | Head of Sales | New customer acquisition | Inflated sales expenses, opaque conversion rates |

**Analytical focus**: the principal-agent problem between Apex (principal) and Chen Ming-che (agent).

---

### Step 2 — Diagnose the Type of Agency Problem

**Primary problem: Moral Hazard**

After the contract was signed, Chen Ming-che's day-to-day decisions cannot be fully observed by Apex:
- **Unobservable actions**: how much time Chen devotes to growth strategy vs. personal career positioning; the actual logic behind sales expense allocation
- **Observable outcomes**: ARR, growth rate, cash burn, but these lag by 6-9 months

**Secondary problem: Information asymmetry (hidden information)**

- Chen Ming-che has advance knowledge of customer churn and pipeline health
- The structure of the monthly board report is controlled by management, so key signals are disclosed late
- This is a classic pattern of "commit upfront, conceal afterward"

**Not an adverse selection problem**: Chen Ming-che's capability can be verified from his track record over the two years before the Series A. The problem arose during contract performance, not from hidden information at the time of hiring.

---

### Step 3 — Assess the Degree of Information Asymmetry

| Metric | Observability | Current Monitoring | Gap |
|------|---------|---------|------|
| ARR / MRR | High (system data) | Monthly report | Reported with a lag |
| New customer win rate | Medium (CRM) | Not required | Not tracked |
| Early churn signals | Low (NPS, support tickets) | None | Severe gap |
| CEO time allocation | Extremely low | None | Cannot be quantified |
| Sales expense structure | Medium (expense detail) | Quarterly disclosure | Insufficient granularity |

**Conclusion**: The degree of information asymmetry is high. Current monitoring focuses on outcomes and lacks leading indicators.

---

### Step 4 — Design Governance Mechanisms

#### 4a. Problems with the Existing Incentive Structure

- Fixed salary is too large a share (about 72% of total compensation), which lowers the marginal return on effort
- Stock options have a 4-year vesting period with a 1-year cliff; the cliff has already passed and sunk costs are high, so the cost to Chen of leaving is small
- There is no short-term performance bonus tied to specific KPIs

#### 4b. Redesigned Mechanisms

**Mechanism 1: Restructuring Incentives Around Outcomes (Outcome-based Contract)**

| Compensation Item | Old Structure | New Structure | Design Logic |
|---------|--------|--------|---------|
| Fixed salary | NT$4.2 million | NT$3.2 million (raise frozen) | Reduce preference for guaranteed cash |
| Short-term bonus | None | Up to NT$1.6 million, tied to ARR attainment rate + Net Revenue Retention | Align quarterly behavior |
| Stock options | 3 years of vesting remaining | Additional NT$12 million of new options, strike price = last round valuation, 4-year vesting + 1-year cliff | Rebuild long-term retention incentive |
| Retention bonus | None | NT$2.4 million, paid 6 months after Series B closing | Align with financing milestones |

**Bonus KPI design (short-term, settled semiannually):**
- ARR growth rate ≥ 25%: 100% of bonus
- ARR growth rate 18-25%: 50% of bonus
- Net Revenue Retention ≥ 110%: additional 20% bonus
- Customer churn events disclosed in the monthly report within D+14 days: governance compliance credit (otherwise 10% deduction)

---

**Mechanism 2: Strengthened Behavior Monitoring (Behavior-based Monitoring)**

1. **Real-time data dashboard**: Require management to grant Apex independent read-only access to the CRM (HubSpot), so that Apex pulls pipeline data itself each month rather than relying on the monthly report
2. **Weekly customer health report**: Add a requirement that the Customer Success (CS) head submit an independent customer NPS summary directly to the board, without CEO consolidation
3. **Detailed expense reporting**: Any single sales expenditure of NT$500,000 or more must include an ROI estimate, with actual results reported the following quarter
4. **Independent director attendance requirement**: Apex nominates an independent director (preferably with a finance background); attendance below 80% is treated as a governance breach that triggers a contractual clause

---

**Mechanism 3: Bonding (Bonding)**

- Require Chen Ming-che to sign an **18-month non-compete (post-departure)**, as the quid pro quo for the retention bonus
- The CEO must give **90 days'** advance notice of intent to resign (up from 30 days), allowing room for succession planning
- Chen Ming-che must deliver a "personal time allocation declaration" at each quarterly board meeting (share of time invested in each major project) and submit to board questioning

---

### Step 5 — Total Agency Cost Assessment

| Cost Type | Old Structure Estimate | New Structure Estimate | Direction |
|---------|----------|----------|---------|
| **Monitoring cost** (Apex internal staff + systems) | NT$600,000/year | NT$1.2 million/year | ↑ Increase |
| **Bonding cost** (retention bonus, new options) | NT$0 | NT$2.4 million (one-time) + NT$12 million (options) | ↑ Increase |
| **Residual loss** (growth slide, information delay) | NT$6-12 million/year (estimated opportunity cost) | Expected to fall to NT$2-4 million/year | ↓ Sharp decrease |
| **Total agency cost** | **NT$6.6-12.6 million/year** | **NT$5.6-7.6 million/year (including amortized one-time costs)** | **Net improvement** |

> The net benefit of the mechanism design comes from **the reduction in residual loss exceeding the added monitoring and bonding costs**. If the ARR growth rate recovers to 30%+, it would add NT$8 million of new ARR per year, far exceeding the monitoring investment.

---

## Result

### Agency Analysis: NovaSphere CEO Incentive Alignment Redesign

**Principal-Agent Map**

| Principal | Agent | Delegation | Key Conflict |
|-----------|-------|-----------|--------------|
| Apex Ventures | Chen Ming-che, CEO | Company growth and value creation | Preference for fixed salary vs. IRR; information asymmetry |

**Agency Problem Diagnosis**
- Type: **Primarily moral hazard** (post-contract behavior is unobservable), accompanied by information concealment
- Information asymmetry: Customer health, pipeline quality, and CEO time allocation are all opaque
- Observable: ARR, expense ratio (lagging); Unobservable: quality of day-to-day decisions, early customer signals

**Governance Mechanisms**

| Mechanism | Type | Cost | Expected Effect |
|-----------|------|------|-----------------|
| Fixed salary freeze + short-term KPI bonus | Incentive (outcome-based) | Neutral (pay restructuring) | Reduces moral hazard; raises marginal return on effort |
| Additional options + retention bonus | Incentive (long-term bonding) | NT$14.4 million (options + retention) | Lowers incentive to leave, rebuilds long-term alignment |
| Independent CRM access + weekly CS report | Monitoring (behavior-based) | NT$600,000/year incremental | Eliminates monthly-report information asymmetry |
| Time allocation declaration + non-compete | Bonding | Low direct cost | Raises credibility of CEO commitment |

**Total Agency Cost Assessment**
- Monitoring costs: NT$1.2 million/year (an increase of NT$600,000)
- Bonding costs: NT$2.4 million one-time + NT$12 million of options amortized over four years
- Estimated residual loss: from NT$6-12 million/year → NT$2-4 million/year
- **Net recommendation: Implement the new plan; expect a net reduction in agency cost of NT$3-5 million within 12 months, while rebuilding CEO-shareholder incentive alignment**

**Key risk note**: If the option strike price is below the next round's valuation, it may strengthen the incentive to manipulate financial metrics in the short term (a classic gotcha: options create a new agency problem). We recommend pairing them with the NRR metric to prevent Chen Ming-che from "locking in revenue at the expense of customer health."
