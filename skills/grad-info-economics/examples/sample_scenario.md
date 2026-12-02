# Example: Adverse Selection Crisis at an SME Online Lending Platform

## Scenario

CreditBridge (信橋金融) is a Taiwanese online lending platform for small and medium-sized enterprises (SMEs). In 2024, to grab market share, it cut its annual interest rate from 12% to 9%. Six months later, the bad-debt rate (loans 90+ days overdue) jumped from 4.2% to 9.8%, and the platform swung from profit to loss. The Chief Risk Officer suspects "declining customer quality" but is unsure whether the rate change caused adverse selection or whether the economy is to blame. She needs to diagnose the nature of the market failure and design corrective mechanisms.

Background data:
- Loan portfolio: 2,400 firms, average loan NT$1,200,000
- Cost of funds: 6%; platform administration fee: 1.5%
- Low-risk borrowers (about 40% of the population): expected annual default rate 1.5%, maximum willingness to pay of 10%
- High-risk borrowers (about 60% of the population): expected annual default rate 11%, maximum willingness to pay of 14%
- Actual default rate at the 9% rate: 9.8% (implying the customer base is almost entirely high-risk)

## Analysis

### Step 1 — Identify the Information Asymmetry

**Type of asymmetry**: Ex-ante adverse selection (hidden type). SME owners know how healthy their own cash flow is, how visible their orders are, and how willing they are to repay; CreditBridge's credit-scoring model only observes lagging indicators such as financial statements and credit scores, and cannot distinguish low-risk from high-risk borrowers.

Is moral hazard involved? Post-loan monitoring data show that some borrowers, after receiving funds, deprioritize repayment to their other financing channels (diversion of funds), which confirms that moral hazard is also present. But the main problem is adverse selection: the bad-debt rate rose markedly within the first 1–2 months after disbursement, which is consistent with an ex-ante customer-selection problem rather than an ex-post behavior problem.

### Step 2 — Build the Market-Failure Model

**Pooling equilibrium analysis:**

If CreditBridge serves the entire customer base at a single 9% rate:

```
期望損失率 = 0.40 × 1.5% + 0.60 × 11% = 0.6% + 6.6% = 7.2%
最低盈虧平衡利率 = 資金成本 6% + 管理費 1.5% + 損失 7.2% = 14.7%
```

9% is far below 14.7%, so pooled pricing is not sustainable.

**Market unraveling dynamics:**

| Round | Customer mix (low : high) | Weighted default rate | Break-even rate | Dynamics |
|------|-----------------|-----------|------------|------|
| Initial | 40% : 60% | 7.2% | 14.7% | Losses at 9% |
| ↓ Raise to 10% | Low-risk borrowers exit (willingness-to-pay cap 10%) → 20% : 80% | 9.2% | 16.7% | Worsens |
| ↓ Raise to 12% | All low-risk borrowers exit → 0% : 100% | 11.0% | 18.5% | Market collapse |

The Akerlof unraveling effect holds: each price increase drives out more low-risk borrowers, forcing another price increase and creating a death spiral.

### Step 3 — Evaluate Corrective Mechanisms

**Mechanism A: Interest-Rate Menu Screening (Rothschild-Stiglitz Screening)**

Design a two-tier contract set to induce self-revelation:

- **Plan A (low-risk type)**: annual rate 8.5%, loan cap NT$2,000,000, receivables collateral required
- **Plan B (high-risk type)**: annual rate 13.5%, loan cap NT$800,000, no collateral required

Incentive compatibility (IC) conditions:
- A low-risk borrower's utility from choosing Plan A > from choosing Plan B: the cost of collateral is small for low-risk borrowers (their default probability is low, so the collateral is almost never seized)
- A high-risk borrower's utility from choosing Plan B > from choosing Plan A: the cost of collateral is large for high-risk borrowers (the collateral loss after default is high), and the loan cap gives those who urgently need funds an incentive to compromise

Participation constraints (PC):
- Low-risk borrowers: 8.5% < willingness-to-pay cap of 10% ✓
- High-risk borrowers: 13.5% < willingness-to-pay cap of 14% ✓

Expected profit under the separating equilibrium:
```
低風險組：(8.5% - 6% - 1.5% - 1.5%) × 40% = -0.5% × 40% = -0.2%（略虧，但留住好客戶）
高風險組：(13.5% - 6% - 1.5% - 11%) × 60% = -5% × 60% = -3.0%（若無差別仍虧）
```

The high-risk tier needs a higher rate or a smaller loan size. Calculated at NT$800K × 13.5%, the default loss falls to 11% × 800K = NT$88K versus interest income of NT$108K, which is marginally viable.

**Mechanism B: Mandatory Disclosure + Enhanced Third-Party Credit Data**

Require borrowers to authorize tax API access (integrated with the Ministry of Finance's electronic invoice system), so that CreditBridge can observe monthly revenue in real time, converting the information asymmetry from a "hidden type" into a "verifiable type":

- Expected to identify 60–70% of low-risk borrowers (stable monthly income, high taxable revenue)
- Privacy is preserved (only aggregate figures are read, not line-item details)
- Cost: NT$300 per API query per case, which can be built into the application fee

**Mechanism C: Reputation and Repeated Transactions**

Offer borrowers with 12 months of on-time repayment a "reputation tier" rate reduction (1% lower), creating dynamic screening. Because high-risk borrowers have a high expected default probability, the discounted value of a future rate cut is low for them, and they are unwilling to "mimic" low-risk borrowers by maintaining a good repayment record. This satisfies the single-crossing condition.

### Step 4 — Efficiency Assessment and Policy Recommendations

**Full-information benchmark (First-Best):**
- Low-risk borrowers get a 9% rate (cost of funds 6% + admin fee 1.5% + loss 1.5%), with no loan cap
- High-risk borrowers would be priced at 18.5% (far above their 14% willingness-to-pay cap), so the market does not serve this group
- Social optimum: only the low-risk market exists, with no wasted resources

**Sources of welfare loss:**

| Loss type | Description | Estimated impact |
|---------|------|---------|
| Missing trades | Good customers exit because of high rates (about 960 firms per year) | Consumer surplus loss of NT$5.8M |
| Screening distortion | High-risk tier's loan cap compressed to NT$800K (below demand) | Efficiency loss of NT$2.1M |
| Residual moral hazard | Collateral requirements cannot fully cover post-loan behavior problems | Added monitoring cost of NT$1.2M |

**Current unregulated pooling equilibrium**: annual loss of about NT$43M (9.8% bad-debt rate × loan book size).

## Result

## Information Economics Analysis: CreditBridge SME Lending

### Information Structure
- **Asymmetry type**: Adverse selection (primary) + Moral hazard (secondary)
- **Informed party**: Borrowing SMEs (know their true cash flow and willingness to repay)
- **Uninformed party**: CreditBridge (has only lagging financial indicators)
- **Hidden variable**: The firm's true default-risk type (low-risk 1.5% vs. high-risk 11%)

### Market Failure Diagnosis
- **Unraveling risk**: High. If the rate stays at 9%, the market will collapse after 2–3 rounds of adjustment
- **Pooling outcome**: Break-even requires 14.7%, far above the low-risk borrowers' willingness-to-pay cap, so the market is not sustainable
- **Separating outcome**: A rate menu (8.5% + collateral vs. 13.5% + small loan) can restore part of the efficiency

### Corrective Mechanisms
| Mechanism | Who Initiates | How It Works | Effective? |
|-----------|---------------|--------------|------------|
| Rate-menu screening | Uninformed (platform) | Collateral requirement lowers cost for low-risk borrowers, separating the two groups | High, but the low-risk tier is slightly subsidized |
| Tax API credit data | Uninformed (platform) | Converts the hidden type into verifiable information | High, reduces the root of adverse selection |
| Reputation-tier rate cut | Informed (borrower) | Repeated transactions create natural separation | Medium, requires a 12-month observation period |
| Mandatory financial disclosure | Government | Standardized financial-statement filing reduces information asymmetry across the whole market | Effective in the medium to long term, high cost in the short term |

### Efficiency Assessment
- **Full-information benchmark**: Serve all low-risk firms (960 firms) at a 9% rate; do not serve the high-risk group
- **Welfare loss sources**: Missing trades (low-risk customers crowded out) NT$5.8M + screening distortion NT$2.1M + monitoring cost NT$1.2M = NT$9.1M/year
- **Net welfare**: The combination of a rate menu and tax API can cut annual losses from NT$43M to an estimated NT$12M (a 72% improvement)

### Recommendation

**Immediate action (Q1):** Launch a two-tier rate menu and stop single-rate 9% pricing. Price the high-risk tier at 13–14% with a NT$800K loan cap; price the low-risk tier at 8.5% with a NT$2M cap, requiring receivables collateral or tax API authorization.

**Medium-term action (Q2–Q3):** Integrate with the Ministry of Finance e-invoice API, upgrading credit assessment from lagging financial statements to real-time cash-flow monitoring; launch a reputation-based rate reduction program for customers with 12 months of on-time repayment.

**Policy advocacy:** If the Financial Supervisory Commission (金管會) promotes standardized SME financing disclosure (similar to the US Small Business Lending Disclosure), it could substantially reduce adverse selection across the whole market. CreditBridge should participate actively in designing the framework and seize the first-mover advantage in rule-setting.

> **Note**: If tax API screening relies too heavily on invoice revenue, it will systematically exclude traditional industries (such as wholesalers) with low reported revenue but high actual cash flow. Keep a manual review channel to avoid creating a new exclusionary bias as the information asymmetry shifts.
