# Advanced Customer Segmentation Models

## Advanced RFM Variants

### RFM+ (Adding Behavioral Dimensions)

| Dimension | Original RFM | RFM+ Extension |
|---|---|---|
| R (Recency) | Time since last purchase | Time since last interaction (including browsing, customer service, reviews) |
| F (Frequency) | Purchase frequency | Interaction frequency (purchase + non-purchase) |
| M (Monetary) | Purchase amount | Total value (purchases + referrals + shares + UGC) |
| + E (Engagement) | — | Engagement: events, community, content consumption |
| + C (Cost-to-Serve) | — | Cost to serve: complaints, returns, customer service hours |

**Use Cases**
- Brand clubs (Nike, Lululemon) — E matters more than M
- Subscription models (SaaS) — F matters more than single-purchase M
- Premium retail — C must be factored in; low-margin, high-service-cost customers are not necessarily VIPs

### Group Compression Techniques

**Common 11-Segment Combination (avoids the 125 segments that are hard to act on)**

| Code | R | F | M | Name | Share (Typical) |
|---|---|---|---|---|---|
| 555 | 5 | 5 | 5 | Champions | 2–4% |
| 454+ | High | Medium-high | High | Loyal | 5–8% |
| 544 | 5 | 4 | 4 | Potential | 8–12% |
| 512 | 5 | 1 | 2 | New | 10–15% |
| 344 | 3 | 4 | 4 | Need Attention (regulars needing attention) | 12–18% |
| 155 | 1 | 5 | 5 | Can't Lose | 3–5% |
| 245 | 2 | 4 | 5 | At Risk | 5–8% |
| 233 | 2 | 3 | 3 | Hibernating | 8–12% |
| 122 | 1 | 2 | 2 | Lost Weak (weakly churned) | 15–20% |
| 111 | 1 | 1 | 1 | Lost Strong (deeply churned) | 15–25% |
| 511 | 5 | 1 | 1 | Promising (wait-and-see) | 5–10% |

## CLV (Customer Lifetime Value) Models

### Basic Formula

```
CLV = Σ (未來每期的預期現金流) × 折現因子
   ≈ 年均毛利 × 預期留存年數 − 獲客成本
```

In plain terms: CLV = Σ (expected cash flow in each future period) × discount factor ≈ average annual gross profit × expected retention years − acquisition cost.

### Advanced Models

**Deterministic**
```
CLV = M × (1/(1-r)) × 毛利率 − AC
  M：年均購買額
  r：年度留存率
  AC：Acquisition Cost
```

Where M is average annual purchase amount, r is annual retention rate, 毛利率 is gross margin, and AC is Acquisition Cost.

**Probabilistic (Pareto/NBD, BG/NBD)**
- Assumes each customer has a different purchase frequency and churn rate
- Commonly used in non-subscription retail
- Python package: `lifetimes` can implement this

**Net Present Value (With Discount)**
```
CLV = Σ [(M_t × m) / (1+d)^t] − AC
  d：折現率（WACC 或 risk-free + risk premium）
```

Where d is the discount rate (WACC, or risk-free rate + risk premium), and m is gross margin.

### CLV Pitfalls

1. **Over-optimism**: Assuming a perpetual 90% retention rate easily leads to overestimation
2. **Ignoring negative-CLV customers**: Customers with low spend plus high cost to serve can have negative value
3. **Category differences**: CLV varies enormously across product categories, and lumping them together distorts the result
4. **Single-period calculation flaw**: It should be updated on a rolling multi-period basis, not settled once

## Behavioral Segmentation

### Common Behavioral Variables

**Pre-purchase behavior**
- Search keywords (brand, category, feature)
- Browsing depth (page count, dwell time)
- Price comparison behavior (across brands, across platforms)
- Favorites, wishlist additions

**During-purchase behavior**
- Order value distribution
- Category preference (single vs. diverse)
- Decision time (from browsing to ordering)
- Purchase timing and seasonality

**Post-purchase behavior**
- Return visit cycle (day-X return rate)
- Review behavior (writing reviews, star ratings)
- Referral behavior (sharing with friends)
- Return / complaint rate

### Clustering Algorithms

**K-means**
- Most commonly used and easy to implement
- Requires a preset K value (commonly chosen using Elbow or Silhouette methods)
- Sensitive to outliers

**DBSCAN**
- Suited to discovering anomalous customers (outliers)
- No need to preset the number of clusters
- Parameter tuning takes skill

**Hierarchical Clustering**
- Produces a tree structure, which makes it easy to communicate
- Better suited to small datasets
- Can be paired with heatmap visualization

**RFM + K-means Combination**
- First use RFM to define the feature space
- Then use K-means to compress it into actionable groups
- The most popular approach in practice

## Lifecycle Segmentation

### Typical Seven Stages

```
Prospect（潛在）→ First-time Buyer（首購）→ Repeat Buyer（回購）
    → Active（活躍）→ VIP（高價值）→ At Risk（流失預警）→ Churned（已流失）
                                              ↓
                                       Reactivation（喚回）
```

Stage labels: Prospect (potential), First-time Buyer (first purchase), Repeat Buyer (repurchase), Active, VIP (high value), At Risk (churn warning), Churned (already lost), Reactivation (win-back).

**KPIs by Stage**
| Stage | Main Metrics |
|---|---|
| Prospect | Visits, registration rate |
| First-time | First-purchase conversion rate, first-purchase order value |
| Repeat | Second-purchase cycle, second-purchase rate |
| Active | Monthly active rate, purchase frequency |
| VIP | VIP upgrade rate, VIP churn rate |
| At Risk | Warning accuracy, save rate |
| Churned | Win-back rate, win-back cost |

### Stage Transition Matrix

```
          次期 Prospect First Repeat Active VIP At-Risk Churned
當期 Prospect    70%    25%    —     —     —      —      5%
當期 First-time   —     20%   50%   20%    —      —     10%
當期 Repeat       —      —    40%   45%    5%    10%     —
當期 Active       —      —     —    70%   15%    10%     5%
當期 VIP          —      —     —     5%   80%    10%     5%
當期 At-Risk      —      —     —    30%    5%    25%    40%
當期 Churned      —      —     —     5%    —      —     95%
```

In the matrix, rows are the current period (當期) and columns are the next period (次期).

**Strategic Implications**
- If the Active → VIP upgrade rate is < 10%, the VIP tier is not attractive enough
- If the At-Risk → Churned rate is > 50%, the win-back mechanism is failing
- This matrix should be updated every quarter and is one of the best indicators of CRM strategy health

## Survival Analysis

**Concept**: Treat customers as "living organisms" and analyze how long their relationship with the company survives

**Common Models**
- Kaplan-Meier curve (visualizes how retention changes over time)
- Cox proportional hazards model (analyzes which factors affect retention)
- Accelerated failure time (AFT) model

**EMBA Applications**
- Answers "why do certain types of customers churn especially fast"
- Identifies early churn signals
- Quantifies the benefit of different retention strategies

## Predictive Segmentation

**Churn prediction**
- Input: R, F, M, E, C, interaction data
- Output: probability of churn within the next 30/60/90 days
- Common models: Logistic Regression, XGBoost, Neural Network
- Paired with Journey: a churn probability > 60% triggers a win-back intervention

**Upsell/cross-sell propensity**
- Predicts a customer's probability of buying a specific new product
- Commonly used: collaborative filtering, matrix factorization, deep learning
- Extension: Asgard `algo-rec-*` series

## Practical Segmentation Examples (by Industry)

### Retail / E-commerce
**Recommended segmentation**: RFM + category preference + channel preference
**Reason**: Category and channel significantly affect operating strategy

### Finance (Banking, Insurance)
**Recommended segmentation**: AUM (assets under management) + lifecycle stage + risk tolerance
**Reason**: Individual transactions matter little; the long-term asset relationship is what counts

### B2B Manufacturing
**Recommended segmentation**: Purchase volume + industry + relationship depth + strategic importance
**Reason**: There are few large customers, so individualized management is needed

### SaaS / Subscription
**Recommended segmentation**: Usage intensity (DAU/MAU) + feature penetration + renewal risk
**Reason**: Retention matters more than single purchases, and feature usage is a leading indicator of renewal

### Premium Luxury
**Recommended segmentation**: Total Spend + years of relationship + brand engagement + referral contribution
**Reason**: Emotional relationship > transaction value; VIP management is highly customized
