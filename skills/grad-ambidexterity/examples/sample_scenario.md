# Example: Diagnosing Exploration–Exploitation Imbalance at a Mid-Sized Taiwanese SaaS Company

## Scenario

**Company background**: Nexlink Solutions is a homegrown Taiwanese B2B SaaS company founded in 2015. Its flagship product is an ERP system for small and medium-sized businesses. Annual revenue is NT$420 million and it has 180 employees.

**User question**:
> Our core ERP product is stable, with a 68% gross margin, but over the past two years our growth rate has dropped from 30% to 8%. Three years ago we set up an "AI Innovation Lab" and invested NT$30 million, but no product has launched. The board is now pressuring us to shut the lab down and put the headcount back into the core product. I'm not sure that's the right decision.

## Analysis

### Step 1: Diagnose the Current Exploration–Exploitation Ratio

| Indicator | Nexlink today | Assessment |
|------|-------------|------|
| R&D spending as % of revenue | NT$30M / NT$420M = **7.1%** | Within the balanced range (5-15%) |
| New-product share of revenue | **0%** (no lab product has launched) | Below the healthy level (20-40%) |
| Project time horizon | Core ERP < 1 year; lab > 3 years, split at both ends | Polarized |
| Failure tolerance | High inside the lab, but close to zero at board level | Structural tension |
| Process formalization | Core business highly rigid; lab has no stage-gate at all | Chaotic |

**Diagnostic conclusion**: On the surface this looks "Balanced" (R&D at 7.1% of revenue), but in substance it is a **double imbalance**:
- The core business is stuck in the **exploitation trap (Competency Trap)**: ERP keeps being optimized, while the response to the SMB shift to the cloud has been slow
- The lab is stuck in the **exploration trap (Failure Trap)**: three years of resource consumption, no market validation, and complete disconnection from the core business

---

### Step 2: Identify the Right Ambidexterity Mode

**Assessment of Nexlink's conditions**:
- 180 employees: mid-sized, able to sustain a separate unit, but with limited resources
- Core business has solid cash flow: qualifies for structural ambidexterity (Structural Ambidexterity)
- The lab is already effectively isolated, but **lacks a senior-leadership integration mechanism**

**Root cause**: The lab uses a **pseudo-structural ambidexterity** (structural separation without integration). Between the exploration unit and the exploitation unit there is no:
- Shared senior integrator (the lab reports directly to the CTO, but the CTO spends 80% of his time on customer-side maintenance)
- Knowledge-transfer mechanism
- Path for exploration results to enter the core product

**Recommended mode**: Correct it into true **structural ambidexterity (Structural Ambidexterity)**, but rebuild the integration layer.

---

### Step 3: Design the Integration Mechanisms

**Redesigning the exploration unit**

| Item | Old design (failed) | New design |
|------|--------------|--------|
| Mission | "AI innovation" (unbounded) | AI workflow automation for ERP customers, with an MVP within 6 months |
| Size | 12 full-time | Cut to 6, with an ERP product-line PM serving part-time as liaison |
| Budget | NT$10M/year (fixed) | NT$6M/year + stage-gate: renewed only if 50 trial customers are reached by month 6 |
| Success metrics | No clear KPIs | Trial customers → paid conversion rate → revenue from add-on modules for core ERP |
| Reporting line | CTO (in form only) | Set up a "Ambidexterity Committee": CEO + CTO + core-business VP, reviewing monthly |

**Adjusting the exploitation unit**

The core ERP team (140 people) keeps its metrics unchanged, with these additions:
- **Exploration touchpoints**: each quarter, 2 ERP engineers rotate into the lab for 4 weeks (knowledge transfer)
- **Market sensing**: monthly interviews with churned customers, with results shared with the exploration unit

**Integration mechanism design**

```
CEO
├── 核心 ERP 事業部（140 人）— 季度收入、NPS、留存率
│   └── 每季輪調 2 名工程師至實驗室
└── AI 創新小隊（6 人）— MVP 里程碑、試用客戶數
    └── 每月「雙元委員會」同步：市場信號 + 技術可行性

共享資源：客戶資料庫存取、銷售管道（不得繞過）
禁止：實驗室直接對外銷售、核心業務挖角實驗室人才
```

---

### Step 4: Rebalancing Triggers

| Condition | Action |
|------|------|
| Core ERP annual growth below 5% for 2 consecutive quarters | Raise the exploration budget to NT$10M and widen the scope of AI modules |
| Lab MVP conversion rate below 5% after 6 months | Disband and regroup with a new direction; do not shut down, to avoid confusing signals |
| A competitor launches a cloud-native ERP (major threat) | Trigger "sequential ambidexterity": freeze new exploration and push the existing MVP to market as fast as possible |
| Core business gross margin falls below 55% | Pause exploration investment and prioritize stabilizing cash flow |

---

## Result

```markdown
# Ambidexterity Assessment: Nexlink Solutions

## Current State Diagnosis
- Balance: Balanced on the surface, doubly imbalanced in substance
- Evidence:
  - Core ERP growth fell from 30% → 8%, with no response to cloud-migration pressure in the SMB market (exploitation trap)
  - AI lab invested NT$30M, three years with no product launched, completely disconnected from the business (exploration trap)
- Risk: Both traps coexist. If unresolved, both lines will collapse within 2-3 years

## Recommended Ambidexterity Mode
- Mode: Structural Ambidexterity, with the integration layer rebuilt
- Rationale: The company is large enough to sustain separate units; the separation already exists but lacks integration,
  and repairing the integration costs less than tearing down and rebuilding

## Design Recommendations
- Exploration unit: Cut to 6 people, focused on ERP AI workflow automation,
  budget NT$6M/year, 6-month stage-gate (50 trial customers)
- Exploitation unit: Core ERP's 140 people unchanged,
  with new exploration touchpoints (quarterly rotation + churned-customer interviews)
- Integration mechanisms: Monthly "Ambidexterity Committee" (CEO + CTO + ERP VP),
  no independent external sales, shared access to the customer database

## Rebalancing Triggers
- Core growth < 5% for 2 consecutive quarters: raise exploration budget to NT$10M
- Lab conversion rate < 5% at 6 months: change direction, do not shut down
- Competitor launches cloud-native ERP: switch to sequential ambidexterity, ship the existing MVP quickly
- Core gross margin < 55%: pause exploration investment
```

**Response to the board's recommendation**: The lab should not be shut down; the integration failure should be fixed instead. The past three years of exploration failure were a structural design problem (no integration, no stage-gate, blank metrics), not a flaw in exploration itself. Shutting it down hastily would push Nexlink fully into the exploitation trap and strip it of the ability to transform during the cloud wave.
