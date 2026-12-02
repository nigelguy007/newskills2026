---
name: ops-digital-transformation
description: 'Digital-transformation execution playbook: maturity assessment, DX roadmap, operating-model redesign, transformation office and PMO governance, data and AI platform sequencing, and ERP upgrade decisions. Use when asking where DX should start, whether to replace the ERP, or how to set up a transformation office.'
metadata:
  category: WP-09 Business School — Management
  tags:
  - digital-transformation
  - dx
  - operating-model
  - data-platform
  - ai-deployment
  - pmo
  - change-management
  - emba
  audience: Taiwan EMBA part-time students, CEOs, CDOs, CIOs, business unit heads
license: MIT
---

## When to use

- Planning a DX roadmap or setting up a transformation office.
- Deciding whether an ERP or core-system upgrade counts as transformation.
- Sequencing data platform and AI rollout after a maturity assessment.

# Digital Transformation Playbook

## Positioning

The most common failure modes of "digital transformation" in companies:
- **Lots of projects, no transformation**
- **Lots of systems bought, employees don't use them**
- **Three years of slogans, the numbers haven't moved**
- **A DX office was set up, and the business units ignore it**

The core claim of this skill: **DX is an "Operating Model Reset", not an "IT system upgrade"**.

### Clarifying three common misconceptions
- **It is not**: putting existing processes into electronic form (that is Digitization)
- **It is not**: moving to the cloud, adopting AI, replacing the ERP (those are technology projects)
- **It is**: an integrated change that uses digital capabilities to reshape business logic, organizational structure, talent, and customer experience together

**Boundaries with neighboring Asgard skills**:
- `grad-digital-transformation` — DX theory (definitions, types, maturity research)
- `grad-sociotechnical` — sociotechnical systems theory
- `grad-tam-utaut` — technology acceptance models (individual level)
- `data-*` skills — data analysis tools
- **This skill** — **execution governance and operating-model design** for DX

## When to Use

**Triggers**
- The CEO commissions a DX blueprint
- Maturity assessment and benchmarking
- Setting up a transformation office (DX Office / PMO)
- Data platform / AI platform planning
- Core system (ERP, CRM, MES, HRIS) upgrade decisions
- Digital transformation of traditional industries
- Digitization of customer experience
- Diagnosing organizational resistance to DX
- Cases for EMBA courses in information management, operations, strategy, and organizational change

**Not applicable**
- Planning a single IT project → needs specific technical documents
- AI model design → needs a technical team
- Literature review of DX theory → Asgard `grad-digital-transformation`
- Data analysis methods → Asgard `data-*` skills
- New-venture innovation → this repo's `biz-innovation-management`

## IRON LAW — The Three Iron Laws of Digital Transformation

```
IRON LAW 1: DX is an operating model, not a technology project
Buying systems and adopting tools = Digitization, not Transformation.
Real DX changes:
(1) The value proposition (what you sell, how you sell it, who buys)
(2) The operating model (processes, organization, capabilities)
(3) The revenue model (subscription, platform, data)
"DX" that changes none of these three is just expensive decoration.
```

```
IRON LAW 2: If the CEO doesn't lead it personally, DX is doomed
DX involves cross-department integration, resource reallocation, cultural change, and short-term EPS sacrifice.
Only the CEO can make these decisions.
Handing DX to the CIO / CDO to push alone =
"giving one person a broom and asking them to clear a whole mountain".
The CEO should personally chair the DX Steering Committee at least once a month.
```

```
IRON LAW 3: Maturity cannot be skipped
L1 (manual) → L2 (process digitization) → L3 (data-driven)
→ L4 (intelligent decision-making) → L5 (ecosystem platform)
Common skip-level mistake: an L1 company buys an AI platform outright
→ no data foundation, usage < 10%, cut after 2 years.
Build the foundation first (L2 process digitization + data governance), then add the intelligence layer.
```

## Rationalization Table — When Claude is tempted to say "this case is an exception", ask first

| What you might think | Why the Iron Law still applies |
|---|---|
| "The company just finished implementing ERP, so DX is done" | Implementing ERP = Digitization, not Transformation; assess whether the business model, organization, and culture changed in step |
| "The CEO has delegated full authority to the CDO and is focusing on the core business" | DX involves cross-department resource contention and short-term EPS sacrifice that only the CEO can decide; the report must flag "CEO not personally leading" as a major risk |
| "The company is well funded, so jump straight to AI / L4" | Without an L2–L3 data foundation, L4 intelligent decision-making is built on sand; recommend "fill in the foundation stage first" or state explicitly that the failure rate is high |

## The Core DX Framework: Six Pillars

```
┌─────────────────────────────────────────────┐
│ Pillar 1: Strategy and value proposition      │
│   What value for whom? How to make money?     │
└─────────────────────────────────────────────┘
┌─────────────────────────────────────────────┐
│ Pillar 2: Customer experience (CX)            │
│   Touchpoints, journeys, personalization,     │
│   omnichannel                                 │
└─────────────────────────────────────────────┘
┌─────────────────────────────────────────────┐
│ Pillar 3: Operational processes               │
│   Digitizing, automating, and making core     │
│   processes intelligent                       │
└─────────────────────────────────────────────┘
┌─────────────────────────────────────────────┐
│ Pillar 4: Data and AI                         │
│   Data governance, analytics capability,      │
│   AI deployment                               │
└─────────────────────────────────────────────┘
┌─────────────────────────────────────────────┐
│ Pillar 5: Technology architecture             │
│   Cloud, API, microservices, security,        │
│   data platform                               │
└─────────────────────────────────────────────┘
┌─────────────────────────────────────────────┐
│ Pillar 6: Organization and talent             │
│   Agile organization, digital talent,         │
│   culture, leadership                         │
└─────────────────────────────────────────────┘
```

## DX Maturity Model

### Five maturity levels

| Level | Characteristics | Typical tools |
|---|---|---|
| L1: Manual | Paper, Excel, no systems | None |
| L2: Process digitization | Core processes have IT systems (ERP, CRM) | ERP, CRM, HRIS |
| L3: Data-driven | Integrated data, BI dashboards, data-driven decisions | Data Warehouse, BI tools |
| L4: Intelligent decision-making | AI / ML models embedded in decisions, automation | ML platform, RPA, personalization |
| L5: Ecosystem platform | Open APIs, platformization, ecosystem operation | Open API, platform economy |

### Assess each pillar independently

**In practice**, pillars can sit at different levels:
- A retailer might be: **CX L3** (omnichannel), **Process L2** (ERP in place), **Data L2** (data silos), **Technology L2** (legacy architecture), **Organization L1** (traditional hierarchy)

### Maturity diagnostic tool

A **pillar × level** two-axis chart:
- Current: solid line
- Target: dashed line
- Gap identification: the pillars most in need of strengthening

## DX Blueprint Design Method

### Step 1: Why (why do DX)

**Strategic drivers**
- Market disruption (startups, e-commerce, platforms)
- Shifting customer needs (digital-native generations)
- Unsustainable cost structure
- Difficulty recruiting talent (can't retain young people)
- Regulatory / compliance upgrades
- Sustainability / ESG requirements

**Unacceptable Whys**
- "Everyone is doing DX"
- "The chairman visited some company"
- "The consultant said we should do it"

### Step 2: What (transformation direction)

**Typical DX types**
1. **Process efficiency**: automation, cost reduction
2. **Customer experience**: omnichannel, personalization
3. **New business model**: subscription, platform, data products
4. **Industry reshaping**: value-chain restructuring

Most companies are a **hybrid**, but need a clear main thrust.

### Step 3: How (execution path)

**Typical three-phase path**

**Phase 1 (0–12 months): Foundation**
- Core system upgrade / go-live (ERP, CRM)
- Launch data governance (data catalog, quality, security)
- Partial cloud migration (hybrid cloud)
- Set up the transformation office

**Phase 2 (12–30 months): Processes and experience**
- Digitize / automate core processes
- Redesign customer journeys
- Integrate the data platform
- AI application pilots

**Phase 3 (30–60 months): Intelligence and platformization**
- Embed AI in core decisions
- Trial new business models
- Open APIs, ecosystem partnerships
- Company-wide organizational agility

## DX Governance Structure

### Three-tier governance

**Steering Committee (board / CEO level)**
- CEO as chair
- Independent directors, CFO, COO, CDO / CIO
- Quarterly meetings
- Decisions: strategy, large investments, resource reallocation

**Digital Transformation Office (DX Office / PMO)**
- Led by the CDO / transformation chief
- Cross-department project managers
- Monthly meetings
- Decisions: project progress, cross-department coordination, issue escalation

**Business unit / functional DX teams**
- A DX ambassador in each business unit
- Biweekly / monthly meetings
- Ground-level execution

### New roles

**CDO (Chief Digital Officer)**
- Hired externally or internally
- Combined business + technology background
- Reports directly to the CEO
- Has budget authority and personnel authority

**CDA (Chief Data Analytics / Chief Data Officer)**
- Data governance
- AI applications
- Independent, or under the CDO

**CIO / CTO**
- Technology architecture
- Infrastructure

### Common governance failures

- **The CDO is a repackaged CIO**: still only does IT procurement, no business transformation
- **A PMO with no power**: only chases progress, has no decision rights
- **The Steering Committee degenerates into a reporting meeting**: the CEO is absent, decisions get overturned

## Operating Model Redesign

DX is not simply a technology project. Real transformation must redesign six dimensions of the operating model at the same time: **organizational structure, talent, processes, data, technology, and culture and management style**. Agile organization (the Spotify model: Squad / Tribe / Chapter / Guild) suits digital teams but not manufacturing lines; a common mistake among Taiwanese companies is copying it wholesale, so we recommend "**partial agile**": core digital teams adopt agile, the rest stay traditional.

→ Full six dimensions, agile organization structure, switching prerequisites, common misuses: `references/operating-model.md`

## Data and AI Deployment

### Data maturity path

**Phase 1: Data inventory**
- Data catalog (Data Catalog)
- Assign data owners (Data Owner)
- Data quality assessment

**Phase 2: Data platform**
- Data Warehouse / Data Lake
- ETL / ELT pipelines
- Data security and privacy

**Phase 3: Data productization**
- Standardized data APIs
- Self-service analytics tools
- Cross-department data sharing

**Phase 4: AI applications**
- Predictive models
- Personalized recommendations
- Automated decision-making

### AI deployment and governance

**Five major traps**: technology-first, insufficient or dirty data, the Pilot trap (pilot succeeds but scaling fails), organizational resistance, and hard-to-prove ROI. **Governance elements**: AI ethics committee, bias audit (Bias Audit), explainability (Explainability), data privacy (Personal Data Protection Act), and accountability for AI decisions.

→ Full trap remedies, AI governance mechanisms, maturity vs. risk balance: `references/data-ai-enablement.md`

## Core System Upgrade Decisions

### The "sunk cost trap" in ERP upgrades

**Symptoms**:
- The existing ERP has been in use for 15 years and is heavily customized
- Upgrading takes NT$3–5 billion and 3–5 years
- Risk: business is affected during the upgrade
- Delay: discussed every year, never upgraded

**Decision framework**:
- **Maintain**: the system is still usable, the business is stable, change risk is high
- **Upgrade to the same product**: new version, lower risk
- **Replace the system**: re-examine business processes, a bigger change

**Recommendations**:
- Evaluate on a 5–7 year cycle
- Avoid "over-customization" lock-in
- When implementing a new system, "business process redesign" comes before system configuration

### Legacy system disposition

**Strangler Fig pattern**
- New functions go in the new system, old functions migrate gradually
- Avoids the risk of a "big bang" cutover

**API Wrapper**
- Wrap the old system in an API layer
- New functions call the API and never touch the old system directly

**Gradual retirement (Sunset)**
- Set a timetable and shut down in batches

## Digitizing Customer Experience (CX)

### Customer journey redesign

**Typical stages**
1. **Awareness**
2. **Consideration**
3. **Purchase**
4. **Onboarding**
5. **Service**
6. **Loyalty**

**Digital touchpoints at each stage**:
- Website / App / Social Media
- Chatbots
- Membership platform
- Customer service system
- Communities / forums

### Omnichannel vs. Multichannel

- **Multichannel**: each channel operates independently (web, store, and App not linked)
- **Omnichannel**: a seamless customer experience (checkout online, pick up in store, return via App)

### CDP (Customer Data Platform)
- Integrates customer data (360-degree view)
- Personalized recommendations
- Marketing automation

## Change Management

Kotter's eight steps + the ADKAR individual change model are the mainstream frameworks. DX resistance in Taiwanese companies is commonly found among four groups: **those with vested interests, middle managers, senior employees, and customers**. Handling tools: Champion program, Quick Wins, bringing opponents into the design phase, making the consequences of non-cooperation explicit.

→ Full Kotter eight steps, ADKAR, resistance-source diagnosis and handling tools: `references/agile-change.md`

## DX KPIs

A five-layer KPI architecture: **strategy layer** (digital revenue share, new-business-model revenue, LTV, market share), **operations layer** (automation rate, order processing time, NPS), **technology layer** (SLA, data quality, AI accuracy, security incidents), **organization layer** (share of digital talent, employee literacy, share of agile teams), **transformation governance layer** (on-time/on-budget, CEO attendance rate). The five layers must be balanced, ideally 3–5 indicators per layer.

→ Full KPI list, design principles, alignment with maturity: `references/dx-maturity.md`

## Special DX Challenges for Taiwanese Companies

Five structural challenges: **customer-driven behavior under an OEM/ODM culture (代工文化), DX decision-making in family businesses, limited resources in SMEs, workforce structure, and information security awareness**. Each challenge has a matching remedy (customer co-creation upgrades, a second generation's independent new venture, SaaS-first + government subsidies, tiered training, folding security into governance).

→ Full challenge analysis and remedies: `references/tw-dx-context.md`

## Analysis Process

> Skip steps that don't apply depending on the nature of the case; the following is the full set of candidate paths, not a mandatory checklist.

```
Step 1: Why diagnosis
  - Strategic drivers
  - External threats
  - Internal needs
  - Screen out unacceptable Whys

Step 2: Maturity inventory
  - Current state of the six pillars
  - Benchmark comparison
  - Gap analysis

Step 3: What definition
  - Main thrust (efficiency, experience, new model, reshaping)
  - 3-year goals
  - Success indicators

Step 4: How blueprint
  - Phase 1 (foundation), 2 (processes), 3 (intelligence)
  - Specific actions for each pillar
  - Milestones

Step 5: Governance design
  - Steering Committee
  - DX Office
  - New roles (CDO, etc.)
  - KPIs and PMO

Step 6: Organization and talent
  - Operating model redesign
  - Talent recruitment and reskilling
  - Cultural change

Step 7: Investment and finance
  - CAPEX / OPEX
  - 3-year return estimate
  - Risk capital

Step 8: Risks and constraints
  - Execution risk
  - Organizational resistance
  - Technology uncertainty
```

## Output Format

```markdown
# Digital Transformation Blueprint: {Company / Case}

## 1. Drivers for Transformation (Why)
- Strategic drivers
- External threats / internal needs
- Cost of not acting

## 2. Maturity Inventory
### Current state of the six pillars
| Pillar | Current level | Target level | Gap |
### Benchmark comparison

## 3. Transformation Thrust (What)
- Thrust type
- 3-year goals
- Success indicators

## 4. Transformation Blueprint (How)
### Phase 1 (0–12 months)
### Phase 2 (12–30 months)
### Phase 3 (30–60 months)

## 5. Governance Design
- Steering Committee
- DX Office
- New roles
- KPIs and PMO

## 6. Operating Model Redesign
- Organization
- Processes
- Talent
- Data and technology
- Culture

## 7. Financial Impact
- Investment required
- 3–5 year ROI estimate
- Risk capital

## 8. Risks and Constraints
- Execution risk
- Organizational resistance
- Technology uncertainty
- Key assumptions
```

## Examples

### Correct application
**Scenario**: A mid-sized Taiwanese retail chain (food, NT$3.5 billion annual revenue, 180 stores) is squeezed between pure online retailers and large platforms, with revenue down 5% in 2024–2025.

**Diagnosis**:
- Maturity: CX L2 (App exists but low usage), Process L2 (POS and ERP in place but no data integration), Data L1 (data silos), Technology L2 (on-premises systems), Organization L1 (traditional hierarchy), Strategy L1 (no clear digital strategy)
- Why: young customers are being eaten away by large platforms, member activity is declining
- Thrust: customer experience + new model (membership economy, B2B procurement platform)

**Blueprint**:
- Phase 1: ERP/CRM upgrade, launch the data platform, recruit a CDO
- Phase 2: Omnichannel CX (App redesign, in-store pickup, subscription), member tiering, AI personalization
- Phase 3: B2B platform (small restaurants / offices), data products (supplier insights)
- Governance: CEO chairs a quarterly Steering Committee, a 12-person DX Office
- Investment: NT$1.2 billion over 3 years (systems NT$500 million + talent NT$300 million + marketing NT$400 million)
- ROI: from year 3, digital revenue (10% → 25%) makes up for the decline

### Incorrect application
- "Adopt AI to solve the problem" → no problem defined, no data foundation
- "Move to the cloud" as the ultimate goal → the cloud is a means, not an end
- Handing DX to the CIO to push alone → the CEO is absent, certain failure
- An L1 company going straight to L4 (AI decision-making) → skipping levels, failure

## Gotchas

- **Confusing "Digitization vs. Digitalization vs. Transformation"**:
  - Digitization = paper to electronic (L1→L2)
  - Digitalization = digitizing processes (L2→L3)
  - Transformation = a change in business model and operating model (L3 and above)
  - Many "DX projects" are really just Digitization
- **The "repackaging" trap of promoting the CIO to CDO**: if the CDO still only does IT procurement and has no authority over business integration, transformation will inevitably fail
- **The disaster of big-bang system cutovers**: a one-shot ERP cutover often causes business disruption. Fix: the Strangler Fig gradual approach
- **The "important but not urgent" myth of data governance**: data governance is time-consuming and unglamorous, but until it is done, AI is empty talk. The CEO needs to personally make the call to push it forward
- **Talent strategy: "poaching vs. developing"**: only poaching without developing → existing employees resent it; only developing without poaching → too slow. Run both tracks in parallel
- **The "paper agile" trap**: renaming things, holding standup meetings, and using Jira is not agile. Real agile requires empowerment, fewer layers, and tolerance for failure
- **The opportunity to integrate DX and ESG**: IoT energy management, supply chain carbon tracking, AI decarbonization paths → plan DX and ESG together, sharing resources and governance
- **"DX fever after visiting some company"**: the chairman / CEO visits Silicon Valley / Japan and demands immediate imitation. The CDO needs to digest it in a structured way, not copy it

## References

- DX maturity model, operating model redesign → see `references/dx-maturity.md`
- Data and AI deployment in practice → see `references/data-ai-enablement.md`
- Agile organization and change management → see `references/agile-change.md`
- DX practice and local challenges for Taiwanese companies → see `references/tw-dx-context.md`
- Orientation of EMBA information management / DX courses at various schools → see `references/emba-dx-courses.md`
- Extensions: Asgard `grad-digital-transformation` (DX theory), `grad-sociotechnical` (sociotechnical systems), `grad-tam-utaut` (technology acceptance models), `data-*` (data analysis); this repo's `biz-innovation-management`, `biz-net-zero-transition`, `ops-org-behavior`

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
