# GHG Inventory Practice: GHG Protocol and ISO 14064

## Standards at a Glance

| Standard | Level covered | Main use | Adoption in Taiwan |
|---|---|---|---|
| GHG Protocol Corporate Standard | Organization | Voluntary inventories, responding to customers | Most widely used |
| GHG Protocol Scope 3 Standard | Organization, Scope 3 | Scope 3 specifically | Common |
| GHG Protocol Product Standard | Product | Product carbon footprint | Partially adopted |
| ISO 14064-1 | Organization | Verifiable, adopted in regulation | Designated by the Ministry of Environment |
| ISO 14064-2 | Project | Emission reduction projects | Used for carbon trading |
| ISO 14064-3 | Verification | Third-party verification | Used together with 14064-1 |
| ISO 14067 | Product | Product carbon footprint | Being adopted |

**Typical practice for Taiwanese companies**: Set the organizational boundary according to the GHG Protocol and align the content with ISO 14064-1, to support third-party verification.

## The Seven GHG Protocol Controlled Gases

| Gas | GWP (AR6 / 100 years) | Main sources |
|---|---|---|
| CO2 (carbon dioxide) | 1 | Combustion, processes |
| CH4 (methane) | 29.8 | Waste, livestock, fugitive energy emissions |
| N2O (nitrous oxide) | 273 | Agriculture, combustion |
| HFCs (hydrofluorocarbons) | 1,500–14,800 | Refrigerants, foam-blowing agents |
| PFCs (perfluorocarbons) | 7,380–12,400 | Semiconductors, aluminum |
| SF6 (sulfur hexafluoride) | 25,200 | Electrical equipment |
| NF3 (nitrogen trifluoride) | 17,400 | Semiconductors |

**Note**: GWP coefficients are updated with each IPCC assessment report. In 2026, inventories mostly use AR5 or AR6 coefficients, depending on what the competent authority specifies.

## Organizational Boundaries

### Three Approaches

**Operational Control**
- Includes entities whose operating policies the company can direct
- **Most commonly used** and easiest to define
- Covers all subsidiaries and some joint ventures

**Financial Control**
- Includes entities under financial control (usually > 50% ownership)
- Consistent with the consolidation scope of the financial statements
- Suitable for companies with many minority-stake investments

**Equity Share**
- Calculated according to the percentage of ownership
- Used by the financial sector and by complex ownership structures

**Recommendation**: For a first inventory, use the operational control approach, consistent with the consolidation scope of the financial statements. Groups with complex structures should use the financial control approach.

### Common Disputes Within the Boundary
- **Joint ventures (JV)**: Who counts the emissions? Usually whoever directs operations
- **Outsourced manufacturing (OEM / EMS)**: The purchasing company usually does not include these in Scope 1+2 but counts them in Scope 3
- **Franchises**: Determined by whether the company directs operations
- **Leased offices**: Usually included
- **Employee remote work**: Usually counted in Scope 3, Category 7

## Scope 1: Direct Emissions

### Source Categories

**Stationary Combustion**
- Boilers, furnaces, heaters
- Fuels: natural gas, heavy oil, diesel, coal, biomass
- Factors: IPCC 2006, AR5/AR6, Taiwan Ministry of Environment

**Mobile Combustion**
- Company vehicles, forklifts, generators
- Main fuels: gasoline, diesel, LPG
- Liters of fuel × emission factor

**Process Emissions**
- Direct emissions from chemical reactions (cement, petrochemicals, aluminum)
- PFCs and SF6 in the electronics industry

**Fugitive Emissions**
- Refrigerants (HFCs)
- SF6 from electrical equipment
- Natural gas pipeline leaks
- Fire suppressants

### Calculation Example (Scope 1)

```
天然氣鍋爐：
月消耗 100,000 Nm³
係數：2.10 kg CO2e / Nm³
月排放：100,000 × 2.10 = 210,000 kg = 210 tCO2e
```

## Scope 2: Indirect Emissions from Purchased Energy

### Two Calculation Methods

**Location-based**
- Uses the average emission factor of the power grid
- Taiwan 2024 grid factor: about 0.494 kg CO2e / kWh (updated every year)
- **Must be disclosed**

**Market-based**
- Takes into account green power purchases, T-REC, and RE100 commitments
- Contracted green power: that portion is counted as 0 tCO2e (backed by certificates)
- No special contract: use the "residual mix" factor
- **Recommended to disclose both**

### Purchased Steam and Heat
- Rare but must be included
- Comes from central energy plants or cogeneration

### Calculation Example (Scope 2)

```
外購電力：
月用電 5,000,000 度
位置基礎係數：0.494 kg / 度
月排放（位置）：5,000,000 × 0.494 = 2,470,000 kg = 2,470 tCO2e

若其中 2,000,000 度為綠電 PPA：
市場基礎月排放：(5,000,000 - 2,000,000) × 0.494 = 1,482 tCO2e
```

## Scope 3: The Fifteen Categories

### Category 1: Purchased Goods and Services

**Calculation methods**:
- **Spend-based**: Purchase amount × factor (e.g., EEIO factor tables)
- **Average-data**: Purchased quantity × average emissions per unit
- **Hybrid**: Actual data plus spend-based supplementation
- **Supplier-specific**: Supplier-measured data, which is accurate but hard to obtain

**Recommendation**: For a first inventory, use spend-based (fast) and use actual data for key suppliers.

### Category 2: Capital Goods
The embedded carbon when equipment and buildings are acquired. Whether to amortize it or recognize it in the current period is disputed.

### Category 3: Fuel- and Energy-Related Activities
- Upstream mining / transmission and distribution / distillation
- Calculation: fuel activity × upstream factor

### Category 4: Upstream Transportation
- Transport of purchased goods
- Calculation: transport distance × weight × transport-mode factor

### Category 5: Waste Treatment
- Waste incineration, landfill, recycling
- Factors vary widely by treatment method

### Category 6: Business Travel
- Flights (short, medium and long haul), high-speed rail, cars, accommodation
- Many tools / platforms can calculate this automatically

### Category 7: Employee Commuting
- Can be estimated by survey or by using averages
- Remote-work emissions are also included

### Category 8: Upstream Leased Assets
- Emissions from leased facilities / vehicles

### Category 9: Downstream Transportation
- Transport of shipments to customers

### Category 10: Processing of Sold Products
- If intermediate products are sold to customers for further processing

### Category 11: Use of Sold Products
- **Usually the largest for consumer electronics, automobiles, and home appliances**
- Requires estimating product lifetime and usage scenarios

### Category 12: End-of-Life Treatment of Sold Products
- Treatment after the product's life ends

### Category 13: Downstream Leased Assets
- Assets leased out to others for use

### Category 14: Franchises
- Franchise emissions (if applicable)

### Category 15: Investments
- The most critical category for the financial sector
- Use the PCAF (Partnership for Carbon Accounting Financials) method

## SBTi Requirements for Scope 3

- If Scope 3 accounts for ≥ 40% of total emissions → a Scope 3 target must be set
- Coverage ≥ 67% (general companies) or ≥ 90% (FI, financial institutions)
- Targets can be absolute reduction, intensity reduction, or a Supplier Engagement Target

## Factor Sources and Selection

### Commonly Used Factor Databases

**International**
- **IPCC Emission Factor Database** (EFDB)
- **UK DEFRA / BEIS**: Updated every year, covers business travel and transport
- **US EPA**: US power grid, fuels
- **Ecoinvent**: Product life-cycle database (paid)
- **GHG Protocol Scope 3 calculation tool**

**Taiwan**
- **Ministry of Environment National GHG Emission Factor Database** (the most authoritative)
- **Taipower grid emission factor** (the previous year's factor is published each June)
- **CPC Corporation fuel calorific values / factors**

### Selection Principles
- Prefer Taiwan-specific factors (Scope 1, 2)
- If there is no local factor, use an international standard
- Record the version year and keep it consistent with every update
- Use the same factor version for the base year and the current year (otherwise a recalculation is needed)

## Inventory Data Management

### Typical Data Types

**Energy**
- Electricity bills (monthly)
- Natural gas / fuel invoices
- Vehicle refueling records

**Travel**
- Business trip request system
- Accommodation booking data

**Procurement**
- ERP purchase amount summaries
- Raw-material details for key suppliers

**Waste**
- Waste treatment outsourcing contracts + monthly reports

### Data Quality Levels
- **L1 Measured**: Meters, invoices, supplier measurements
- **L2 Calculated**: Activity data × standard factor
- **L3 Estimated**: Spend-based, industry averages
- **L4 Rough estimate**: Analogies, assumptions

**Recommendation**: Use mainly L1-L2 for Scope 1+2 and mainly L2-L3 for Scope 3, and upgrade key categories to L1-L2 year by year.

## 18-Month Timeline for a First Inventory

| Month | Main work |
|---|---|
| 1–2 | Define the organizational boundary, form the project team |
| 3–4 | Design data categories and the collection process |
| 5–6 | Collect Scope 1+2 data |
| 7–8 | Calculate Scope 1+2, document |
| 9–10 | Identify Scope 3 hotspots, calculate the main categories |
| 11–12 | Consolidation and uncertainty analysis |
| 13–14 | Internal review / revision |
| 15–16 | Third-party verification (if performed) |
| 17–18 | External disclosure, customer responses |

## Common Inventory Mistakes and Fixes

### Mistake 1: Double Counting
- Overlap between Scope 2 electricity and Scope 3 Category 3 upstream electricity
- Overlap between self-generated green power and T-REC
- Fix: Define the boundary of each scope clearly and avoid crossover

### Mistake 2: Wrong Activity-Data Units
- Multiplying the electricity bill in currency directly by the factor (wrong); it should first be converted to kWh
- Fix: Check unit consistency

### Mistake 3: Skipping Scope 3 Categories
- Omitting Category 11 (use of products) → it may actually account for most of the emissions
- Fix: List all 15 categories, perform a materiality review, and disclose the reasons for any exclusions

### Mistake 4: Inappropriate Base Year
- Choosing a single year with many special events → distorts target design
- Fix: Use a "3-year average" or disclose the special factors of the single year

### Mistake 5: Boundary Changes Not Recalculated
- Mergers and acquisitions, spin-offs, divestitures → the base year must be adjusted
- Fix: Update according to the GHG Protocol recalculation rules

## Verification

### ISO 14064-3
- Third-party verification body
- Two levels: **reasonable assurance** (high confidence) / **limited assurance** (moderate confidence)
- Output: verification statement

### Verification Bodies in Taiwan
- ITRI, Metal Industries Research & Development Centre, SGS, BV, TÜV, etc.

### Verification Process
1. Contract and scope definition
2. Document review
3. On-site verification (sampling)
4. Verification report
5. Communication of key findings

### Uses of Verification
- Regulatory compliance (e.g., in Taiwan, companies emitting more than 25,000 tonnes per year require mandatory verification)
- Customer trust (CDP, Apple suppliers)
- SBTi-related requirements

## Further Reading

- GHG Protocol Corporate Accounting and Reporting Standard (Revised Edition)
- GHG Protocol Corporate Value Chain (Scope 3) Accounting and Reporting Standard
- ISO 14064-1:2018 Specification with guidance at the organization level
- ISO 14067:2018 Carbon footprint of products
- Taiwan Ministry of Environment, *Principles for GHG Inventory and Verification Management* (溫室氣體盤查與查驗管理原則)
- IPCC AR6 (2021–2023) Climate Change Assessment Report
- CDP Climate Change Questionnaire (updated annually)
