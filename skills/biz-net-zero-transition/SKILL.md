---
name: biz-net-zero-transition
description: 'Lays out a corporate net-zero path: GHG inventory under GHG Protocol and ISO 14064, Scope 3 hotspots, SBTi-aligned targets, TCFD and ISSB disclosure, Taiwan carbon fee exposure, internal carbon pricing and green electricity options. Use when the user says "carbon inventory", "SBTi target", or "carbon fee impact".'
metadata:
  category: WP-34 Interdisciplinary / Emerging
  tags:
  - net-zero
  - carbon
  - ghg-protocol
  - iso-14064
  - sbti
  - tcfd
  - issb
  - scope-3
  - carbon-fee
  - taiwan
  - emba
  audience: Taiwan EMBA students, Chief Sustainability Officers, CFOs, operations heads, supply chain heads
license: MIT
---

## When to use

- Starting a first Scope 1 and 2 greenhouse gas inventory
- Responding to a supplier decarbonization questionnaire from a large customer
- Estimating the financial impact of the Taiwan carbon fee

# Net-Zero Transition Playbook

## Positioning

"Net-zero" is a legal or declared target for most countries around 2050. For Taiwanese companies, the practical pressure to transition comes from:
- **National policy**: the Climate Change Response Act (《氣候變遷因應法》), the carbon fee, energy transition
- **International customers**: Apple, Nike, Walmart and others require supply-chain decarbonization
- **Capital markets**: ISSB disclosure, ESG investment flows
- **Trade barriers**: EU CBAM, the US Clean Competition Act
- **Financing terms**: green loans, sustainability-linked loans

The core questions EMBA students face are usually: "**What should I do? Where do I start? How much will it cost? How long until it pays off?**" This skill provides the full flow of "inventory → targets → pathway → disclosure → execution → verification."

**Boundary with neighboring Asgard skills**:
- `grad-sustainability`: the sustainability theory layer (TBL, SDG, ESG, circular economy)
- **This skill**: **practical execution** (inventory methods, SBTi application, TCFD disclosure, supply-chain decarbonization, Taiwan carbon fee)

## When to Use

**Triggers**
- Launching a first carbon inventory
- Designing 2030 / 2050 decarbonization targets
- Writing TCFD / ISSB / sustainability reports
- Responding to international customers' decarbonization questionnaires (CDP, EcoVadis)
- Building a supply-chain carbon management system
- Carbon-fee response and financial impact analysis
- Responding to trade barriers such as CBAM and the Clean Competition Act
- Green electricity procurement, renewable energy certificates
- EMBA ESG, operations and strategy case analysis

**Not applicable**
- Purely theoretical sustainability strategy → Asgard `grad-sustainability`
- Financial statement analysis → Asgard `biz-financial-ratios`, `data-financial-analysis`
- ESG portfolio design → use a separate investment analysis tool
- Deep dives into individual technologies (e.g. heat pumps, energy storage) → requires an industrial engineering team

## IRON LAW: The Three Iron Laws of Net-Zero Transition

```
IRON LAW 1: No inventory, no decarbonization
Many companies announce "net-zero by 2050" first and do the inventory later, so the target is disconnected from reality.
The correct order:
Scope 1/2 inventory (6–12 months) → Scope 3 hotspot identification →
Base year set → Target setting (SBTi-aligned) →
Pathway planning → Disclosure → Execution → Annual verification
```

```
IRON LAW 2: Scope 3 is the real battlefield
For most manufacturers, Scope 3 (upstream and downstream) accounts for 70–95% of total emissions.
Reducing only Scope 1 (direct) + Scope 2 (electricity) cannot achieve net-zero.
Supply-chain participation (Scope 3 Engagement) is the key and the hardest part.
```

```
IRON LAW 3: Decarbonization is a financial decision, not just a sustainability decision
In an organization with no Internal Carbon Pricing,
whatever the sustainability department proposes is "spending money";
in an organization with internal carbon pricing, decarbonization becomes "the CFO's portfolio problem."
Governance level for net-zero transition = deep CFO involvement + a place on the board agenda.
```

## Rationalization Table: When Claude Thinks "This Case Is an Exception," Ask First

| Possible thought | But the Iron Law still applies, because |
|---|---|
| "Set a 2050 net-zero target for the company first, and fill in the inventory later" | A target without an inventory is only a slogan; it must be labeled "until the inventory is complete, the target is an aspiration only and carries no commitment" |
| "Scope 3 is too complex; Scope 1+2 is enough for now" | Scope 3 often accounts for 70–95% in manufacturing; reducing only 1+2 cannot reach net-zero, and the report must state explicitly that "Scope 3 is the largest unaddressed gap" |
| "The sustainability department is pushing decarbonization; the CFO doesn't need to get deeply involved" | Without internal carbon pricing, sustainability proposals are always viewed as "spending money"; recommend building carbon pricing into capex / procurement / pricing decisions |

## Process Overview

```
Step 1: Greenhouse gas inventory (GHG Inventory)
  ├─ Scope 1: direct emissions (boilers, vehicles, processes, refrigerants)
  ├─ Scope 2: purchased electricity (market-based / location-based)
  └─ Scope 3: value chain (15 categories, usually 70%+)

Step 2: Hotspot analysis and target setting
  ├─ Hotspot identification (Material Categories)
  ├─ Base year / target year determination
  └─ SBTi alignment (1.5°C / Well-below 2°C)

Step 3: Decarbonization pathway
  ├─ Energy efficiency
  ├─ Electrification
  ├─ Renewable energy (self-generation, PPA, T-REC)
  ├─ Process innovation
  ├─ Supply-chain engagement
  └─ Carbon removal (Offset / Removal, last resort)

Step 4: Disclosure (TCFD → ISSB S1/S2)
  ├─ Governance, strategy, risk management, metrics and targets
  └─ Scenario analysis (1.5°C / 2°C / 4°C)

Step 5: Internal governance
  ├─ Internal carbon pricing
  ├─ Sustainability KPIs linked to compensation
  ├─ Board and sustainability committee
  └─ Cross-department collaboration mechanisms

Step 6: Verification and communication
  ├─ Third-party verification (ISO 14064-3)
  ├─ Customer questionnaire responses (CDP, EcoVadis)
  └─ Investor communication (sustainability report, investor conference)
```

## Step 1: Greenhouse Gas Inventory

### Key Standards Compared

| Standard | Scope | Applicability | Status in Taiwan |
|---|---|---|---|
| GHG Protocol | Corporate / product | Most widely used internationally | Adopted by most Taiwanese companies |
| ISO 14064-1 | Organization level | Verifiable, used with ISO 14064-3 | Designated by the Environmental Protection Administration |
| ISO 14067 | Product carbon footprint | Product level | Required by international customers |
| PAS 2050 | Product | UK standard | Less commonly adopted |

### The Three Scopes

**Scope 1: Direct emissions**: on-site combustion (boilers, diesel engines, furnaces), company vehicles, process chemical reactions, fugitive refrigerant and SF6 emissions.

**Scope 2: Indirect emissions from purchased energy**: purchased electricity / steam / heat / cooling. There are two calculation methods: **location-based** (average grid factor) and **market-based** (accounting for green electricity and T-REC). Both must be disclosed and applied consistently.

**Scope 3: Other indirect value-chain emissions (15 categories)**: upstream covers purchased goods and services, capital goods, fuel- and energy-related activities, upstream transportation, waste, business travel, employee commuting, and upstream leased assets; downstream covers downstream transportation, processing / use / end-of-life treatment of sold products, downstream leased assets, franchises, and investments. In manufacturing, Category 1 (purchased goods) and Category 11 (use of sold products) together typically account for 80%+.

**Inventory process**: organizational boundary setting → activity data collection → emission factor selection → calculation and aggregation → uncertainty analysis → third-party verification (ISO 14064-3).

**Common pitfalls**: unclear scope boundaries (subsidiaries / joint ventures / outsourced manufacturing), unspecified Scope 2 location-based vs. market-based method, skipping difficult Scope 3 categories, mismatched emission factor versions.

→ Full table of the 15 Scope 3 categories, calculation methods for each, boundary setting, common errors, and verification levels: `references/ghg-inventory.md`

## Step 2: Target Setting (SBTi Alignment)

### Why SBTi

The Science Based Targets initiative is the most credible international verification mechanism for corporate decarbonization targets. It requires:
- **Science alignment** (1.5°C or Well-below 2°C)
- **Coverage of Scope 1+2+3** (a Scope 3 target is mandatory if Scope 3 exceeds 40%)
- **Timeframe** (usually 5–15 years)
- **Regular progress reporting**

### The Four Steps of an SBTi Application

1. **Commitment**: submit a commitment letter, begin setting targets within 6 months
2. **Develop Target**: calculate using the SBTi method
3. **Submit for Validation**: SBTi review takes 30 days
4. **Communicate & Disclose**: publish the target, report progress annually

### Target Types

**Absolute Reduction**
- Example: Scope 1+2 down 42% by 2030 versus 2020
- Suited to: mature companies with stable or declining emissions

**Intensity Reduction**
- Example: emissions per unit of revenue down 50% by 2030
- Suited to: high-growth companies
- **Note**: falling intensity ≠ falling absolute emissions

**Net-Zero**
- Net-zero across Scope 1+2+3 by 2050
- Must be paired with a "near-term target" (2030) and a "long-term target" (2050)

### SBTi Sector Pathways
- General companies: Cross-sector
- High-emitting sectors (cement, steel, chemicals, power) have dedicated pathways
- Financial sector: PCAF + SBTi for Financial Institutions

## Step 3: Decarbonization Pathway Design

### Typical Corporate Decarbonization Levers (in priority order)

#### 1. Energy efficiency
- Process optimization
- LEDs, variable-frequency air conditioning
- Compressed air, heat recovery
- Energy management system (ISO 50001)
- **Return on investment**: usually pays back in 2–5 years

#### 2. Electrification
- Heat pumps replacing boilers
- Electric vehicles / forklifts
- Electric heating replacing fuel oil
- **Prerequisite**: a greener power supply

#### 3. Renewable energy
- **Self-generation**: rooftop solar
- **PPA (Power Purchase Agreement)**: contract directly with a green power supplier
- **T-REC (Taiwan Renewable Energy Certificate)**: buy certificates to offset
- **Green electricity procurement strategy**: RE100 requires 100% green electricity

#### 4. Process innovation
- Low-carbon raw material substitution
- Upgrading to high-efficiency equipment
- Hydrogen / low-carbon fuels
- CCUS (carbon capture, utilization and storage)

#### 5. Supply-chain engagement (Scope 3)
- Collect supplier carbon data
- Set supplier decarbonization targets
- Prioritize low-carbon suppliers in procurement
- Joint decarbonization programs

#### 6. Product design
- Reduce emissions in the product use phase (improve energy efficiency)
- Circular economy design (durable, repairable, recyclable)
- Material substitution

#### 7. Carbon removal and offsets (last resort)
- Tree planting, afforestation
- Natural carbon sinks
- Engineered carbon removal (DAC and other new technologies)
- **Principle**: offsets should not replace real emission reductions

### Visualizing the Pathway (MACC Curve)

**Marginal Abatement Cost Curve**:
- X-axis: abatement volume (tCO2e)
- Y-axis: cost per tonne abated (NT$ / tCO2e)
- Start with the lowest-cost levers

**Typical MACC starting points for Taiwanese companies**:
- Most cost-effective: LED lighting, variable-frequency air conditioning (negative cost)
- Moderate: heat recovery, rooftop solar
- Expensive: green electricity PPA, process innovation
- Most expensive: carbon removal, low-carbon raw materials

## Step 4: Disclosure (TCFD → ISSB S1/S2)

**The four TCFD pillars**: governance, strategy, risk management, metrics and targets. The TCFD completed its mission in 2023 and was succeeded by **ISSB S1 (general sustainability) / S2 (climate, replacing TCFD)**. Taiwan's adoption timeline: the Financial Supervisory Commission (金管會) plans 2026 for large companies and 2029 for all.

**Scenario analysis**: use the three IPCC scenarios of 1.5°C / 2°C / 4°C to assess **physical risks** (extreme weather, sea-level rise), **transition risks** (policy, technology, market, legal) and **opportunities** (new markets, efficiency). Most companies' scenario analysis stays on paper; to make it substantive requires senior executive involvement, quantified impacts, and integration into capital allocation.

**Taiwan sustainability reports**: mandatory for listed companies with paid-in capital of NT$2 billion or more, using a GRI + SASB + TCFD framework, with ISSB S1/S2 to be introduced from 2027.

→ TCFD four-pillar implementation, ISSB S1/S2 differences, scenario analysis steps, sustainability report structure and cases: `references/climate-disclosure.md`

## Step 5: Internal Governance

### Internal Carbon Pricing

**Three models**:
- **Shadow Price**: used in investment decision evaluation (no actual charge)
- **Carbon Fee**: actual internal charge to each department, with proceeds earmarked
- **Implicit Price**: the marginal cost of the decarbonization investment portfolio

**Typical starting point for Taiwanese companies**: NT$ 300–1,500 / tCO2e (depending on sector)
**Large international companies**: USD 30–100 / tCO2e

### Linking Sustainability to Compensation

**Design points**:
- Link 10–20% of executives' annual variable pay to sustainability KPIs
- KPIs should be quantifiable and aligned with group targets
- Scope 1+2 first, Scope 3 as an advanced step

### Sustainability Committee

- Board level
- Chief Sustainability Officer (CSO) as staff support
- Cross-department integration (finance, operations, procurement, HR)
- Quarterly review

### Organization Design
- **Sustainability office**: a standalone department (3–10 people, depending on scale)
- **Departmental sustainability representatives**: existing managers serving concurrently
- **Combined with investor relations**: IR + ESG integration

## Step 6: Verification and Communication

### Third-Party Verification
- ISO 14064-3 inventory verification
- Sustainability report assurance (limited / reasonable assurance)
- Official SBTi validation
- Customer audits (CDP, EcoVadis, Apple Supplier Responsibility)

### Common Items in Customer Questionnaires
- Carbon inventory results
- Decarbonization targets (SBTi)
- Share of green electricity
- Sustainability policy
- Supply-chain management
- Violation records

### Investor Communication
- Sustainability topics at investor conferences
- ESG ratings (MSCI, S&P, Sustainalytics)
- Sustainability-linked loans / green bonds

## Taiwan-Specific Issues

Taiwanese companies face four types of distinctive pressure, each with a compliance timeline already underway:

- **Carbon fee system** (collection begins 2026, Ministry of Environment (環境部)): applies to annual emissions above 25,000 tonnes CO2e, base rate from NT$300 per tonne, with a preferential rate available under a voluntary reduction plan
- **T-REC renewable energy certificates**: 1 certificate = 1,000 kWh; demand led by the semiconductor industry has tightened supply and demand, with prices around NT$ 4–6 per kWh in 2025–2026
- **CBAM (EU Carbon Border Adjustment Mechanism)** (charges begin 2026): steel, aluminum, cement, fertilizer, electricity and hydrogen exported to the EU must declare embedded product carbon
- **US Clean Competition Act** (takes effect 2027): manufacturers of steel, aluminum, cement, paper and others exporting to the US
- **RE100 pressure**: Apple, Google and Microsoft pressure Taiwanese supply chains directly (semiconductors, electronics contract manufacturing, panels)

→ Full rules for each regime, voluntary reduction plan application, T-REC procurement options, CBAM declaration process, US CCA provisions: `references/tw-regulation.md`

## Analysis Flow

> Skip steps that do not apply based on the nature of the case; the following is the full set of candidate paths, not a mandatory checklist.

```
Step 1: Company diagnosis
  - Existing inventory results (if any)
  - Industry characteristics and emission hotspots
  - Customer / regulatory pressure

Step 2: Gap analysis
  - Alignment needs against SBTi
  - Against industry benchmarks
  - Against international customer requirements

Step 3: Decarbonization pathway options
  - 3–5 possible pathways
  - MACC analysis
  - Investment needs

Step 4: Governance structure recommendations
  - Sustainability committee / office
  - Internal carbon pricing
  - Compensation linkage

Step 5: Disclosure plan
  - TCFD / ISSB adoption
  - Sustainability report
  - Customer questionnaires

Step 6: Execution timeline and milestones
  - Short term (0–12 months)
  - Medium term (1–3 years)
  - Long term (3–10 years)
```

## Output Format

```markdown
# Net-Zero Transition Diagnosis: {Company / Case}

## 1. Company Background and Emission Profile
- Industry, revenue, employees
- Emissions overview (if available)
- Customer and regulatory pressure

## 2. GHG Inventory Recommendations
### Scope 1+2 inventory plan
### Scope 3 hotspot categories
### Verification recommendations

## 3. Target Setting
- Base year
- Near-term target (2030)
- Long-term target (2050 net-zero)
- Feasibility of SBTi alignment

## 4. Decarbonization Pathway
### Assessment of each lever
### MACC curve (conceptual chart)
### Prioritization

## 5. Disclosure Plan
- TCFD / ISSB timeline
- Sustainability report structure
- Customer questionnaire responses

## 6. Internal Governance
- Sustainability committee / office
- Internal carbon pricing
- Compensation linkage

## 7. Taiwan-Specific Issues
- Carbon fee response
- CBAM (if applicable)
- Green electricity procurement strategy

## 8. Investment Needs and Financial Impact
- CAPEX estimate
- OPEX impact
- Projected carbon fee expense
- Sustainability-linked financing opportunities

## 9. Risks and Limitations
- Data quality
- Execution feasibility
- Competitive sensitivity
```

## Examples

### Correct application
**Scenario**: A listed metal processing company in central Taiwan (revenue NT$4.5 billion, Scope 1+2 of about 85,000 tCO2e, 60% of sales exported to Europe and the US) is required by Apple to reach 100% green electricity by 2030, while also facing CBAM and the Taiwan carbon fee.

**Diagnostic focus**:
- Inventory status: Scope 1+2 complete, Scope 3 only a preliminary estimate of Category 1
- Emission hotspots: Scope 2 (purchased electricity) accounts for 72%, Scope 1 (process + natural gas) for 28%
- Customer pressure: Apple requires green electricity by 2030, EcoVadis rating Silver
- Regulatory pressure: from 2026, projected annual carbon fee of NT$25.5 million; CBAM affects the portion exported to the EU

**Recommended decarbonization pathway**:
1. Immediate: rooftop solar (3 MW, cutting 3% of Scope 2)
2. Medium term: 20% green electricity PPA + heat recovery + process efficiency (15% reduction before 2028)
3. Long term: 100% green electricity by 2030 (70% PPA + 30% T-REC)
4. Scope 3: progressively require the top 20 suppliers to complete inventories and set decarbonization targets

**Governance recommendations**:
- Board-level sustainability committee
- Internal carbon pricing starting at NT$ 800 / tCO2e
- Link 10% of executives' annual variable pay to decarbonization KPIs
- TCFD disclosure from the 2026 annual report, ISSB S2 adoption in 2028

**Investment needs**:
- Total 3-year investment of NT$ 280 million (including PPA deposit, solar facilities, energy management system, digital platform)
- Cumulative carbon fee expense of NT$ 150 million for 2026–2030
- Can seek a sustainability-linked loan of NT$ 500 million with a 0.15% interest rate discount

### Incorrect application
- Declaring "net-zero by 2030" without a Scope 3 inventory → empty promise, greenwashing risk
- Buying large volumes of carbon offsets in place of real emission reductions → rejected by SBTi, questioned by customers
- A beautifully written sustainability report with no substantive board agenda → misleading disclosure
- Ignoring CBAM → loss of competitiveness for products exported to the EU

## Gotchas

- **The Scope 3 "80/20 trap"**: for most companies, Scope 3 Category 1 (purchased goods) + Category 11 (use of sold products) make up 80%. The other 13 categories can be handled briefly but not skipped entirely (SBTi requires coverage of at least 67%)
- **The "additionality principle" of green electricity**: buying green certificates from an old power plant ≠ real emission reduction. SBTi and international standards are getting stricter; a PPA is recognized only if paired with newly built renewable capacity
- **Confusing net-zero with carbon neutrality**: "net-zero" requires deep real decarbonization plus carbon removal of a small amount of unavoidable emissions; "carbon neutrality" can be achieved through heavy use of offsets. Markets and customers increasingly reject the latter
- **TCFD scenario analysis as "paper exercise"**: most companies' scenario analysis does not actually influence strategic decisions. To make it substantive requires: senior executive involvement, quantified impacts, integration into capital allocation
- **Internal carbon pricing as "formality"**: setting a price but charging nothing and not affecting investment decisions = no effect. The key is to bring in the CFO and have carbon cost included in the IRR calculation for investment cases
- **"Back-testing" before SBTi submission**: first estimate the target with the SBTi tool, then work backward to check feasibility. Committing first and calculating afterward often reveals the target is unachievable
- **The financial impact of the carbon fee is often underestimated**: it is not just the current-period expense, but also the effect on customer prices, inventory costs, and long-term competitiveness. It should be built into a 3–5 year financial forecast
- **The "exclusivity" risk of green electricity procurement**: T-REC contracts require exclusivity, and if green power capacity is in short supply, early signers have the advantage. Delay works against you
- **The "who pays" dispute in supply-chain decarbonization**: asking suppliers to decarbonize without paying a premium = suppliers pay lip service. Design a "low-carbon procurement premium" mechanism

## References

- Comparison of GHG Protocol and ISO 14064 inventory methods → see `references/ghg-inventory.md`
- SBTi application process and sector pathways → see `references/sbti-targets.md`
- TCFD / ISSB disclosure practice → see `references/climate-disclosure.md`
- Quick overview of Taiwan's carbon fee, green electricity, CBAM and regulations → see `references/tw-regulation.md`
- Orientation of EMBA ESG / sustainability courses at various schools → see `references/emba-esg-courses.md`
- Extensions: Asgard `grad-sustainability` (sustainability strategy theory); this repo's `biz-corporate-governance` (ESG governance), `ops-digital-transformation` (planned, digital × net-zero integration)

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
