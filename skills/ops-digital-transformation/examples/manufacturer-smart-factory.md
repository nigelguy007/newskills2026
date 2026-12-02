# Example: Smart Factory and DX Integration for a Traditional Manufacturer

> This example is an anonymized adaptation of a central-Taiwan machine-parts manufacturer. It demonstrates DX (digital transformation) planning driven by operational efficiency.

## Case Summary

"Jingfeng Precision" (晶豐精密) is a precision machine-parts manufacturer in central Taiwan:
- Revenue NT$2.5 billion, 680 employees, 2 plants (Taichung + Vietnam)
- Main customers: automotive parts, machine tools, aerospace (B2B)
- Gross margin 18% (down 4 percentage points over the past 5 years)
- Key challenges in 2025:
  - Labor shortage (local workers don't stay, foreign worker visas are restricted)
  - Customers demand 30% shorter lead times and quality Cpk > 1.67
  - ESG requirements (carbon inventory, energy management)
  - Price competition (new plants in China and Vietnam entering the market)
- In Q4 2025, the owner Chairman Wu (66) and his second-generation successor, General Manager Wu (41, MBA + 10 years at foreign firms), jointly commissioned a DX strategy

## Why Diagnosis

### External Pressures

**Customer requirements**
- Automotive customers require IATF 16949 + data traceability
- Aerospace customers require AS9100 + process quality SPC (statistical process control)
- Machine-tool customers require real-time MES (manufacturing execution system) data sharing

**Regulation and environment**
- Carbon fee starts in 2026 (Jingfeng emits 28,000 tons per year)
- CBAM (carbon border adjustment mechanism) (some customers export to the EU)
- Tighter labor inspections

**Market**
- Chinese competitors have large capacity and prices 20–30% lower
- New Vietnamese plants coming online (2024–2026)
- Supply chain restructuring from US manufacturing reshoring

### Internal Needs

**Efficiency**
- OEE (overall equipment effectiveness) is 62% (industry benchmark 85%)
- Average changeover time is 2.5 hours (benchmark 30 minutes)
- Defect rate is 3.2% (customers require <1%)

**Workforce**
- Direct labor averages 12 years of tenure and is 48 years old on average
- Young people are unwilling to work on the production line
- Shift handovers interrupt production flow

**Management**
- Production data lives in the plant manager's head
- Profit and loss is only known at month-end close
- Quality traceability takes 3–5 days

### Cost of Not Acting

- Revenue falls to NT$2 billion by 2028
- Key customers move orders elsewhere (an automotive customer already issued a warning in 2025)
- Labor shortage reduces capacity

## Maturity Assessment

| Pillar | Current | Industry benchmark | Target (2030) |
|---|---|---|---|
| Strategy | L1 | L3 | L3 |
| CX (customer experience) | L2 | L3 | L3 |
| Process | L1 (mostly manual) | L3 | L4 |
| Data | L1 (mostly paper) | L2.5 | L3.5 |
| Technology | L1 (outdated) | L3 | L3.5 |
| Organization | L1 | L2 | L3 |

**Main gaps**: process, data, technology, organization.

## What: DX Centered on the Smart Factory

### Three Main Thrusts

**Thrust 1: Smart Manufacturing**
- Connected equipment and real-time monitoring
- Digitized production data and digital work orders
- Predictive maintenance and automated quality SPC
- Goal: OEE 62% → 78%, defect rate 3.2% → 1%

**Thrust 2: Supply Chain Digitization**
- ERP + MES + SCM integration
- API connections to customer systems
- Supplier collaboration platform
- Goal: 30% shorter lead times, +20% inventory turnover

**Thrust 3: Data-Driven Decisions**
- Real-time P&L dashboards
- Production line / customer profitability analysis
- Real-time ESG monitoring
- Goal: month-end close → daily close, automated ESG reporting

### 3-Year / 5-Year Targets

| Metric | 2025 | 2028 | 2030 |
|---|---|---|---|
| Revenue | NT$2.5B | NT$3.0B | NT$3.6B |
| Gross margin | 18% | 22% | 25% |
| OEE | 62% | 72% | 78% |
| Defect rate | 3.2% | 1.8% | 1.0% |
| Lead time (average days) | 45 | 35 | 30 |
| Carbon intensity (kg per NT$10,000 of revenue) | 1120 | 900 | 750 |
| Employee productivity | Baseline | +15% | +25% |

## How: 5-Year Blueprint

### Phase 1 (2026): Foundation and Pilots

**Systems layer**
- ERP upgrade (on-premises → hybrid cloud)
- First MES rollout (pilot on 2 lines at the Taichung plant)
- Equipment connectivity retrofit (10 critical machines)
- Data platform kickoff

**Organization layer**
- Recruit a CDO (chief digital officer) (could be promoted from VP of IT or hired externally)
- Set up a DX office (8 people)
- DX ambassadors in each department

**Capability building**
- Digital tools training for engineers
- Production-line supervisor app rollout (production reporting, quality entry)
- Basic digital literacy training for veteran employees

**Quick Wins**
- One smart production line pilot (6 months)
- Real-time production dashboard goes live (large screen in the plant office)
- Automatic notification of quality anomalies

### Phase 2 (2027–2028): Full Digitization

**Smart manufacturing**
- Extend MES to all production lines
- Equipment IoT covers 80%
- Automated SPC (statistical process control)
- Predictive maintenance AI model (top 20 critical machines)
- AR-assisted repair (remote expert support)

**Supply chain**
- SCM system integration
- EDI / API connections with major customers (BMW, an automotive parts supplier, a machine-tool maker)
- Supplier collaboration platform
- Smart scheduling (AI optimization)

**Vietnam plant in sync**
- Replicate the Phase 1 architecture in Vietnam
- Headquarters monitors Vietnam output in real time

**Decision systems**
- Real-time P&L dashboards (business-unit → production-line level)
- Product / customer / order profitability analysis
- Real-time carbon emissions dashboard

### Phase 3 (2029–2030): Intelligence and Platforms

**Automation and unmanned operation**
- Prefer automated equipment in new purchases
- AGVs (automated guided vehicles) for in-plant logistics
- AI vision inspection (for some items)
- Electronic labels, RFID

**Platforms**
- Data products: give customers real-time production / quality data
- Join industry-wide platforms (such as the machine-tool industry's M-Team)
- Share predictive maintenance data with customers

**New business model pilots**
- Value-added services: engineering data consulting
- Product × service: "parts + remote maintenance"

## Governance Design

### Steering Committee
- Chairman Wu (family chairman) + GM Wu (CEO) + 1 independent director + CFO + COO + CDO
- Quarterly meetings
- Authority: investments over NT$300 million, organizational changes, annual strategy

### DX Office
- Reports directly to the CEO
- 8 people (year 1) → 20 people (year 3)
- Teams: MES / equipment IoT, data / AI, ERP / supply chain, change management

### New Roles

**CDO**
- Promoted from VP of IT (preferred internal option) or hired externally
- Reports directly to the CEO
- Annual budget NT$200–300 million

**Chief Data Officer (CDA)**
- Oversees data governance + dashboards + AI
- Reports to the CDO

**VP of Smart Manufacturing**
- New role under the COO
- Responsible for MES, equipment integration, and production-line transformation

## Operating Model Redesign

### Organization (2030)

```
                吳董（董事長）
                  │
              吳總（CEO）
                  │
   ┌──────────────┼────────────┬──────────┐
   COO           CDO         業務副總     CFO
   │              │
   智慧製造副總  DX 辦公室
   品質        資料與 AI 團隊
   生產        系統團隊
   設備維護
```

### Talent Strategy

**External hiring**
- Recruit 20 people externally (within 3 years): data engineers, MES engineers, data analysts, UX designers (for factory apps)

**Reskilling**
- Mid-level managers: smart factory management training
- Supervisors: digital tools and data interpretation
- Technicians: basic tools (mobile apps, dashboards)

**Bridging generations**
- Pair veteran technicians with young engineers
- Know-how documentation project (digitizing the experience of veteran line masters)

### Cultural Change

- "Data First" declaration
- A 15-minute Daily Review each week (production-line data)
- Managers no longer make "gut-feel decisions" and must cite data

## Investment Required

| Item | 3 years (NT$100M) | 5 years (NT$100M) |
|---|---|---|
| ERP upgrade | 1.5 | 2 |
| MES + equipment IoT | 3 | 5 |
| Data platform + AI | 1.5 | 3 |
| Supply chain systems | 1 | 2 |
| Vietnam plant sync | 1.5 | 2 |
| Automation equipment | 2 | 5 |
| Talent + training | 1.5 | 3 |
| External consultants | 0.5 | 1 |
| **Total** | **approx. 12.5** | **approx. 23** |

### Financial Payback

**Savings and benefits** (cumulative over 3 years)
- OEE improvement: approx. NT$800 million in added output value
- Lower defect rate: approx. NT$200 million in savings
- Labor efficiency: approx. NT$300 million
- Shorter lead times → more customer orders: approx. NT$500 million
- **3-year cumulative benefit**: approx. NT$1.8 billion

**Payback period**: approx. 2.5–3 years

## ESG × DX Integration

### Two-Way Benefits

**ESG benefits from DX**:
- Real-time energy monitoring → 8–12% energy savings
- Supply chain visibility → Scope 3 inventory
- Predictive maintenance → longer equipment life, less waste
- Automation → fewer workplace safety incidents

**DX needs driven by ESG**:
- Carbon inventory needs automation
- ESG reporting needs data support
- Customer ESG requirements need data to respond with

**Integration recommendations**:
- DX office and sustainability office meet monthly
- Include ESG metrics in DX KPIs
- Reserve an ESG data module in the data platform

## Family Business Governance Considerations

### Father-and-Son Dual Track

**Chairman Wu (family chairman)**
- Keeps: strategic direction, approval rights over large investments, customer relationships
- Lets go of: daily operations, IT decisions, talent

**GM Wu (CEO)**
- Leads: DX strategy and execution
- Faces: resistance from long-serving executives and the older generation of technicians

### Handling Long-Serving Executives

- Senior VPs (Zhang, Wang, Lin) average 25 years of tenure
- Strategy: keep their titles, give them a "smart factory coach" role, phase them into semi-retirement
- Do not push roughly; let them save face

### Accelerating Succession
- DX success = proof of GM Wu's leadership
- Builds the board's trust
- GM Wu takes over in substance within 3–5 years

## KPIs

### CEO (GM Wu)
- 2028 revenue NT$3.0 billion, gross margin 22%
- OEE 72%, defect rate 1.8%

### CDO
- Maturity-level progression
- MES / IoT / data coverage rate
- System availability > 99.5%

### COO / VP of Smart Manufacturing
- OEE
- Defect rate
- On-time delivery rate
- Workplace safety incidents

### CFO
- Share of DX projects on budget
- ROI realization progress

## Key Risks

1. **Disagreement within the family**: if Chairman Wu goes back on letting go, DX progress stalls
2. **Resistance from veteran employees**: production-line staff dislike digital tools
3. **Technology selection**: a wrong MES or ERP choice affects the next 5 years
4. **Vietnam plant complexity**: geographic distance, regulatory differences
5. **Customer cooperation**: customer EDI connections require their cooperation
6. **Cybersecurity risk**: connecting equipment widens the attack surface
7. **Talent attrition**: trained digital talent get poached by the electronics industry

## Contingency Plans

**If resistance from long-serving executives is severe**:
- Pilot at the new plant / new lines and leave existing ones alone
- Port the approach over after it succeeds

**If a technology selection turns out wrong**:
- Reserve a 6-month "replacement window"
- Include exit clauses in contracts

**If short-term EPS pressure is heavy**:
- Invest in stages, slowing by 1 year
- Prioritize keeping the "foundation + customer-required" items

## Student Reflection Questions

1. If Chairman Wu suddenly goes back on his word and says "don't touch the old system," how should GM Wu push DX? What alternative paths exist?
2. Should the DX pace at the Vietnam and Taichung plants be "in sync," or "Taichung first, Vietnam later"? Compare the pros and cons.
3. If the external CDO hire fails and there is no suitable internal candidate, can DX be postponed? If not, what are the alternatives?

---

## Teaching Points of This Example

- **Operational-efficiency-driven DX**: different from the customer-experience-driven DX of retail clients
- **Smart factory = an integrated strategy**: not a single system, but MES + IoT + ERP + data
- **ESG × DX integration**: the two tracks work together rather than separately
- **Second generation of a family business driving DX**: father-and-son dual track, handling long-serving executives, accelerating succession
- **Change management in a traditional-industry workforce**: preserve veteran employees' know-how + attract young people
