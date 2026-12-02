# DX Maturity Model and Operating Model Redesign Notes

## Purpose of a Maturity Model

- **Diagnose**: understand where you are today
- **Align**: give departments a shared language
- **Plan**: identify gaps and set targets
- **Communicate**: explain progress to investors and the board

## Major Maturity Frameworks

### Gartner DX Maturity (2020)
1. **Digital Survivors**: basic IT
2. **Digital Seekers**: partial digitalization
3. **Digital Strivers**: strategic adoption
4. **Digital Leaders**: full transformation
5. **Digital Disruptors**: reshaping the industry

### MIT Sloan & Deloitte (2015)
- Based on a DNA perspective
- **Digital Native** vs. **Digitally Mature** vs. **Digitally Developing**
- Emphasizes leadership and culture, not just technology

### McKinsey 7S × DX
- Strategy, Structure, Systems, Shared Values, Skills, Style, Staff
- DX indicators for each S

### IDC DX MaturityScape
- Five stages:
  - Ad Hoc
  - Opportunistic
  - Repeatable
  - Managed
  - Optimized
- Covers five dimensions: strategy, organization, information, customer, and operations

### Integrated Model Used by This Skill

**Five levels × six pillars** (see SKILL.md)

## Maturity Markers for Each Pillar

### Strategy Pillar

| Level | Indicators |
|---|---|
| L1 | No digital strategy; IT budget is the main driver |
| L2 | Digital topics enter strategy discussions |
| L3 | Clear digital strategy aligned with business strategy |
| L4 | Digital is the core strategy; exploring new business models |
| L5 | Reshaping the industry; leading the ecosystem |

### CX Pillar

| Level | Indicators |
|---|---|
| L1 | Single channel, no digital touchpoints |
| L2 | Multi-channel, but each operates independently |
| L3 | Omnichannel with integrated data |
| L4 | Personalization, AI recommendations |
| L5 | Predictive service, ecosystem interaction |

### Process Pillar

| Level | Indicators |
|---|---|
| L1 | Paper, Excel, phone |
| L2 | Core processes run on systems (ERP, etc.) |
| L3 | End-to-end integrated, cross-department processes |
| L4 | Process automation (RPA, AI) |
| L5 | Self-optimizing, predictive processes |

### Data Pillar

| Level | Indicators |
|---|---|
| L1 | Scattered data, poor quality |
| L2 | Departmental data warehouses, BI reports |
| L3 | Unified data platform, self-service analytics |
| L4 | AI / ML embedded in decisions |
| L5 | Data productization, external sharing |

### Technology Pillar

| Level | Indicators |
|---|---|
| L1 | Legacy systems, mostly on-premises |
| L2 | Partially in the cloud, modernized ERP |
| L3 | Cloud-first, API architecture |
| L4 | Microservices, platformization |
| L5 | Edge computing, ecosystem APIs |

### Organization Pillar

| Level | Indicators |
|---|---|
| L1 | Traditional hierarchy, functional silos |
| L2 | Cross-department projects |
| L3 | Matrix organization, digital unit |
| L4 | Agile teams, Product Teams |
| L5 | Organization-wide agility, ecosystem collaboration |

## Operating Model Essentials

### Definition

**Operating Model = the blueprint for how an organization operates to deliver its strategy.**
It includes:
- **People**: organizational structure, talent, capabilities, culture
- **Process**: processes, decision-making, performance
- **Technology**: systems, data, architecture
- **Partnerships**: partners and ecosystem

### Traditional vs. Digital Operating Model

| Dimension | Traditional | Digital |
|---|---|---|
| Organization | Departmental layers | Cross-functional teams |
| Decision-making | Approval flows upward | Authority delegated to the front line |
| Performance | Annual KPIs | Real-time OKRs |
| Customers | Relationship ends after the sale | Ongoing engagement |
| Product | Frozen at launch | Continuous iteration |
| Data | Managed by IT | Owned by the business |
| Technology | Project-based purchasing | Platforms and APIs |
| Speed | Quarters / years | Weeks / months |

### TOM (Target Operating Model) Design

**Six common dimensions of a TOM**:
1. Organizational structure
2. Talent and capabilities
3. Processes
4. Decision rights and governance
5. Technology architecture
6. Data and metrics

**TOM design process**:
1. Vision
2. Key decision points (Decision Rights)
3. Key capabilities
4. Organizational structure
5. Process design
6. Technology blueprint
7. Implementation path (Roadmap)

## Agile Organization

### Spotify Model in Detail

**Squad**
- 6–12 people, cross-functional
- Owns a product / feature autonomously
- Led by a Product Owner (PO)

**Tribe**
- Made up of 3–10 Squads
- Related product areas
- Coordinated by a Tribe Lead

**Chapter**
- Horizontal grouping by function (e.g., the backend engineers across all Squads)
- The Chapter Lead acts as a career development mentor

**Guild**
- Cross-Tribe communities of interest
- Voluntary participation

### Criticisms of the Spotify Model (Including Spotify's Own Reflections)
- Spotify itself did not actually operate exactly this way
- It does not solve cross-Tribe dependencies
- Copying it wholesale will fail

### Other Agile Models

**SAFe (Scaled Agile Framework)**
- Agile for large enterprises
- Three layers: Portfolio, Program, Team
- More structured

**LeSS (Large-Scale Scrum)**
- Simplified large-scale agile
- Preserves the essence of Scrum

**Disciplined Agile**
- Promoted by IBM
- Choice-based agile (Choose Your WoW)

**Recommendations for Taiwanese companies**:
- Digital product teams: Squad / Scrum
- Traditional business units: introduce Kanban first
- Avoid forcing a company-wide rollout

## Customer Experience Redesign

### Customer Journey Mapping

**Steps**:
1. Persona design
2. Identify key journeys
3. Touchpoints at each stage
4. Pain points / opportunities at each touchpoint
5. Digitalization recommendations
6. Prioritization

### Service Design Thinking
- Empathize → Define → Ideate → Prototype → Test
- Suited to service industries and B2C

### Omnichannel Design
- Goal: customers get a coherent experience in every channel
- Technical requirements: unified customer ID, integrated data, API connections
- Organizational requirements: a single Customer Owner rather than separate channel departments

## Resistance to Data-Driven Decision-Making

### Sources of Resistance

**1. HIPPO (Highest Paid Person's Opinion)**
- The boss has the final say
- Data serves only as "supporting evidence"
- Remedy: the board commits to "data first"

**2. Untrustworthy data**
- Numbers from different departments don't reconcile
- Remedy: data governance, a single source of truth

**3. Unfriendly tools**
- BI tools require training
- Remedy: self-service analytics, UX improvements

**4. Vested interests**
- Data transparency = being managed
- Remedy: go gradually, co-create

## Digital Talent Strategy

### Types of Digital Talent

**Technical talent**
- Software engineers
- Data engineers
- Data scientists
- DevOps / SRE
- Security engineers

**Product talent**
- Product managers
- UX / UI designers
- User researchers

**Business × digital talent**
- Digital marketing
- Digital sales
- Business analysts

**Management talent**
- CDO / CIO / CDA
- Agile coaches
- DX project managers

### Talent Strategy Matrix

| Talent type | Build (grow in-house) | Buy (recruit) | Borrow (outsource / consultants) |
|---|---|---|---|
| Core strategic | High | Medium | Low |
| Scarce in the industry | Medium | High | Medium |
| Short-term needs | Low | Medium | High |

### Taiwan's Digital Talent Market

**In-demand fields (2026)**
- Data engineers
- AI / ML engineers
- Security
- Cloud architecture
- Product managers

**Salary ranges (for reference)**
- Data engineer: NT$800,000 – 1,800,000
- Data scientist: NT$1,200,000 – 3,000,000
- Product manager: NT$1,000,000 – 2,500,000
- Cloud architect: NT$1,500,000 – 3,500,000
- CDO: NT$3,500,000 – 8,000,000+

## Typical DX Failure Modes

### Failure Mode 1: Technology-Driven (Tech-First)
- Buy the tools first, then look for uses
- Result: low adoption, cut later
- **Fix**: be driven by business problems

### Failure Mode 2: CIO Going It Alone
- The CEO stays out and the CIO fights alone
- Result: business units push back
- **Fix**: the CEO personally leads, with cross-department governance

### Failure Mode 3: Big Bang
- All systems switched over at once
- Result: business disruption, employee burnout
- **Fix**: go gradually, pilot, then scale

### Failure Mode 4: Rushed KPIs
- Expecting results in 3 months
- Result: superficial numbers with no substance
- **Fix**: short-term Quick Wins plus long-term milestones

### Failure Mode 5: Ignoring Culture
- Systems change but culture doesn't
- Result: reversion to old ways
- **Fix**: run change management in parallel

### Failure Mode 6: Excessive Outsourcing
- Handing everything to consultants / vendors
- Result: no internal capability, lock-in risk
- **Fix**: bring core capabilities in-house

## Further Reading

- Kane, G. C., Palmer, D., Phillips, A. N., Kiron, D., & Buckley, N. (2015). *Strategy, not technology, drives digital transformation*. MIT Sloan.
- Westerman, G., Bonnet, D., & McAfee, A. (2014). *Leading Digital*.
- Ross, J. W., Beath, C. M., & Mocker, M. (2019). *Designed for Digital*.
- Rogers, D. L. (2016). *The Digital Transformation Playbook*.
- Bonnet, D., & Westerman, G. (2021). *The New Elements of Digital Transformation*. MIT Sloan.
- Gothelf, J., & Seiden, J. (2016). *Lean UX* (2nd ed.).
- Kniberg, H., & Ivarsson, A. (2012). *Scaling Agile @ Spotify*.

---

## Five-Layer DX KPI Framework

### Strategy Layer
- Share of digital revenue
- Revenue from new business models
- Customer lifetime value (LTV)
- Change in market share

### Operations Layer
- Automation rate (ratio of automated vs. manual processes)
- Order processing time
- Customer satisfaction (NPS)
- Employee productivity

### Technology Layer
- System availability (SLA)
- Data quality metrics
- AI model accuracy
- Number of security incidents

### Organization Layer
- Share of digital talent
- Employee digital literacy
- Share of agile teams
- Attrition rate (especially of digital talent)

### Transformation Governance Layer
- Share of transformation projects delivered on time and on budget
- CEO attendance rate at Steering Committee meetings
- Satisfaction with cross-department collaboration

## KPI Design Principles
- The five layers must stay balanced; do not favor the strategy layer or the technology layer alone
- Aim for 3–5 indicators per layer; more than 15 KPIs in total is hard to manage
- Align with DX maturity: L1–L2 focus on the operations and technology layers, L3 strengthens strategy and organization, L4–L5 strengthen governance
- Review annually and retire outdated indicators
