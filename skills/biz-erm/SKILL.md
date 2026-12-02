---
name: biz-erm
description: 'Lays out an enterprise risk management framework: COSO ERM 2017 components, ISO 31000, three-lines roles, risk appetite statements, risk heatmaps and key risk indicators, with Taiwan FSC governance context. Use when the user says "ERM implementation", "risk appetite statement", or "set up a risk committee".'
metadata:
  category: WP-09 Business School — Management
  tags:
  - erm
  - risk-management
  - coso
  - iso-31000
  - three-lines-of-defense
  - risk-appetite
  - risk-heatmap
  - governance
  - emba
  audience: Working-professional EMBA students in Taiwan, directors / independent directors, CFOs, chief audit executives, chief risk officers, compliance heads
license: MIT
---

## When to use

- Designing a risk governance structure with a CRO or risk committee
- Drafting a board-approved risk appetite statement
- Responding to a governance health check after a corporate incident

# Enterprise Risk Management (ERM) Framework

## Positioning

**Why EMBA students need to learn the ERM framework**

Enterprise risk management in Taiwan tends to fall into one of two extremes:
- **Over-tooling**: only financial-risk VaR and credit scoring, with no governance structure
- **Over-formalism**: a risk committee exists but only holds meetings, with no risk appetite and no KRI trigger mechanism

This skill pulls the discussion back to the "framework + governance" layer, integrating COSO ERM 2017 and ISO 31000 so that students can:
1. Diagnose in layers (governance → culture → process → tools)
2. Design an executable risk-governance structure
3. Avoid the "reports but no action" ERM trap

**Boundaries with neighboring Asgard skills**
- `algo-risk-altman-z` — financial distress prediction (a single quantitative tool)
- `algo-risk-benford` — fraud-detection mathematics
- `algo-risk-credit` — credit risk scoring
- `algo-risk-var` — market risk VaR
- `grad-governance` — corporate governance theory
- **This skill** — an integrated risk-management framework that coordinates four layers: governance structure, risk appetite, culture, and tools

## When to Use

**Trigger conditions**
- The company is adopting ERM or restructuring its existing risk management
- FSC (Financial Supervisory Commission) corporate governance evaluation, ESG risk disclosure
- Setting up a risk management committee or a Chief Risk Officer (CRO) position
- Rebuilding the three lines of defense (especially before an IPO or in financial services)
- Professionalization of family businesses, risk governance for large projects
- A "risk-governance health check" after a corporate crisis

**Not applicable**
- Calculation of a single risk quantity → Asgard `algo-risk-*`
- Real-time communication during a crisis event → Asgard `pr-crisis-communication`, `pr-crisis-response`
- ESG sustainability disclosure → this repo's `biz-net-zero-transition`, Asgard `grad-sustainability`
- Contractual and legal risk → Asgard `law-contract`, `law-gdpr-pdpa`

## IRON LAW — Three Iron Laws of ERM

```
IRON LAW 1: ERM is not a risk list; it is decision quality
The ultimate purpose of ERM is not to track 500 risks,
but to make every major decision "pursue appropriate returns within acceptable limits."
ERM that is not linked to strategy and decisions = premium auditing, not ERM.
```

```
IRON LAW 2: Risk appetite is the board's business
"How much risk the company is willing to take in pursuit of returns" must be defined by the board.
Management can only make decisions within the appetite range.
ERM without a written appetite statement = driving blind; a risk culture cannot be built.
```

```
IRON LAW 3: Each of the three lines does its own job, and none replaces another
The first line (business units) owns and manages risk;
the second line (risk / compliance) oversees methods and coordinates policy;
the third line (internal audit) independently verifies the effectiveness of the first two.
The most common failures: the second line replaces the first (the risk department becomes a risk babysitter),
      or the third line shares an office with the second (independence is lost).
```

## Rationalization Table — When Claude is tempted to say "this case is an exception," ask first

| Possible thought | But the Iron Law still applies, because |
|---|---|
| "Listing 50 risks on a heatmap counts as ERM go-live" | A heatmap is only an intermediate product; it must link back to strategy and major decisions, otherwise it is just "premium auditing" |
| "Management can draft a risk appetite first and have the board ratify it later" | The appetite statement is a board responsibility that cannot be delegated; it must be marked "not approved by the board = no governance effect" |
| "A small company can let the risk department double as internal audit to save headcount" | The second line replacing the third = loss of independence; even if headcount is combined, the reporting lines must be separate (internal audit reports to the audit committee) |

## Framework 1: COSO ERM 2017 (Five Components, Twenty Principles)

The 2017 COSO edition deeply integrates ERM with strategy and performance. The five components:

```
┌─────────────────────────────────────────────┐
│ Component 5: Information, Communication      │
│   and Reporting                              │
│   Risk Information Governance                │
├─────────────────────────────────────────────┤
│ Component 4: Review and Revision             │
│   Review and Revision                        │
├─────────────────────────────────────────────┤
│ Component 3: Performance (core)              │
│   Performance — risk identification,         │
│   assessment, response selection             │
├─────────────────────────────────────────────┤
│ Component 2: Strategy & Objective-Setting    │
│   Strategy & Objective-Setting               │
├─────────────────────────────────────────────┤
│ Component 1: Governance & Culture            │
│   Governance & Culture                       │
└─────────────────────────────────────────────┘
```

### Summary of the Twenty Principles (grouped by component)

**Component 1: Governance & Culture (Principles 1–5)**
1. Exercises board risk oversight
2. Establishes operating structures
3. Defines the desired culture
4. Demonstrates commitment to core values
5. Attracts, develops, and retains capable individuals

**Component 2: Strategy & Objective-Setting (Principles 6–9)**
6. Analyzes business context
7. Defines risk appetite
8. Evaluates alternative strategies
9. Formulates business objectives

**Component 3: Performance (Principles 10–14)**
10. Identifies risk
11. Assesses severity of risk
12. Prioritizes risks
13. Implements risk responses
14. Develops a portfolio view

**Component 4: Review & Revision (Principles 15–17)**
15. Assesses substantial change
16. Reviews risk and performance
17. Pursues improvement in enterprise risk management

**Component 5: Information, Communication & Reporting (Principles 18–20)**
18. Leverages information and technology
19. Communicates risk information
20. Reports on risk, culture, and performance

## Framework 2: Three Lines Model (IIA 2020 Edition)

```
┌───────────────────────────────────────────────┐
│ Governing body (Board / Audit Committee /      │
│ Risk Committee)                                │
│    Oversight, accountability, ultimate risk    │
│    responsibility                              │
└───────────────────────────────────────────────┘
               ↑ Reports     ↑ Reports       ↑ Reports
┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│ First line    │ │ Second line   │ │ Third line    │
│ Business /    │ │ Risk /        │ │ Internal      │
│ Operations    │ │ Compliance    │ │ audit         │
│              │ │ Financial     │ │              │
│ Owns and     │ │ control       │ │ Independently │
│ manages      │ │ Provides      │ │ verifies      │
│ day-to-day   │ │ methodology   │ │ effectiveness │
│ risk         │ │ Oversight and │ │              │
│              │ │ challenge     │ │              │
└──────────────┘ └──────────────┘ └──────────────┘
```

**Changes in the 2020 edition**
- Renamed from "Three Lines of Defense" to "Three Lines Model" (emphasizing collaboration rather than confrontation)
- Added "external assurance providers" (accountants, regulators)
- Emphasizes the term "governance," making board responsibility explicit

**Common imbalances in Taiwanese practice**
- Only the first and third lines exist (no second line of risk / compliance)
- The second line has too much power (de facto decision-making, replacing the first line)
- The third line reports to the CFO rather than the audit committee (loss of independence)

## Framework 3: Risk Appetite

### Three-Layer Structure

```
Risk Appetite (strategic layer)
    ↓ Made concrete
Risk Tolerance (performance layer)
    ↓ Quantified
Risk Limits (operational layer)
```

**Example (manufacturing)**
- **Risk Appetite (board level)**: We are willing to bear the currency and political risks that come with emerging-market expansion, but will never bear production risks that could endanger the supply stability of our core products.
- **Risk Tolerance (senior management level)**: Revenue from any single market ≤ 15%; unhedged FX position ≤ 5% of quarterly revenue.
- **Risk Limits (operational level)**: Daily VaR on FX positions ≤ USD 200,000; purchases from any single supplier ≤ 30%.

### Core Clauses of a Risk Appetite Statement

1. **Preamble**: Company vision, risk philosophy (conservative / moderate / aggressive)
2. **Strategic risk appetite**: Acceptable ranges for major strategic areas
3. **Financial risk appetite**: Capital adequacy, liquidity, earnings volatility
4. **Operational risk appetite**: Supply chain, information, people
5. **Compliance and reputation**: Zero tolerance for compliance vs. handling of general compliance gaps
6. **ESG-related**: Climate, sustainability, social issues
7. **Quantitative indicators**: Key KRIs and red / yellow / green thresholds
8. **Review and revision**: Annually or upon major changes

## Framework 4: Risk Identification and Heatmap

### Risk Classification (recommend COSO's five categories + local items)

| Category | Sub-items |
|---|---|
| Strategic risk | Competition, M&A, innovation, business model |
| Operational risk | Supply chain, quality, cybersecurity, people, processes |
| Financial risk | Liquidity, FX, interest rate, credit, tax |
| Compliance risk | Regulatory change, antitrust, labor, personal data |
| Reputation / ESG risk | Brand, media, climate, social issues |

### Risk Heatmap

Two axes: **Likelihood × Impact**

```
Impact ↑
     │ Yellow │ Orange │ Red    │ Red    │
     │ Yellow │ Orange │ Orange │ Red    │
     │ Green  │ Yellow │ Orange │ Orange │
     │ Green  │ Green  │ Yellow │ Yellow │
     │ Green  │ Green  │ Green  │ Yellow │
     └───────────────────────────→ Likelihood
```

**Commonly used five-level scales**
- **Likelihood**: Very low (<5%), low, medium, high, very high (>80%)
- **Impact**: Negligible, minor, moderate, major, catastrophic

### Four Risk Responses (ARTA)

- **Avoid**: Exit the business
- **Reduce**: Control measures
- **Transfer**: Insurance, outsourcing, hedging
- **Accept**: Accept within appetite

**Selection logic**
- Red: Prioritize Avoid / Reduce
- Orange: Reduce / Transfer
- Yellow: Reduce / Accept
- Green: Accept (but keep monitoring)

## Framework 5: Key Risk Indicators (KRI)

### KRI vs. KPI

| KPI | KRI |
|---|---|
| Measures past performance | Warns of future risk |
| Mostly lagging indicators | Mostly leading indicators |
| Measures success | Signals deviation |
| Department level | Cross-department integration |

### Five Elements of KRI Design

1. **Indicator definition**: Clear and computable
2. **Data source**: Can be obtained automatically
3. **Thresholds**: Three bands of green / yellow / red
4. **Response mechanism**: What action is triggered
5. **Owner**: The monitor and the decision-maker

**Example (supply chain risk KRIs)**
| Indicator | Green | Yellow | Red | Response |
|---|---|---|---|---|
| Single-supplier dependence | < 25% | 25–40% | > 40% | Launch diversification plan |
| Days of inventory | 45–60 | 30–45 | < 30 | Emergency procurement |
| On-time delivery rate | > 98% | 95–98% | < 95% | Supplier audit |

## Framework 6: Risk Culture

### Four-Quadrant Diagnosis

```
              Risk transparency
                ↑
   High transp. │ High transp.
   Low account. │ High account.
    ─────────────┼──────────→ Risk accountability
   Low transp.  │ Low transp.
   Low account. │ High account.
                ↓
```

**Healthy state**: High transparency + high accountability

**Common pathologies**
- **High transparency + low accountability**: "Everyone knows there is a problem but no one takes responsibility"
- **Low transparency + high accountability**: "Scapegoats are sought only after something goes wrong; no one dares speak up normally"
- **Low on both**: A blank risk culture, the most dangerous

### Culture Check Questions
- How quickly do employees disclose their own mistakes?
- Can bad news reach the board directly?
- Do the CRO and the CEO have an equal dialogue?
- Can internal audit challenge business units without retaliation?
- How much of the board's discussion time goes to risk topics?

## ERM Implementation Workflow

> Skip steps that do not apply to the case; the following is the full candidate path, not a mandatory checklist.

```
Step 1: Current-state inventory (1–2 months)
  - Governance structure (committees, CRO)
  - Existing risk management activities
  - Inventory of the three lines of defense
  - Known major risks

Step 2: Risk appetite design (2–3 months)
  - Board workshop
  - Strategy alignment
  - Quantified KRI thresholds
  - Formal approval of the appetite statement

Step 3: Risk identification and heatmap (3–6 months)
  - Cross-department workshops
  - Risk classification and assessment
  - Heatmap drawing
  - Prioritize the top 10–15 major risks

Step 4: Risk response and KRIs (6–9 months)
  - ARTA choice for each major risk
  - KRI design and monitoring mechanism
  - Reporting templates

Step 5: Integration and governance (9–12 months)
  - Embed into the strategic planning process
  - Embed into performance appraisal
  - Regular board review cadence
  - Culture activities (training, communication)

Step 6: Continuous improvement (after 12 months)
  - Annual review of the appetite statement
  - Quarterly risk reports
  - Three-lines collaboration meetings
  - ERM maturity assessment (every 2–3 years)
```

## Output Format

```markdown
# ERM Diagnosis and Implementation Recommendations: {Company / Case}

## 1. Current-State Inventory
- Governance structure (board, committees, CRO)
- Current state of the three lines of defense
- Known major risks
- Mapping against COSO 2017 principles

## 2. Core Gap Diagnosis
- Governance-layer gaps
- Appetite-layer gaps
- Process-layer gaps
- Culture-layer gaps

## 3. Risk Appetite Recommendations
- Strategic appetite
- Financial appetite
- Operational appetite
- Compliance / reputation appetite
- Key quantitative thresholds

## 4. Risk Heatmap
- Identify the top 10–15 major risks
- Classification, assessment, heatmap placement
- Risk response choices

## 5. KRI Architecture
- Design 15–25 KRIs by category
- Thresholds, data sources, response mechanisms
- Automation and dashboard

## 6. Rebuilding the Three Lines of Defense
- Responsibilities and authority of each line
- Collaboration mechanisms
- Safeguards for independence

## 7. Culture and Organization
- CRO role and reporting line
- Risk committee composition
- Training and communication

## 8. Roadmap (12–18 months)

## 9. Risks and Limitations
- Resource allocation constraints
- Cultural resistance
- Changes in the compliance framework
```

## Examples

### Correct Application
**Scenario**: A listed electronics manufacturer (NT$12 billion revenue, 1,200 employees) has scored below 20% in the FSC corporate governance evaluation for two consecutive years, and a newly appointed independent director is demanding a full overhaul of the risk management system.

**Diagnosis**:
- Governance: A risk management committee exists but meets once a year; the CRO is held concurrently by the CFO (insufficient independence)
- Appetite: No written appetite statement
- Process: Departments keep scattered risk lists, with no consolidated heatmap
- Culture: Bad news is filtered before reaching the board; the independent director's questions were once brushed aside
- Three lines: The first and third lines exist; the second line is empty

**Recommendations**:
- Within 6 months: Appoint an independent CRO, draft the appetite statement, hold regular quarterly risk management meetings
- Within 12 months: Complete the heatmap and KRIs, launch the risk dashboard, run cross-department workshops
- At 18 months: Annual report and three-lines collaboration mechanism
- Pair with Asgard `algo-risk-altman-z` for quantitative financial-distress warnings

**What is correct here**: All six frameworks are covered, the timeline is reasonable, and quantitative tools are integrated with the governance framework.

### Incorrect Application
- Pushing an ERM system purchase on day one → no governance structure, so the system will sit idle
- Listing 300 risks → violates IRON LAW 1; not linked to decisions
- The CRO reports to the CFO → violates the independence of the three lines of defense
- Letting management set the risk appetite → violates IRON LAW 2; board responsibility cannot be delegated
- The second line replacing the first → violates IRON LAW 3

## Gotchas

- **FSC evaluation is updated**: The corporate governance evaluation indicators are revised every year, so confirm the latest version before citing (usually announced in April each year)
- **CRO is not the chief audit executive**: The CRO belongs to the second line (design and oversight), while the chief audit executive belongs to the third line (independent verification); combining them is a serious error
- **Risk appetite is not zero risk**: "Zero risk appetite" applies only to compliance, ethics, and specific safety issues; zero overall = the company does no business
- **Probability-estimation pitfall in heatmaps**: Low-probability / high-impact events (such as COVID or the Russia-Ukraine war) are easily overlooked; combine with scenario analysis
- **KRI count trap**: Too few (< 10) gives inadequate coverage, too many (> 50) cannot be tracked; 15–25 is the sweet spot for mid-sized firms
- **ISO 31000 vs. COSO differences**: The two share similar ideas but differ in structure. Taiwan-listed companies mainly use COSO (alongside FSC requirements), while ISO is more common in manufacturing and where ISO certification is needed
- **ERM maturity is "climbing stairs"**: Ad-hoc → Defined → Managed → Integrated → Optimized; skipping levels in implementation is bound to fail, so phase it in

## References

- Detailed explanation of COSO ERM 2017 five components and twenty principles → `references/coso-erm-2017.md`
- The 2020 Three Lines Model and Taiwanese practice → `references/three-lines-model.md`
- Risk appetite statement template and industry examples → `references/risk-appetite-template.md`
- Taiwan FSC corporate governance evaluation and ERM requirements → `references/tw-governance-regulation.md`
- Context of NTNU / NCCU EMBA risk management courses → `references/emba-risk-courses.md`
- Extensions: Asgard `algo-risk-altman-z`, `algo-risk-benford`, `algo-risk-credit`, `algo-risk-var`, `grad-governance`, this repo's `biz-corporate-governance`, `biz-net-zero-transition`

Skipped: no checks run; I rendered 師大／政大／陽交 as NTNU / NCCU / NYCU from the standard abbreviations, so confirm them if the originals meant something else.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
