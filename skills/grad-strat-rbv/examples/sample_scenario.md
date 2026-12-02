`grad-strat-rbv/examples/sample_scenario.md` does not exist yet, so I'm creating it directly:

```markdown
# Example: A Taiwanese SaaS Company Assesses the Competitive Advantage of Its AI Automated Pricing Engine

## Scenario

**User question (January 2026):**

> We are a Taiwanese B2B SaaS company (pseudonym: Vega Analytics) offering a supply chain visibility platform. Our main customers are mid-sized and large manufacturers in Taiwan and Southeast Asia. Recently our VCs asked us: "How long can your competitive advantage last? Will Chinese rivals catch up in two years?" Our core differentiator is an AI automated pricing engine that integrates the transaction data of 12,000 suppliers we have accumulated over the past six years in Taiwan's manufacturing industry. I need an answer grounded in theory.

**Known background information:**

- Founded: 2019, Taipei
- Employees: 180, of whom 40 are ML engineers
- ARR: USD 8.2M (end of 2025), 64% YoY growth
- Key resources: AI pricing engine, supplier transaction database, customer success team, Taiwan manufacturing industry network
- Competitors: Chinese SaaS rivals (Chainova, LogiSense), international players (SAP Ariba, Coupa)

---

## Analysis

### Step 1: Resource Inventory

First, sort Vega Analytics' resources into categories:

| # | Resource | Type |
|---|------|------|
| R1 | AI automated pricing engine (model + algorithms) | Intangible resource |
| R2 | Six-year transaction database of 12,000 suppliers | Intangible resource |
| R3 | 40-person ML engineering team (average tenure 4.2 years) | Human capital |
| R4 | Senior-level network in Taiwan's manufacturing industry (C-suite relationships) | Intangible resource |
| R5 | Customer success process (implementation methodology) | Intangible resource |
| R6 | Brand and ISO 27001 security certification | Intangible resource |

---

### Step 2: VRIO Test, Resource by Resource

#### R1 — AI Pricing Engine

- **Value (V): YES** — Customers' average procurement costs fall by 11%, directly neutralizing the threat of "uncertain raw material price swings." The EBITDA impact is quantifiable.
- **Rarity (R): YES** — SAP Ariba has a generic pricing module, but a localized algorithm for Taiwan's manufacturing supply chain is currently unique to Vega. Chainova's version is calibrated for the Chinese domestic market and is less accurate in Taiwan.
- **Imitability (I): PARTIAL** — The algorithm itself can be reverse-engineered (18–24 months), but the engine's accuracy depends on R2 (the data). Without R2, a replicated engine loses much of its value. **Alone, it is a Temporary Advantage; combined with R2, it rises to I=YES (data moat + causal ambiguity).**
- **Organization (O): YES** — An ML Ops team maintains the model against drift, an A/B testing process is in place, and a CPO leads the roadmap.

**Conclusion: V+R+I (thanks to R2 complementarity)+O → Sustained Competitive Advantage**

---

#### R2 — Transaction Database of 12,000 Suppliers

- **V: YES** — Only with enough historical transaction volume can the pricing model handle Taiwan's distinctive "multi-tier subcontracting" structures (triangular trade, VMI models).
- **R: YES** — Chainova has been in the Taiwan market for under three years, and its data volume is estimated at no more than 2,000 suppliers; SAP's data is spread across global nodes and is insufficiently localized for Taiwan.
- **I: YES** — A classic case of path dependence (unique historical conditions): six years of continuous licensing agreements exchanging data access; social complexity (customers share sensitive transaction data only because they trust Vega); a new entrant starting from zero would need 4–5 years to reach comparable scale.
- **O: YES** — A data governance committee, a customer data-sharing NDA framework, and a real-time data pipeline (Kafka + dbt) are in place.

**Conclusion: V+R+I+O → Sustained Competitive Advantage (the strongest moat)**

---

#### R3 — ML Engineering Team

- **V: YES** — High retention (8% annual attrition vs. 22% industry average) sustains the pace of model iteration.
- **R: PARTIAL** — Taiwan's ML talent market is fiercely competitive (TSMC and MediaTek are also recruiting), and Vega is not the only employer.
- **I: NO** — Engineers can be poached; salary plus equity can be matched.
- **O: YES** — The tech stack is well documented and knowledge transfer processes are mature.

**Conclusion: V+Partial R+N+O → Competitive Parity (could rise to Temporary Advantage if R is strengthened)**

---

#### R4 — Senior-Level Network in Taiwan's Manufacturing Industry

- **V: YES** — Executive introductions shorten the sales cycle (94 days on average vs. 160 for the industry) and help gain entry to closed procurement decision circles.
- **R: YES** — Built through six years of fieldwork; it cannot be bought with money.
- **I: YES** — Social complexity (relationships take time to build trust, and newcomers can hardly replicate them in the short term); Chainova has a foreign-capital background and low trust among local Taiwanese executives.
- **O: PARTIAL** — The network is highly concentrated in the two co-founders, so there is a risk of broken ties if either leaves; it has not been systematically transferred into the sales team's CRM.

**Conclusion: V+R+I+Partial O → Unrealized Advantage (insufficient organizational support)**

---

#### R5 — Customer Success Methodology

- **V: YES** — The average implementation takes 6 weeks (industry: 14 weeks), lowering customers' switching costs.
- **R: NO** — The methodology documents can be indirectly reconstructed from analyst reports or customer accounts.
- **I: NO**
- **O: YES**

**Conclusion: V+N+N+O → Competitive Parity**

---

#### R6 — Brand + ISO 27001

- **V: YES** — Directly helps meet the compliance requirements of manufacturing customers (mostly listed companies).
- **R: NO** — ISO 27001 is an obtainable certification; brand awareness has not yet been established beyond SMEs.
- **I: NO**
- **O: YES**

**Conclusion: V+N+N+O → Competitive Parity**

---

### Step 3: Resource Classification Summary

| Resource | V | R | I | O | Competitive Implication |
|------|---|---|---|---|---------|
| R2 Supplier transaction database | Y | Y | Y | Y | **Sustained Competitive Advantage** |
| R1 AI pricing engine (combined with R2) | Y | Y | Y | Y | **Sustained Competitive Advantage** |
| R4 Senior-level network | Y | Y | Y | Partial | **Unrealized Advantage** (organizational gap) |
| R3 ML engineering team | Y | Partial | N | Y | Competitive Parity (trending toward Temporary) |
| R5 Customer success methodology | Y | N | N | Y | Competitive Parity |
| R6 Brand + certification | Y | N | N | Y | Competitive Parity |

---

## Result

## RBV / VRIO Analysis: Vega Analytics — Assessment of the AI Pricing Engine's Competitive Advantage

### Resource Inventory

| Resource | Type | V | R | I | O | Implication |
|----------|------|---|---|---|---|-------------|
| Supplier transaction database (12K suppliers, 6 years) | Intangible | Y | Y | Y | Y | Sustained Advantage |
| AI automated pricing engine (built on R2) | Intangible | Y | Y | Y | Y | Sustained Advantage |
| Senior-level network in Taiwan's manufacturing industry | Intangible | Y | Y | Y | Partial | Unrealized Advantage |
| ML engineering team | Human Capital | Y | Partial | N | Y | Competitive Parity |
| Customer success methodology | Intangible | Y | N | N | Y | Competitive Parity |
| Brand + ISO 27001 | Intangible | Y | N | N | Y | Competitive Parity |

### Key Findings

- **Sustained-advantage resources (2):** The database (R2) and the AI engine (R1) form a complementary moat. R2's path dependence (six years of licensing agreements + social trust) is the mechanism hardest for Chinese rivals to replicate. If Chainova entered in 2026, it would need an estimated 4–5 years to reach comparable data volume, and the trust barrier among Taiwanese customers cannot be quickly broken through with capital.
- **Unrealized advantage (1):** The senior-level network (R4) meets all three VRI conditions but falls short on O: the relationships are concentrated in the co-founders and have not been systematically brought into the CRM and sales succession process. If a founder leaves, the advantage shrinks sharply.
- **Parity resources (3):** ML talent, methodology and brand create value, but competitors can replicate them, so they do not form a differentiating moat.

### Strategic Recommendations

1. **Protect and deepen the R1+R2 moat**: Prioritize expanding the number of signed data-licensing agreements (target: 20,000 suppliers by 2027) to strengthen causal ambiguity. Consider filing algorithm patents (imperfect, but they raise litigation costs as a deterrent).
2. **Close the O gap in R4**: Launch a "relationship institutionalization" project: systematically transfer the founders' relationships into the CRM, appoint an assistant manager for customer relations to take over, and complete the relationship handover for the Top 50 customers within 12 months, upgrading R4 from "Unrealized Advantage" to "Sustained Advantage."
3. **Direct answer to the VCs**: Chinese rivals (Chainova) face a structural gap on both data and trust, which cannot be quickly closed by capital intensity. The risk of being caught up with within two years is low, but only if Vega keeps deepening the R2 data moat and patches the organizational hole in R4.
```
