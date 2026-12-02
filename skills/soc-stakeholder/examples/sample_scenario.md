# Example: AI Customer Service System Adoption Stakeholder Analysis

## Scenario

**User question:**
"I'm responsible for driving the AI customer service system adoption project at Nexora, an e-commerce platform (Taiwan, about 400 employees). It's scheduled to go live in Q3 2026, replacing the current process that relies mainly on human customer service. I'm worried that the IT department, the customer service manager and the customer service staff will resist, but I'm also not sure who else needs to be brought on board. Can you help me with a stakeholder analysis?"

---

## Analysis

### Step 1: Identify all stakeholders

First list everyone who may be affected or who has influence, **not limited to the three parties the user already worries about**:

| # | Stakeholder | Identity |
|---|-------------|----------|
| 1 | CEO Chen Xinhong (陳信宏) | Internal — final budget approver |
| 2 | VP of Operations Wu Peijun (吳珮君) | Internal — project owner, direct sponsor |
| 3 | Head of IT Lin Junting (林俊廷) | Internal — responsible for technical integration |
| 4 | Customer Service Center Manager Huang Yating (黃雅婷) | Internal — owner of the current process |
| 5 | Customer service staff (35 people) | Internal — work arrangements directly affected |
| 6 | AI customer service vendor VoiceCore | External — system integration partner |
| 7 | Incumbent customer service platform vendor Zenline | External — may be replaced when its contract expires |
| 8 | Chief Legal Officer Wang Shaoping (王紹平) | Internal — personal data protection law / AI compliance review |
| 9 | Marketing department (brand side) | Internal — guardian of customer experience consistency |
| 10 | Large enterprise customers (B2B, top 20) | External — direct end users of the customer service |

> **Iron Law enforced**: The user originally worried only about three parties: IT, the customer service manager and the customer service staff. This step adds the Chief Legal Officer (compliance risk), Zenline (potential resistance), B2B customers (experience impact) and the marketing department (brand risk). Any one of them, if overlooked, could become a black swan in Q3.

---

### Steps 2 & 3: Assess Power / Interest and classify into quadrants

| Stakeholder | Power | Interest | Quadrant | Stance |
|-------------|-------|----------|----------|--------|
| CEO Chen Xinhong | High | Low | Keep Satisfied | Neutral (cares about ROI and risk) |
| VP of Operations Wu Peijun | High | High | Manage Closely | Supportive (project sponsor) |
| Head of IT Lin Junting | High | High | Manage Closely | Resistant (API integration is highly complex) |
| Customer Service Manager Huang Yating | Medium | High | Manage Closely | Resistant (worried her department's standing will decline) |
| Customer service staff (35 people) | Low | High | Keep Informed | Resistant (worried about layoffs) |
| VoiceCore | Low | High | Keep Informed | Supportive (wants a fast launch) |
| Zenline | Low | High | Keep Informed | Resistant (does not want to be replaced) |
| Chief Legal Officer Wang Shaoping | High | Medium | Keep Satisfied | Neutral (needs compliance confirmation) |
| Marketing department | Low | Medium | Monitor | Neutral (concerned about brand consistency) |
| Large B2B customers | Medium | Medium | Monitor | Neutral (expect no drop in experience) |

### Power-Interest Matrix

| | Low Interest | High Interest |
|---|---|---|
| **High Power** | CEO Chen Xinhong, Chief Legal Officer Wang Shaoping | VP of Operations Wu Peijun, Head of IT Lin Junting, Customer Service Manager Huang Yating |
| **Low Power** | Marketing department, large B2B customers (initially) | Customer service staff, VoiceCore, Zenline |

---

### Steps 4 & 5: Deep dive into each party's position + identify conflict points

**Biggest risk: Head of IT Lin Junting (high power × resistant)**
- Surface position: "The API integration is too complex; Q3 is simply not achievable."
- Underlying interest: Worried that a failed integration will leave the IT department taking the blame, and that existing staff are already at full capacity.
- Response: Involve IT in the vendor selection process, clearly define VoiceCore as responsible for the integration layer, and limit IT to acceptance testing.

**Second risk: Customer Service Manager Huang Yating (medium power × resistant)**
- Surface position: "AI can't handle complex issues, and complaints will increase."
- Underlying interest: Worried that the department will shrink from 35 people, undermining her standing as a manager.
- Response: Reposition the customer service department as an "AI oversight and exception-handling center," and promote Huang Yating to head of AI quality management.

**Conflict point: VoiceCore vs. Zenline**
- Zenline's contract expires in September 2026. If it learns it will be replaced, it may become less cooperative on support.
- Handling: Do not disclose the replacement plan to Zenline before June 2026, and maintain the current SLA service level.

---

## Result

# Stakeholder Analysis: Nexora AI Customer Service System Adoption (Target: Go-live in Q3 2026)

## Stakeholder Map
| Stakeholder | Role | Power | Interest | Stance | Quadrant |
|-------------|------|-------|----------|--------|----------|
| CEO Chen Xinhong | Budget approval | H | L | Neutral | Keep Satisfied |
| VP of Operations Wu Peijun | Project owner | H | H | Supportive | Manage Closely |
| Head of IT Lin Junting | Technical integration | H | H | Resistant | Manage Closely |
| Customer Service Manager Huang Yating | Process owner | M | H | Resistant | Manage Closely |
| Customer service staff (35 people) | Direct users | L | H | Resistant | Keep Informed |
| Chief Legal Officer Wang Shaoping | Compliance review | H | M | Neutral | Keep Satisfied |
| VoiceCore | System vendor | L | H | Supportive | Keep Informed |
| Zenline | Incumbent platform vendor | L | H | Resistant | Keep Informed |
| Marketing department | Brand guardian | L | M | Neutral | Monitor |
| Large B2B customers | End users | M | M | Neutral | Monitor |

## Engagement Plan
| Stakeholder | Strategy | Frequency | Channel | Core message |
|-------------|----------|-----------|---------|--------------|
| CEO Chen Xinhong | Monthly ROI summary, no more than 2 pages | Monthly | Written report | "Expected annual labor cost savings of NTD 12 million, with a target 15% reduction in complaint rate" |
| VP of Operations Wu Peijun | Joint decision-making, give her a champion role | Weekly | 1:1 meeting | Collaboration partner; provide material for external communications |
| Head of IT Lin Junting | Involve in vendor selection, clearly split integration responsibilities | Weekly | Working meeting | "VoiceCore owns the API layer; IT only handles acceptance, with no additional staffing burden" |
| Customer Service Manager Huang Yating | Redesign her role, co-design SOPs early | Biweekly | 1:1 + workshop | "The department is becoming an AI quality center, and you are the head of AI governance" |
| Customer service staff | Communicate the layoff policy transparently (no forced layoffs), provide reskilling | Monthly + milestones | All-hands briefing | "AI handles repetitive questions so you can focus on high-value interactions; a transition allowance of NTD 50,000 per person" |
| Chief Legal Officer Wang Shaoping | Submit the data protection impact assessment (DPIA) for review early | Milestones | Written review | "Complies with Article 6 of the Personal Data Protection Act; the DPIA is complete, please confirm the compliance framework" |
| VoiceCore | Clear milestones and acceptance criteria, avoid overpromising | Biweekly | Project meeting | Manage expectations on the go-live schedule |
| Zenline | Maintain a normal working relationship through September 2026 | Per existing contract | Routine contact | Do not disclose the replacement plan |

## Conflict Points
| Conflict | Parties involved | Resolution direction |
|----------|------------------|----------------------|
| IT integration complexity vs. Q3 timeline | Head of IT vs. VP of Operations | VoiceCore takes responsibility for the integration layer and IT only does acceptance; if Q3 proves infeasible after assessment, decide on a delay in April rather than have it blow up in July |
| Anxiety over department standing vs. system adoption | Customer service manager vs. project team | Redefine the customer service department's responsibilities, name Huang Yating as head of AI quality management, and include her in the RACI matrix |
| Layoff concerns vs. efficiency goals | Customer service staff vs. management | Commit to a 12-month layoff freeze, provide a reskilling allowance, and publicly explain the headcount plan |
| Replacing the existing platform vs. stability during the transition | Zenline vs. project schedule | Do not reveal the replacement intent before June 2026; start the formal migration process after July |

**Immediate actions (this week):**
1. Schedule a 1:1 with Head of IT Lin Junting to jointly confirm the boundaries of integration responsibility
2. Submit a draft DPIA to the Chief Legal Officer to obtain in-principle compliance confirmation
3. Co-draft a responsibilities document for the "AI Quality Management Center" with Customer Service Manager Huang Yating
