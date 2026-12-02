---
name: biz-crm-strategy
description: 'Designs a CRM strategy across six modules: customer segmentation with RFM and CLV, tiering, membership and VIP loyalty design, cross-channel journey orchestration, the CDP and automation stack, and governance, including B2B key-account management. Use when the user says "VIP program design", "CDP vs build", or "key account strategy".'
metadata:
  category: WP-09 Business School — Management
  tags:
  - crm
  - customer-strategy
  - clv
  - rfm
  - cdp
  - journey-orchestration
  - loyalty-program
  - kam
  - b2b-sales
  - emba
  audience: Taiwanese working EMBA students, CMOs, chief customer officers, and retail / ecommerce / B2B managers
license: MIT
---

## When to use

- Redesigning a membership or VIP program with defined tiers and benefits
- Deciding whether to buy or build a CDP before adopting marketing automation
- Setting up a key-account management process for large B2B customers

# Customer Relationship Management Strategy (CRM Strategy)

## Positioning

**Why EMBA students need a CRM strategy skill**

Most students (or their companies) already have some CRM tool (Salesforce, HubSpot, or a homegrown system), but the common problems are:
- Tools without strategy (systems sit idle, data goes unused)
- Activities without a system (a marketing campaign every month, but nothing integrated)
- A VIP scheme with unclear returns
- A CDP investment with no answer to "what strategic problem does it actually solve?"

This skill pulls CRM back to the **strategic level**: not just which tool to use, not just which Journey to build, but the **design and governance of the entire customer-management system**.

**Boundaries with neighboring Asgard skills**
- `biz-cac-ltv` — tool level: calculating CAC and LTV and the decision thresholds
- `biz-customer-journey` — tool level: mapping a single customer journey
- `biz-stp` — early-stage positioning; this skill picks up after STP with "management design"
- `biz-pricing-strategy` — pricing; this skill can integrate it but does not repeat it
- `mkt-content-calendar` — content-scheduling tactics
- **This skill** — **CRM strategy integration**, combining the tools above into a governable customer-management system

## When to Use

**Trigger conditions**
- Designing or overhauling a membership / VIP system
- CRM and CDP system selection and adoption decisions
- Customer-tiering strategy (mass market + VIP dual track)
- Building a B2B key-account management (KAM) system
- Cross-channel (online + offline) integrated management
- Strategic response to customer churn or a falling NPS
- Assignments for the CRM courses at National Taiwan Normal University (師大), National Chengchi University (政大) and National Sun Yat-sen University (中山) EMBA programs

**Not applicable**
- Pure customer-acquisition-cost calculation → Asgard `biz-cac-ltv`
- Mapping a single journey → Asgard `biz-customer-journey`
- Ad-spend optimization → Asgard `algo-ad-*`
- Customer-interview methods → Asgard `ux-*` series

## IRON LAW — Three Iron Laws of CRM Strategy

```
IRON LAW 1: CRM is not a tool, it is a management system
Buying Salesforce will not solve customer management.
A complete CRM strategy = data architecture + segmentation logic + journey design + organizational governance.
If any one of the four is missing, the system ends up as an expensive address book.
```

```
IRON LAW 2: VIP does not mean high spend, it means "strategic importance"
Ranking VIPs by single-purchase amount is the crudest form of tiering.
A good VIP definition = high LTV + high strategic contribution (referrals, brand, word of mouth).
Mistaking "amount" for "value" breeds "VIPs" who are the least profitable.
```

```
IRON LAW 3: Do it "by hand" before automating
Rolling out marketing automation (MA) to a customer segment nobody has worked manually just amplifies errors.
First run the journey manually as a pilot for three months and measure the response, then automate.
Reversing the order is the root cause of 90% of failed CRM implementations.
```

## Rationalization Table — When Claude thinks "this case is an exception," ask first

| Possible thought | But the Iron Law still applies, because |
|---|---|
| "The company just bought Salesforce, so the CRM strategy is in place" | Buying a tool ≠ having a strategy; you must review the four requirements: data architecture, segmentation logic, journey design, and organizational governance |
| "Just define VIP as annual spend > X" | An amount-based definition breeds "high-spend, low-loyalty" VIPs; use LTV + strategic contribution (referrals, brand, word of mouth) instead |
| "Just launch MA and automate the Journey" | Automating a Journey that has not been piloted manually = amplifying errors; run it by hand for 3 months first, then automate |

## Six Strategic Modules

```
┌─────────────────────────────────────────┐
│ Module 6: Organization and Governance    │
│   Who owns the customer? Cross-          │
│   department CRM responsibilities        │
├─────────────────────────────────────────┤
│ Module 5: Technology Stack               │
│   (CDP/MA/CRM/DMP)                       │
│   Data layer, decision layer,            │
│   execution layer                        │
├─────────────────────────────────────────┤
│ Module 4: Journey Orchestration          │
│   Customer interactions across channels, │
│   stages and time                        │
├─────────────────────────────────────────┤
│ Module 3: Membership and Loyalty System  │
│   VIP definition, tiers, benefits,       │
│   economic model                         │
├─────────────────────────────────────────┤
│ Module 2: Customer Tiering and           │
│   Segmentation                           │
│   RFM, CLV, behavior, lifecycle          │
├─────────────────────────────────────────┤
│ Module 1: Strategic Positioning          │
│   Who are the core customers? Whose      │
│   money do we earn?                      │
└─────────────────────────────────────────┘
```

## Module 1: Strategic Positioning

First answer three strategic questions (otherwise the five layers below are wasted effort):

1. **Is our business about "acquiring new customers" or "managing existing ones"?**
   - Growth type (startups, expansion phase): acquisition > retention
   - Mature type (saturated market): retention > acquisition
   - Most EMBA students' companies are the latter, yet their investment structure is the other way around

2. **How concentrated is the customer base?**
   - B2B key-account type (top 20% contribute 80% of revenue) → KAM first
   - B2C long-tail type (large numbers of small and mid-size customers) → automation + membership first
   - Mixed type (both key accounts and a long tail) → dual track

3. **How do competitors manage their customers?**
   - Their VIP benefits? Membership tiers? Churn defenses?
   - Can we copy them, or do we need to differentiate?

## Module 2: Customer Tiering and Segmentation

### RFM Model (basic segmentation)

**R (Recency)**: how recently the customer last purchased
**F (Frequency)**: how often the customer purchases
**M (Monetary)**: how much the customer spends

Score each of the three dimensions on 3–5 levels to get 27–125 segments; in practice these are usually compressed into 8–12 actionable groups.

**Common segment names**
- Front-liners (尖兵) (R↑F↑M↑): most active, most valuable
- Newborns (新生) (R↑F↓M↓): new customers awaiting nurturing
- Hibernating (冬眠) (R↓F↑M↑): were once VIPs but have lapsed
- Churned (流失) (R↓F↓M↓): lost and hard to win back

### CLV (Customer Lifetime Value) Segmentation

Goes beyond a single purchase to predict value over the whole lifecycle. A common approximation:

```
CLV ≈ (average annual gross margin) × (expected years of relationship) − customer acquisition cost
```

**Strategic applications**
- High CLV: focus on retention and expanding sharing
- Medium CLV: nurture toward high CLV
- Low CLV with high cost: deliberately let go (lower the service level rather than defend at all costs)

### Behavioral Segmentation (beyond transaction data)

- **Pre-purchase behavior**: browsing depth, search keywords, price-comparison behavior
- **In-purchase behavior**: basket size, category mix, time-of-day preferences
- **Post-purchase behavior**: return visits, reviews, referrals, customer-service interactions
- **Channel preference**: app vs. web, in-store vs. online

### Lifecycle Segmentation

```
New customer → First purchase → Second purchase → Active → VIP → Churn warning → Churned → Win-back
```

Each stage has different tactical goals and KPIs.

## Module 3: Membership and Loyalty System

### Five Elements of Membership Program Design

| Element | Decision |
|---|---|
| Entry threshold | Free vs. paid (Costco, Amazon Prime) |
| Tier structure | Single vs. multi-tier (bronze / silver / gold / platinum) |
| Upgrade criteria | Annual spend / lifetime spend / multi-dimensional behavioral indicators |
| Benefit types | Discounts / points / exclusives / experiences / emotional |
| Economic model | Threshold estimate that the discounted present value of discounts ≤ incremental spend |

### Four Membership Program Types (common in Taiwan)

```
Type A: Discount type (department stores, supermarkets)
  - Core: cash back, discounts
  - Risk: easily copied, price wars

Type B: Points type (airlines, hotels)
  - Core: accumulation and redemption
  - Risk: points liability, deferred-revenue management

Type C: Exclusive type (high-end retail, financial VIP)
  - Core: non-monetary benefits (dedicated service, experiences)
  - Risk: high operating cost, hard to scale

Type D: Community type (brand clubs, professional certification)
  - Core: emotional belonging, identity
  - Risk: needs long-term investment, benefits hard to quantify
```

**Successful cases in Taiwan**
- PX Mart (全聯) welfare card / PX Pay (an evolution of Type A)
- Eslite Bookstore (誠品書店) Eslite members / Eslite Living (a Type A + D hybrid)
- Cathay Pacific Asia Miles (國泰航空亞洲萬里通) (the model Type B)
- DBS Black Card, American Express Centurion (Type C)

### Economic Model Check

**Profit-and-loss calculation**
```
Member value contribution = (member annual spend − non-member annual spend) − member benefit cost − system build / operations
```

If this value is > 0, the membership program is viable; otherwise, go back and review the benefit design.

**Common mistakes**
- Discounts too deep (e.g., 15%) → gross margin gets eaten up
- Benefits too broad (apply to all products) → cannot steer preferences
- Upgrades too easy (everyone can reach VIP) → VIP has no differentiation

## Module 4: Journey Orchestration

### From "Drawing a Journey" to "Orchestrating a Journey"

| Asgard `biz-customer-journey` | This skill: Orchestration |
|---|---|
| Static: draw a customer journey once | Dynamic: orchestrate across journeys |
| Single scenario | Multi-scenario combinations |
| Pain-point discovery | Triggers + intervention design |
| Design tool | Operating mechanism |

### Core Concepts of Orchestration

**Triggers**
- Time triggers: 7 days after first purchase, 30 days before annual renewal
- Behavior triggers: abandoned cart, viewing a specific category 3 times
- Attribute triggers: birthday, anniversary, tier upgrade
- Event triggers: new product launch, complaint, return

**Interventions**
- Content: notification, push, EDM, SMS, email
- Discount: conditional offers
- Human: proactive outreach by customer service
- Experience: event invitations, trials

**Orchestration logic**
- Priority (when 3 triggers fire at once, which one runs?)
- Frequency limits (don't bombard customers)
- A/B testing (continuous optimization)
- Cross-channel consistency (avoid duplication between app push and EDM)

### B2C Journey Orchestration Models

**New-customer nurturing journey**
```
D0 Sign-up → D1 Welcome email (brand introduction)
D3 First-purchase guidance (trial sample / discount)
D7 Post-purchase care (usage tutorial)
D14 Second-purchase recommendation (related products)
D30 Membership value communication (upgrade incentive)
```

**Churn-warning journey**
```
90 days without repurchase → Soft nudge (new product notice)
120 days without repurchase → Moderate stimulus (personalized offer)
180 days without repurchase → Strong stimulus (human outreach / major discount)
240 days without repurchase → Cost-benefit judgment: give up or one last push
```

## Module 5: Technology Stack

### Four-Layer Architecture (Martech / Salestech Stack)

```
Execution layer: email, SMS, push, marketing automation, ad delivery, customer service
  ↑
Decision layer: CDP, analytics platform, AI segmentation, A/B testing
  ↑
Data layer: data warehouse, first-party data, ID Graph, consent management
  ↑
Foundation layer: data produced by the website, app, POS, and ERP
```

### The Strategic Role of a CDP (Customer Data Platform)

**Buying a CDP is not the same as doing CRM.** A CDP solves "cross-system data integration," but:
- Once the data is integrated, "who decides?" (marketing vs. sales vs. customer service)
- Once integrated, "what do we do?" (segmentation, prediction, automation, dashboards)
- Payback period? (usually 2–3 years)

**Decision hints for EMBA students**
- Customer data is not scattered across multiple systems → no CDP needed
- Business processes are not yet mature → build the processes first, then buy a CDP
- No chief customer officer / CRM owner in the organization → the CDP will become an orphan

### Common Technology Combinations in Taiwan

**B2C retail / ecommerce**
- Shopify / 91APP / Cyberbiz (ecommerce platforms)
- 91APP OMO / EC shop (membership systems)
- Pichu, Vpon, ET (CDP)
- Appier, Freemind (AI / automation)

**B2B**
- Salesforce (sales CRM)
- HubSpot (entry level for SMEs)
- Microsoft Dynamics (ERP integration for large enterprises)
- ZoomInfo / Apollo (lists and data)

## Module 6: Organization and Governance

### Who Owns the Customer?

**Common organizational pathologies**
- Marketing owns the leads, sales owns the accounts, and customer service owns the disputes → three sets of records that don't connect
- The CDP is bought and parked in IT; business units can't see it or use it
- The membership program counts toward marketing's performance, but customer service is the one answering the phones

### Solution: A Customer-Management Governance Structure

```
Chief Customer Officer (CCO)
  ├─ Customer data governance (data team / CDP owner)
  ├─ Customer management strategy (segmentation, VIP, Journey)
  ├─ Customer experience (NPS, customer service, returns)
  └─ Customer insight (analytics, testing, research)
```

**Sequence for organizational change**
1. Have the CMO double as CCO first, and set up a customer-management task force
2. Cross-department KPIs (marketing, sales, and customer service share retention metrics)
3. A quarterly customer-health review meeting (similar to a sales review)
4. An annual budget that clearly splits "acquisition" vs. "retention" vs. "experience"
5. Once the scale is reached, set up an independent CCO reporting to the CEO

## Output Format

```markdown
# CRM Strategy Analysis: {Company / Case Name}

## 1. Strategic Positioning
- Business type (acquisition vs. retention)
- Customer concentration (B2B / B2C / mixed)
- Competitive benchmark analysis

## 2. Current Customer Tiering and Recommendations
- Current tiering logic
- RFM / CLV re-segmentation
- Strategic goal for each segment

## 3. Membership / Loyalty System Design
- Type selection (A/B/C/D)
- Decisions on the five elements
- Economic model estimate

## 4. Journey Orchestration
- Key triggers (3–5)
- Intervention design
- Cross-channel integration

## 5. Technology Stack Recommendations
- Current-state assessment
- CDP / MA selection recommendations
- Investment priorities

## 6. Organizational Governance
- Role of the chief customer officer
- Cross-department collaboration mechanisms
- KPI design

## 7. Roadmap (12–24 months)
### Months 0–6: Stop the bleeding and build the foundation
### Months 6–12: Launch the system
### Months 12–24: Optimize and expand

## 8. Risks and Limitations
- Data privacy (PDPA, GDPR)
- Resistance to organizational change
- Payback period of technology investment
```

## Examples

### Correct Application
**Scenario**: A mid-size apparel brand (annual revenue NT$800 million, online and offline in parallel, 300,000 members but under 20% active, wants to upgrade its CRM system).

**Analysis**:
- Strategic positioning: mature market, retention > acquisition; B2C long-tail type
- Tiering: RFM currently uses only Monetary → add Recency; introduce CLV with three groups
- Membership: currently Type A discount type (members get 5% off), which eats into gross margin → convert to an A+D hybrid (add exclusive events and community)
- Journey: automate new-customer D0–30, a 90-day churn warning, birthday care
- Technology: no CDP needed (data lives only in one POS + ecommerce platform), so start with the automation module of the existing membership system
- Organization: CMO doubles as CCO, appoint one CRM Manager
- Roadmap: 6 months foundation, 12 months Journey launch, 18 months to assess CDP needs

**What's right**: Did not rush to buy a CDP, the membership-type shift is sensible, the organizational design is realistic.

### Incorrect Application
- Recommending a CDP purchase on day one → violates IRON LAW 1 and 3
- Defining VIP as "annual spend above NT$100,000" → ignores strategic value
- Drawing just one "typical customer journey map" for the Journey → that is not Orchestration
- Listing 15 tools in the technology stack recommendation → an EMBA assignment should focus on 3–5 key ones
- Ignoring PDPA compliance → a major taboo in Taiwan practice

## Gotchas

- **Member count ≠ successful member management**: 300,000 members at 10% activity is worse than 50,000 members at 60% activity
- **A CDP is not an upgrade of CRM**: the two are positioned differently; a CDP is a data-integration platform, while CRM is a customer-interaction system
- **Don't automate the Journey "end to end"**: in the early stage, semi-automation (human + system) outperforms full automation
- **The gross-margin trap of discount-type membership**: a 5% discount doesn't look like much, but if members account for 70% of revenue, gross margin drops 3.5 percentage points directly
- **PDPA compliance is the bottom line**: Taiwan's Personal Data Protection Act (個資法) is strict about consent for marketing use, and a CRM strategy must clear the legal-compliance gate first
- **B2B KAM and B2C membership cannot share a system**: sales cycles, decision chains and contract structures are completely different
- **The customer journey shifts with each generation**: Gen Z's journey differs greatly from the baby boomers', so a single Journey cannot serve the entire customer base

## References

- Advanced customer-segmentation models (RFM+, CLV prediction, Survival Analysis) → `references/customer-segmentation.md`
- Membership-program economic models and common failure modes → `references/loyalty-program-design.md`
- Journey Orchestration case library (retail / financial / B2B) → `references/journey-orchestration-cases.md`
- Taiwan CRM technology stack and vendor landscape → `references/tw-martech-landscape.md`
- Teaching context of the NTNU (師大) / NCCU (政大) / NSYSU (中山) EMBA CRM courses → `references/emba-crm-courses.md`
- Further reading: Asgard `biz-cac-ltv` (LTV/CAC calculation), `biz-customer-journey` (single journey), `biz-stp` (STP positioning), `biz-pricing-strategy` (pricing), `mkt-content-calendar` (content scheduling), `algo-rec-*` (recommendation systems)

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
