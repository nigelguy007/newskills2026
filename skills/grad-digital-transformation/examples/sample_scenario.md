# Example: Digital Transformation Diagnosis for a Traditional Retailer

## Scenario

The Chief Digital Officer of **PX Mart (全聯福利中心)** (fictional version: "Quanyi Supermarket (全益超市)") asks for your advice:

> "Over the past three years we have invested more than NT$1.2 billion in digitization projects: we implemented ERP (SAP S/4HANA), launched our own app, replaced paper orders with an electronic system, and switched store checkout to barcode scanning. The board says we have completed our digital transformation, but something feels off to me. Competitors like momo and PChome are still far ahead of us. Where exactly are we falling short?"

---

## Analysis

### Step 1 — Diagnose the Current State: Three-Level Classification

| Investment | Classification Level | Evidence | Gap to the Next Level |
|---------|---------|------|----------------|
| Paper orders → electronic system | **Digitization** | Physical forms converted to electronic files, with data stored in the ERP | Order data is not yet used to optimize replenishment or forecast demand |
| Store checkout via barcode scanning | **Digitization** | Analog operations converted to digital records, but the checkout logic is unchanged | Checkout data is not linked to member behavior analysis |
| SAP S/4HANA go-live | **Digitalization** | Supply chain processes automated, inventory made visible | Not yet integrated across channels; online and offline inventory remain silos |
| Proprietary app (1.8 million downloads) | **Digitalization** | Push promotions, online item lookup | The app is a notification tool, not a sales or service platform; daily active rate < 8% |
| E-commerce website (< 2% of revenue) | **Digitalization** | Has online ordering | Not integrated with offline inventory; cannot fulfill O2O (online-to-offline) orders |

**Diagnostic conclusion: 95% of Quanyi Supermarket's investment stops at the Digitization and Digitalization levels and has not yet reached Digital Transformation.**

---

### Step 2 — Assess Enablers and Resistance

| Dimension | Maturity (1–5) | Main Strengths | Main Gaps |
|-----|:-----------:|---------|---------|
| Digital strategy | 2 | Has a NT$1.2 billion budget and an established CDO position | DX is still led by the IT department rather than being a cross-business-unit strategy; the CEO has not personally championed it |
| Leadership | 2 | The CDO recognizes the need for transformation | The board equates "app launched" with "transformation complete" and lacks a correct understanding |
| Culture | 1 | Strong store execution; able to roll out standard procedures at scale | Zero-tolerance-for-failure culture; any failed pilot gets its budget cut; no experimentation mechanism |
| Capabilities | 2 | Has IT operations capability | Lacks data scientists, product managers and UX designers; outsourcing ratio > 80% |

**Key resistance: culture is the weakest link.** The board's "launch equals success" mindset leaves no room for any real business model experiment to survive.

---

### Step 3 — Transformation Roadmap

**Target state**: Transform from "physical channels plus digital patches" into a "data-driven O2O retail ecosystem," expanding the core value proposition from "low prices" to "a personalized provider that fits into everyday life."

```
Phase 1 — Complete the digitization foundation (2025 Q3–2026 Q2, 12 months)
  ├── Unified member ID: integrate the three data silos of app, in-store purchases and e-commerce
  ├── Real-time inventory API: let the online platform see true shelf inventory in stores
  └── Data platform build: CDP (Customer Data Platform) to replace the current fragmented CRM
  Expected output: member data coverage > 60%; inventory accuracy > 95%

Phase 2 — Digitalize and optimize processes (2026 Q3–2027 Q2, 12 months)
  ├── AI replenishment recommendations: forecast item demand using sales history + weather + holidays, reducing stockouts by 30%
  ├── Personalized push notifications: segment by purchase frequency and preferences, raising app DAU to 20%
  └── O2O fulfillment pilot: 5 company-owned stores offering 2-hour home delivery
  Expected output: same-store sales growth of 8–12%; e-commerce share raised to 8%

Phase 3 — Business model transformation (from 2027 Q3, ongoing)
  ├── Platformization: let suppliers list fresh produce directly on the Quanyi app; earn commissions and data service fees
  ├── Subscription model: a "family weekly box" that auto-selects items by preference, with a target cancellation rate < 5%
  └── B2B data services: anonymize consumer purchase trend data and sell it to FMCG (fast-moving consumer goods) brands
  Core shift: from "selling products" to "managing consumer relationships and data assets"
```

---

### Step 4 — Governance and Metrics

| Level | Metric Type | Specific Metrics |
|-----|---------|---------|
| Digitization | Efficiency metrics | Order processing time (target < 2 minutes), inventory count error rate (< 1%) |
| Digitalization | Process KPIs | App DAU/MAU ratio (target 20%), stockout rate (target < 3%), O2O on-time fulfillment rate (> 90%) |
| Transformation | Business model metrics | Share of non-retail revenue (platform commissions + data), number of subscribers, customer lifetime value (CLV) growth rate |

**Governance structure recommendation**: Set up a cross-functional DX committee reporting directly to the CEO (not to the CIO/CDO), with quarterly OKRs that include at least one Phase 3 business model experiment.

---

## Result

```markdown
## Digital Transformation Assessment: 全益超市 (Quanyi Supermarket)

### Current State Diagnosis
Almost all of Quanyi Supermarket's NT$1.2 billion investment remains at the Digitization and Digitalization levels.
The board's claim that "transformation is complete" is a strategic misjudgment: what has been completed is a set of digital patches, not a transformation.

### Core Problem
The competitors' (momo, PChome) advantage comes from "running a data-driven business model,"
while Quanyi Supermarket is still "using digital tools to improve physical-store efficiency." This is a difference in level, not a difference in speed.

### Immediate Actions (within 90 days)
1. Redefine the success metrics with the board: change from "number of systems launched" to "share of non-retail revenue"
2. Launch an integration assessment of the three data silos and obtain a technical feasibility report on a unified member ID
3. Form the first cross-business-unit DX pilot team (one person each from merchandising, IT and stores, reporting directly to the CEO)

### Strategic Recommendations
1. **Do not keep adding Digitalization investment** until the Phase 1 foundation is complete
2. **Culture is the bottleneck**: before Phase 2 starts, introduce a "failure budget" system that allows pilots to fail
3. **An outsourcing ratio above 80% cannot sustain a transformation**: building data science and product capabilities in-house is a core capability that cannot be outsourced
```

---

**Iron Law reminder**: The Quanyi Supermarket case confirms the core trap: the technology investment is in place, but organizational culture and leadership awareness have not kept up, so the transformation is just expensive digitization. The key next action is not to buy another system, but to change the board's definition of "transformation."
