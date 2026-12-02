# Example: A Taiwanese B2B SaaS Company Finds the Cause of Its Gross Margin Decline

## Scenario

**Company:** CloudOps Taiwan (cloud IT asset management SaaS, founded 2019, ARR NT$180M)

**User question:**
> "Our gross margin has dropped from 78% three years ago to 61% now, but our ARR is still growing. We can't figure out where the money is leaking. Should we cut costs or reprice?"

**Background (provided by the user):**
- Main customers: IT departments of mid-sized to large Taiwanese enterprises (200–2,000 employees)
- Competitors: ServiceNow (international), Gigabyte-style local player 叡揚資訊 (Evergreen Information; local)
- Recent changes: Expanded the CS team in 2024 (+8 people), added an enterprise customization service line
- Sales are mainly enterprise direct sales, with a small number of channel partners

---

## Analysis

### Step 1: Map Primary Activities

| Activity | Key Processes |
|----------|--------------|
| Inbound Logistics | Cloud infrastructure procurement (AWS, GCP); third-party API licensing (monitoring tools, security scanning) |
| Operations | SaaS platform development and operations; enterprise customization development; maintaining a 99.9% uptime SLA |
| Outbound Logistics | Account provisioning and environment deployment; delivery of customized environments; customer onboarding |
| Marketing & Sales | Enterprise direct sales (5 sales reps); marketing events (itSMF Taiwan annual conference, CIO forums) |
| Service | CSM customer success team (8 people); L1/L2 technical support; renewal management |

### Step 2: Map Support Activities

| Activity | Key Processes |
|----------|--------------|
| Firm Infrastructure | Finance and legal (NDAs, SLA contracts); maintaining ISO 27001 certification |
| HR Management | Engineer recruiting (in high demand, often poached by large companies); pay structure below market |
| Technology Development | Core platform R&D; AI feature development (asset anomaly detection); paying down technical debt |
| Procurement | AWS Reserved Instances purchasing; SaaS tool license negotiation |

### Step 3: Assess Each Activity

**Primary Activities:**

| Activity | Value Contribution | Cost % | vs Competitors |
|----------|-------------------|--------|----------------|
| Inbound Logistics | Low | 12% | Worse — no RI strategy for AWS purchasing, pays on-demand rates |
| Operations | **High** | 28% | Better — deep localized integration (HR systems, accounting systems) that competitors find hard to replicate |
| Outbound Logistics | Medium | 11% | Worse — enterprise customization delivery averages 47 days, vs. about 30 days for competitor ServiceNow |
| Marketing & Sales | Medium | 9% | Same — good word of mouth from forums but no inbound pipeline |
| Service | **High** | 18% | Worse — CSM headcount has grown sharply but there are no standardized processes, so costs are out of control |

**Support Activities:**

| Activity | Value Contribution | Cost % | vs Competitors |
|----------|-------------------|--------|----------------|
| Firm Infrastructure | Low | 5% | Same |
| HR Management | **High** | 8% | Worse — annual engineer attrition of about 22%, with replacement hiring estimated at NT$300K per person |
| Technology Development | **High** | 6% | Better — AI features are a market differentiator, but the share of investment is low |
| Procurement | Medium | 3% | Worse — no AWS RIs; estimated 30–35% savings on cloud costs available |

**Rebuilding the cost structure (mapped to the gross margin decline):**

| Main Cause | Estimated Impact |
|---------|---------|
| AWS on-demand pricing vs. RIs | About -4% gross margin |
| Surge in CS team headcount (no process leverage) | About -7% gross margin |
| Marginal cost of enterprise customization services underestimated | About -6% gross margin |
| **Total** | **-17% (matches 78% → 61%)** |

### Step 4: Identify Advantage Sources

**Cost advantage:**
- None (currently no activity is performed at lower cost than competitors)

**Differentiation advantage:**
- **Operations** (deep localized integration) — customers face high switching costs; this is the moat
- **Technology Development** (AI asset anomaly detection) — currently the only one in the market, but investment is low

**Key linkages:**
- Technology Development ↔ Operations: AI features are embedded directly in the core platform, reinforcing the localization advantage
- Service ↔ Outbound Logistics: the CSM team gets involved in the delivery process, lengthening the onboarding cycle and stacking costs
- Procurement ↔ Inbound Logistics: failed AWS negotiation directly inflates cloud COGS

---

## Result

```markdown
# Value Chain Analysis: CloudOps Taiwan

## Primary Activities

| Activity | Key Processes | Value Contribution | Cost % | vs Competitors |
|----------|-------------|-------------------|--------|----------------|
| Inbound Logistics | AWS/GCP procurement; third-party API licensing | Low | 12% | Worse |
| Operations | Platform operations; localized integration; enterprise customization | High | 28% | Better |
| Outbound Logistics | Onboarding; delivery of customized environments | Medium | 11% | Worse |
| Marketing & Sales | Enterprise direct sales; CIO forum events | Medium | 9% | Same |
| Service | CSM management; technical support; renewals | High | 18% | Worse |

## Support Activities

| Activity | Key Processes | Value Contribution | Cost % | vs Competitors |
|----------|-------------|-------------------|--------|----------------|
| Infrastructure | Finance, legal, ISO certification | Low | 5% | Same |
| HR Management | Engineer recruiting and retention | High | 8% | Worse |
| Technology Dev | AI feature R&D; core platform evolution | High | 6% | Better |
| Procurement | AWS RI negotiation; SaaS tool licensing | Medium | 3% | Worse |

## Advantage Sources
- **Differentiation advantage in**: Operations (localized integration), Technology Development (AI detection)
- **No cost advantage** in any activity — needs to be fixed first
- **Key linkages**:
  - Technology Development ↔ Operations (AI strengthens localization, deepening the moat)
  - Service ↔ Outbound Logistics (CSM involvement in delivery = stacked costs; needs to be decoupled)

## Recommendations

1. **Strengthen**: Technology Development — raise the AI budget from 6% to 10%; this is currently the only source of market differentiation, and the competitor (ServiceNow) has not yet localized its AI features

2. **Optimize**: Service — build a CSM playbook and a self-service portal; today each of the 8 CSMs serves about 15 customers, versus an industry benchmark of 25–30; the goal is to cut CSM cost share from 18% to 12% within 6 months

3. **Optimize**: Outbound Logistics — standardize the onboarding process; compress enterprise delivery from 47 days to 30 days; decouple CSMs from the delivery process to avoid stacked costs

4. **Outsource/Negotiate**: Procurement — immediately evaluate AWS 1-year Reserved Instances; based on current usage, estimated annual savings of NT$4–6M; a one-time optimization by an outsourced FinOps consultant is enough

5. **Invest**: HR Management — raise engineer pay to the market P75 (about NT$3M more in annual payroll, but it can reduce the 22% attrition rate and save NT$6M a year in replacement hiring costs)
```

**Core conclusion:** The gross margin decline is not a pricing problem; it is a cost-control problem. The three main leaks are cloud purchasing (no RI strategy), CS headcount without leverage, and underestimated enterprise customization costs. The moat lies in Operations + Technology Development — these two activities should be increased, not cut.
