# Example: Industrial Equipment Manufacturer Transforms into a Service Ecosystem

## Scenario

**Company**: Taiwan Machinery Co., Ltd. (台灣機械股份有限公司, "TM") — a precision machine tool manufacturer in Taichung with annual revenue of NT$2.8 billion, exporting mainly to Europe and Southeast Asia

**Problem statement** (asked by the product manager):

> We've been selling CNC machine tools for 40 years, and margins keep getting thinner. Competitors from China and Korea have entered the market, and it's already hard to differentiate our equipment on features. Sales says we should "offer solutions," but we really don't know how customers use the machines after they buy them. Where does our value actually lie? How do we create value together with our customers?

**Background data**:
- Average selling price: NT$3.5M per unit, gross margin 22% (31% five years ago)
- After-sales service accounts for 8% of revenue (74% of customers are lost after the warranty period ends)
- Average customer machine utilization rate: 58% (industry best practice: 85%)
- Existing customer data: only purchase records and model numbers; no usage behavior data

---

## Analysis

### Step 1 — Foundational Premise Audit

| FP | Current state | Core problem |
|----|------|---------|
| FP1 (service is the basis of exchange) | Sells "machines"; the order ends the relationship | What customers really need is "machining capability," but TM treats delivering the machine as the end point of value delivery |
| FP6 (multi-party co-creation) | Customers operate; TM doesn't get involved | TM is absent during the customer's usage cycle; a 58% utilization rate means a large amount of wasted co-creation opportunity |
| FP7 (the firm can only offer value propositions) | Sales pitch: "Buy our machine and your yield will improve" | A mindset that embeds value in the product, which violates FP7; yield is the result of integrating the customer's operators, fixtures, and cutting fluid |
| FP9 (all actors are resource integrators) | Doesn't understand which resources customers bring (operating knowledge, materials, process know-how) | Unable to design complementary resource support |
| FP10 (value is determined by the beneficiary in the context of use) | Defines value by "machine specifications" rather than by "the customer's production yield or lead time" | Mismatched metrics: TM chases selling price, while customers chase cost per workpiece |

**Dominant logic diagnosis**: A strong Goods-Dominant Logic — value is seen as embedded in the machine's specifications, and delivery marks completion.

---

### Step 2 — Resource Inventory: Operant vs. Operand

**Resources TM currently holds**

| Resource type | Items | Strategic position |
|---------|------|---------|
| Operand | Steel, spindles, servo motors, spare parts inventory | Already commoditized and easily replaced |
| Operant | 40 years of machining process knowledge, tool life prediction models (in the engineers' heads), European compliance certification know-how, maintenance history of the first 800 machines | **Not yet monetized** |

**Resources the customer brings in (which TM currently overlooks)**

| Resource type | Items |
|---------|------|
| Operant | Operators' process skills, quality control SOPs, quality agreements with downstream customers |
| Operand | Raw materials, fixtures, factory floor space |

**Key insight**: The "tool life prediction knowledge" in TM engineers' heads is a core operant resource, but it currently exists as tacit knowledge and cannot take effect in the customer's context of use.

---

### Step 3 — Service Ecosystem Map

```
Macro level (institutional arrangements)
  ├─ EU CE certification / Taiwan iA Smart Machinery subsidy policy
  └─ Aerospace AS9100 / medical ISO 13485 certification pressure (driving customer upgrade needs)

Meso level (service systems)
  ├─ TM ──[machine + documentation]──► distributor ──[installation + training]──► end customer
  ├─ Tooling supplier ──[cutting condition recommendations]──► end customer    ← TM is currently absent from this flow
  └─ Customer ──[yield problems]──► Google / forums          ← does not turn to TM

Micro level (dyadic interaction)
  Current state: TM ↔ customer interact only at two touchpoints: "purchase" and "warranty repair"
  Gap: "daily operation," "process optimization," and "tool change timing" — the three highest-frequency touchpoints, where TM is completely absent
```

**Resource-flow redesign opportunities**:
- Convert machine IoT sensor data (spindle current, vibration, temperature) into actionable process recommendations and feed them back to customer operators
- Convert the 800 machines' historical maintenance records into a predictive maintenance model, shifting from reactive repair to proactive intervention

---

### Step 4 — Value Proposition Redesign

| Old proposition (goods-dominant) | New proposition (service-dominant) | Activating resources |
|-----------------|-----------------|---------|
| "TM-V550 machining accuracy ±0.002mm" | "Raise your aerospace part yield from 91% to 96%, with our process engineers validating jointly with your operators" | TM process engineers + customer process data |
| "5-year warranty, parts on site within 48 hours" | "Predictive maintenance subscription: alerts you 8 hours before a tool breaks, cutting unplanned downtime by 3 incidents per year" | Historical maintenance data → predictive model |
| "CE-certified machine for the European market" | "Help your customers pass AS9100 machining capability audits; we provide process capability report templates and advisory support" | TM certification know-how |

---

## Result

## S-D Logic Analysis: Taiwan Machinery Co., Ltd. (台灣機械股份有限公司)

### Current Logic Assessment
- Dominant logic: **Strong goods-dominant logic** (Goods-Dominant)
- Value definition: Purely value-in-exchange (order amount); value-in-use (customer utilization rate, cost per workpiece) is not measured

### Foundational Premise Audit

| FP | Current state | Gap | Action |
|----|------|------|------|
| FP1 (service basis) | Sells machines; delivery ends the relationship | "Machining capability as a service" is what customers are really buying | Build a "process subscription" service line |
| FP6 (co-creation) | TM is absent during the usage cycle | The 58% utilization rate shows a large amount of wasted co-created value | Deploy IoT + an on-site process engineer program |
| FP10 (beneficiary defines value) | Defines product value by the spec sheet | The customer's KPI is "cost per workpiece," not "spindle speed" | Redefine SLAs around utilization and yield targets |

### Service Ecosystem Map
- **Core actors**: TM process engineers, customer operators, tooling suppliers (currently absent), distributors (currently a passive delivery role)
- **Key resource flows**: Machine sensor data (not currently collected) → process recommendations → operator behavior change → higher utilization
- **Institutional arrangements**: Leverage Taiwan's Smart Machinery subsidy policy (up to NT$10 million) to lower customers' barriers to adopting IoT

### Redesigned Value Propositions

1. **[From]** One-time sale of a CNC machine (NT$3.5M, 22% gross margin)  
   **[To]** "Machining capability as a service": machine + 3-year process subscription (NT$45,000 per month), with 5-year LTV projected to rise 2.3x

2. **[From]** Reactive warranty repair (dispatch staff only when something breaks)  
   **[To]** Predictive maintenance subscription: IoT data-driven, with an SLA commitment of "no more than 2 unplanned downtime incidents per year"

3. **[From]** 3 days of training provided by the distributor after delivery  
   **[To]** Ongoing process co-creation: quarterly process optimization workshops + real-time online consulting, with TM engineers and customer operators jointly validating process parameters

### Warning (Co-destruction Risk)
If TM launches an IoT subscription but the customer's factory network does not allow outbound connections, failed resource integration will lead to **value co-destruction**. An offline edge-computing solution must be designed first so that the conditions for resource integration hold before committing to an SLA.
