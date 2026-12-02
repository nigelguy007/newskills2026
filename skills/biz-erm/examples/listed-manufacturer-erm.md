# Example: ERM Overhaul Case for a Listed Electronics Manufacturer

## Scenario

**Company**: A listed electronics manufacturer in central Taiwan (pseudonym "Hengchen Technology" (恆晨科技))
- Industry: PCBs and electronic components
- Revenue: NT$11.8 billion (3-year average), gross margin 22%, net margin 5%
- Employees: 1,200 (across Taiwan, China and Vietnam)
- Years listed: 14
- Family shareholding: 35% (founder Chairman Wang's family)

**Triggering events**
- The Financial Supervisory Commission (金管會) corporate governance evaluation has placed the company in the bottom 20% for two consecutive years
- An independent director (two years in office, a former partner at a Big Four firm) demanded a "full overhaul of the risk management system" at the Q4 2025 board meeting
- A major accident (fire) at the Vietnam plant in Q3 2025 cut Q4 revenue by 8%
- The main customer (a European automaker) has started an ESG risk assessment of its supply chain, and Hengchen scored poorly

**Course requirement** (National Taiwan Normal University EMBA, Risk Management final assignment)
> Use the ERM framework (COSO 2017, three lines of defense, risk appetite) to diagnose Hengchen Technology, and design an 18-month ERM implementation roadmap. Length: 5,500–6,500 characters.

---

## 1. Current-State Inventory

### Governance structure
- **Board of directors**: 9 seats (including 3 independent directors), meets quarterly
- **Audit committee**: 3 independent directors (required by law)
- **Risk management committee**: No standalone committee; risk topics sit under the audit committee and are discussed once a year
- **CRO position**: None; the CFO also handles risk management
- **Internal audit office**: 3-person team reporting to the audit committee; the chief auditor reports directly to the convener of the independent directors

### Three lines of defense today
- First line: Each business unit head keeps a department risk list (quality, safety, performance), but the formats are inconsistent
- Second line: **Empty**. There is no independent risk or compliance function; the CFO covers part of it but there is no dedicated staff
- Third line: The three-person internal audit team does solid work, but lacks second-line support when dealing with business units

### Known major risks (past 24 months)
1. Vietnam plant fire (has occurred)
2. Main customer (28% of revenue) demanding ESG improvements
3. US-China trade tensions affecting orders at the China plant
4. Exchange rate volatility (USD, Vietnamese dong)
5. Security vulnerabilities in the aging ERP system
6. Unclear second-generation succession (Chairman Wang's eldest son is the current vice president; the second son is overseas)

### COSO 2017 principle mapping results

| Component | Current score (1–5) | Main gaps |
|---|---|---|
| 1. Governance and culture | 2 | No independent risk committee; conservative culture discourages disclosure |
| 2. Strategy and objective-setting | 1 | No risk appetite statement at all |
| 3. Performance | 2 | Departments have lists but no consolidation and no heat map |
| 4. Review and revision | 2 | No formal review mechanism after major changes |
| 5. Information, communication and reporting | 2 | Risk information is filtered before it reaches the board; no dashboard |

Average maturity: 2.0 (between Ad-hoc and Defined)

---

## 2. Core Gap Diagnosis

### Governance-level gaps
- No dedicated CRO; having the CFO double up raises independence concerns (the CFO manages both risk and financial metrics)
- No standalone risk committee, so there is no room for professional, in-depth discussion
- When independent directors raise risk issues, management often brushes them off with "still under evaluation"

### Risk appetite gaps
- No written risk appetite statement at all
- Business decisions (new markets, major customers, major capital expenditures) have no risk boundaries
- Each department judges its own risk tolerance, with inconsistent standards

### Process-level gaps
- Risk lists are scattered across departments with no consolidation
- No risk heat map and no prioritization
- No KRIs (key risk indicators) and no early-warning mechanism
- Post-incident reviews of major events (such as the Vietnam fire) are not systematic

### Cultural gaps
- Bad news is blocked from traveling upward (the Vietnam fire reached the board 48 hours late)
- Internal audit reports are "polished" before going to the board
- Risk topics take less than 5% of management meeting time
- Frontline employees do not dare to challenge their supervisors' judgment

---

## 3. Risk Appetite Recommendations

### Strategic appetite (board level)
> "Hengchen Technology is willing to take the following risks in pursuit of growth:
> - Initial losses from expansion into new markets (Southeast Asia, India)
> - Revenue volatility during the integration period after acquisitions
> - Uncertainty in technology R&D investment
>
> Hengchen Technology will **never take** the following risks:
> - Production risks that threaten supply stability to core customers
> - Compliance risks involving legal red lines (anti-corruption, antitrust, personal data)
> - Environmental, safety and health incidents that could cause major brand damage
> - Governance and financial risks that endanger its status as a listed company"

### Financial appetite
- Capital expenditure: a single project ≤ 5% of total assets
- Debt ratio: ≤ 55% (industry median)
- Cash flow: minimum reserve covering 12 months of operating needs
- Unhedged FX position: ≤ 5% of quarterly revenue

### Operational appetite
- Dependence on a single customer: ≤ 30%
- Dependence on a single supplier: ≤ 40%
- Capacity at a single plant: ≤ 60% (added after the Vietnam fire)
- Information security incidents: zero tolerance (any level must be reported to the board within 24 hours)

### Compliance and reputation appetite
- Anti-corruption, antitrust, personal data: zero tolerance
- Major ESG controversies: zero tolerance
- General compliance: no more than 3 violations per year (minor or technical)

### Key quantitative thresholds (top-level KRIs)

| Indicator | Green | Yellow | Red |
|---|---|---|---|
| Single-customer share | < 25% | 25–30% | > 30% |
| Single-plant capacity | < 50% | 50–60% | > 60% |
| Debt ratio | < 45% | 45–55% | > 55% |
| Cash reserve (months) | > 12 | 6–12 | < 6 |
| Altman Z-score | > 3 | 1.8–3 | < 1.8 |

---

## 4. Risk Heat Map (Top 12 Risks)

| # | Risk | Category | Likelihood | Impact | Quadrant | Response |
|---|---|---|---|---|---|---|
| 1 | Loss of European automaker customer (ESG) | Strategic | Medium | Catastrophic | Red | Reduce |
| 2 | Another major accident at the Vietnam plant | Operational | Low | Catastrophic | Orange | Reduce + Transfer |
| 3 | Further deterioration of US-China trade relations | Strategic | High | Major | Red | Reduce |
| 4 | Loss of key technical staff | Operational | Medium | Major | Orange | Reduce |
| 5 | ERP security vulnerability exploited | Operational | Medium | Major | Orange | Reduce |
| 6 | Large exchange rate swings | Financial | High | Moderate | Orange | Transfer |
| 7 | Failed second-generation succession | Strategic | Medium | Major | Orange | Reduce |
| 8 | Personal data law violation | Compliance | Low | Major | Yellow | Reduce |
| 9 | Raw material supply disruption | Operational | Medium | Moderate | Yellow | Reduce |
| 10 | Carbon fee raising costs | Compliance | Very high | Moderate | Orange | Reduce + Accept |
| 11 | Competitor M&A hitting market share | Strategic | Medium | Moderate | Yellow | Reduce |
| 12 | Disinformation / brand crisis | Reputation | Low | Major | Yellow | Reduce |

### Detailed ARTA for the top five risks
1. **European automaker ESG**: Reduce. Adopt SBTi, ISO 14064 carbon inventory and a supply chain audit system (pairs with this repo's `biz-net-zero-transition`)
2. **Vietnam plant accident**: Reduce (set up backup capacity across multiple sites) + Transfer (increase insurance)
3. **US-China trade**: Reduce. Accelerate Southeast Asian plant expansion (diversification) and add Change of Law clauses in negotiated contracts
4. **Loss of technical talent**: Reduce. Introduce a key-talent retention program (pairs with this repo's `ops-talent-strategy`)
5. **ERP security**: Reduce. Complete the ERP upgrade and a security audit within 2025

---

## 5. KRI Framework (20 Core Indicators)

### Strategic KRIs (4)
| Indicator | Green / Yellow / Red | Data source | Response |
|---|---|---|---|
| Single-customer revenue share | 25 / 30 / 35% | Sales system | Board discussion |
| New-market revenue share | 5 / 3 / 1% | Sales system | Expansion strategy review |
| R&D as % of revenue | 3.5 / 2.5 / 1.5% | Finance and accounting | Technology committee |
| Patent filing growth rate | +10 / 0 / −10% | R&D | Strategy meeting |

### Operational KRIs (6)
| Indicator | Green / Yellow / Red | Data source | Response |
|---|---|---|---|
| Single-supplier share | 30 / 40 / 50% | Procurement | Diversification |
| Yield rate | > 98% / 95–98% / < 95% | Quality | Production line audit |
| On-time delivery rate | > 98% / 95–98% / < 95% | Production control | Supply chain review |
| Workplace safety incidents (monthly) | 0 / 1 / ≥ 2 | Safety and health | EHS committee |
| Key-talent turnover rate | < 5% / 5–10% / > 10% | HR | Retention program |
| ERP system outages (monthly) | 0 / 1 / ≥ 2 | IT | Emergency response |

### Financial KRIs (4)
| Indicator | Green / Yellow / Red | Data source | Response |
|---|---|---|---|
| Debt ratio | < 45% / 45–55% / > 55% | Financial statements | Capital structure review |
| Cash reserve (months) | > 12 / 6–12 / < 6 | Financial statements | Emergency financing |
| Altman Z-score | > 3 / 1.8–3 / < 1.8 | Financial analysis | Financial health review |
| FX position VaR (daily) | < $150K / 150–300K / > $300K | Finance | Hedging triggered |

### Compliance and reputation KRIs (4)
| Indicator | Green / Yellow / Red | Data source | Response |
|---|---|---|---|
| Regulatory violations (annual) | 0 / 1–2 / ≥ 3 | Compliance | Improvement plan |
| Major media incidents (quarterly) | 0 / 1 / ≥ 2 | Public relations | Crisis activation |
| ESG rating | A / B / C | External rating | ESG review |
| Employee grievance cases | < 5 / 5–10 / > 10 | HR | Investigation and improvement |

### Information security and IT KRIs (2)
| Indicator | Green / Yellow / Red | Data source | Response |
|---|---|---|---|
| Security incidents (monthly) | 0 / 1 / ≥ 2 | IT audit | Emergency response |
| Critical system availability | > 99.5% / 98–99.5% / < 98% | IT | SLA review |

---

## 6. Rebuilding the Three Lines of Defense

### First line (business units)
- **Responsibility**: Own day-to-day risk and carry out control measures
- **New**: Each business unit appoints a "Risk Champion" (not full-time, but reports monthly)
- **KPIs added**: Risk event incidence rate, KRI target attainment rate

### Second line (risk / compliance, newly built)
- **New CRO position**: Reports to the (proposed) board risk management committee, and administratively to the CEO
- **Team**: CRO + 2 risk managers + 1 compliance officer
- **Responsibilities**: Maintaining the risk appetite statement, the KRI dashboard, cross-department coordination, training
- **Budget**: NT$8–12 million per year

### Third line (internal audit)
- **Stronger independence**: The chief auditor formally reports to the convener of the audit committee (an independent director)
- **Methodology**: Adopt the IIA IPPF standards, with the audit plan covering ERM effectiveness
- **Staffing**: Expand from 3 to 5 people

### Coordination across the three lines
- Quarterly "Risk Governance Joint Meeting" (all three lines participate)
- Annual external ERM maturity assessment
- Monthly 1:1 between the CRO and the chief auditor (information sharing while safeguarding independence)

---

## 7. Culture and Organization

### CRO role and reporting lines
```
董事會
  ├─ 審計委員會（3 獨董）← 稽核長報告（第三道）
  ├─ 風險管理委員會（擬新設：2 獨董 + 1 董事 + CRO 列席）
  │     └─ CRO（第二道）← 功能報告
  └─ CEO
        ├─ CFO
        ├─ CRO（行政報告）
        └─ 事業部主管（第一道）
```
(Board of Directors: Audit Committee (3 independent directors) ← chief auditor reports (third line); Risk Management Committee (proposed: 2 independent directors + 1 director, CRO attending) └─ CRO (second line) ← functional reporting; CEO ├─ CFO ├─ CRO (administrative reporting) └─ business unit heads (first line).)

### Risk Management Committee (newly established)
- Composition: 2 independent directors + 1 director, with the CRO, CFO and chief auditor attending (once per quarter)
- Meeting frequency: Quarterly, plus ad hoc meetings as needed
- Authority: Review of the risk appetite statement, KRI review, resolutions on major risks, annual ERM assessment

### Training and communication
- Company-wide risk awareness training (annual)
- In-depth ERM training for management (2 days)
- Annual risk-themed training for the board
- Quarterly company-wide risk report (internal newsletter)
- Set up an anonymous "Speak Up" risk disclosure channel

---

## 8. Roadmap (18 Months)

### Months 0–6: Governance framework
- [ ] The board approves the ERM implementation plan
- [ ] Establish the risk management committee
- [ ] Recruit a CRO (external hire, or internal promotion plus outside consulting)
- [ ] Draft the risk appetite statement (2 board workshops)
- [ ] Inventory existing risk lists

### Months 6–12: Processes go live
- [ ] The board formally approves the risk appetite statement
- [ ] Complete a heat map of the top 15 major risks
- [ ] Launch the KRI dashboard (at least 15 indicators)
- [ ] ARTA response plan (for each major risk)
- [ ] Second-line team in place (CRO + 3 staff)

### Months 12–18: Integration and culture
- [ ] Build ERM into the strategic planning process
- [ ] Build ERM into performance appraisals
- [ ] Launch the three-lines joint meeting
- [ ] Complete the first round of culture training for all staff
- [ ] External ERM maturity assessment (target: Defined → Managed)

---

## 9. Risks and Limitations

**Execution risks**
- Hard to recruit a CRO (people with industry experience, second-line expertise and independence are rare)
- Organizational resistance: first-line business heads may see the second line as "looking for trouble"
- Budget crowd-out: the ERM team, systems and consultants cost roughly NT$25 million in the first year

**Cultural risks**
- Family business culture is conservative, and long-tenured employees are not used to open disclosure
- Geographic distance creates a risk-culture gap at the Vietnam plant
- Chairman Wang's personal style affects whether independent directors are truly empowered

**Regulatory change risks**
- FSC ERM requirements are updated every year
- The scope of ESG disclosure (CSRD, ISSB) keeps expanding
- Timelines for the Personal Data Protection Act and the carbon fee

**Limitations of this analysis**
- Some scores rest on public information and assumptions; an actual internal diagnosis would take 3 months
- Financial figures are approximations, and budget estimates are conservative
- Local compliance details for the Vietnam and China plants are not included

---

## Assignment Self-Check List

- [ ] All six frameworks are covered (COSO, three lines of defense, risk appetite, heat map, KRI, culture)
- [ ] The heat map lists at least 10 risks, with category, quadrant and ARTA
- [ ] KRIs are specific (indicator, threshold, data source, response), 15 or more
- [ ] Independence and coordination across the three lines are clear
- [ ] The CRO reporting line does not blur the second and third lines
- [ ] The roadmap is phased, with deliverables at each phase
- [ ] Execution, cultural and regulatory risks are all acknowledged
- [ ] Cites the original COSO 2017 or ISO 31000 text
- [ ] The final draft is revised by hand (AI used only as structural scaffolding, in line with academic integrity)
