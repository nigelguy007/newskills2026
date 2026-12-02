# Example: Employees Cannot Effectively Use the "Three-Way Match" Feature After an Enterprise ERP Upgrade

## Scenario

Jingding Precision (晶鼎精密), a mid-sized Taiwanese manufacturer (about 800 employees), completed its SAP S/4HANA implementation in Q3 2025, replacing its previous ERP system. Three months after go-live, the CFO told the IT department that purchasing staff were still using Excel to match invoices against purchase orders by hand. S/4HANA's built-in "Three-Way Match" (purchase order PO × goods receipt GR × invoice receipt IR) was barely being used. Payment cycles had not shortened, and had actually lengthened because staff were unfamiliar with the system.

The IT manager wants to use Affordance Theory to diagnose why purchasing staff are not using this feature and how to intervene.

---

## Analysis

### Step 1 — Identify the Actors and the Artifact

**Artifact**: The SAP S/4HANA procurement module, specifically the "automatic three-way match" feature. When an invoice is entered, the system automatically compares the PO amount, the GR quantity and the invoice amount, and triggers an exception workflow when the difference exceeds the tolerance.

**Actor groups** (three groups with different capabilities and goals):

| Group | Role | ERP experience | Main goal |
|------|------|----------|----------|
| A | Senior purchasing specialists (5 people) | Old ERP ≥ 8 years | Ensure payments are accurate and error-free |
| B | New purchasing assistants (8 people) | Old ERP < 1 year; S/4HANA is their first system | Finish daily tasks and avoid being questioned by their manager |
| C | Finance auditors (2 people) | Use reports only; do not operate the procurement module | Track variances and audit for compliance |

This analysis focuses on **Group A (senior purchasing specialists)**, because they are the process bottleneck and the source of the Excel habit.

---

### Step 2 — List the Affordances (Affordance Map)

Using Gibson's relational ontology: an affordance exists between the functional properties of S/4HANA and the capabilities and goals of the senior purchasing specialists.

| Affordance | Objectively exists? | Perceived? | Actualized? | Gap type |
|----------|-----------|----------|----------|----------|
| Automatically match three documents (PO/GR/IR) | ✅ | ❌ | ❌ | Perception gap |
| Trigger an exception workflow when variance exceeds tolerance | ✅ | ⚠️ Partly | ❌ | Actualization gap |
| Batch-approve multiple matching invoices | ✅ | ❌ | ❌ | Perception gap |
| Generate a payment proposal (Payment Proposal) | ✅ | ❌ | ❌ | Perception gap |
| Manually override the match result (override) | ✅ | ✅ | ✅ (overused) | — |
| Cross-plant PO consolidated matching | ✅ | ❌ | ❌ | Perception gap |

**False Affordance**: Purchasing staff believe that after entering an invoice in S/4HANA they must "manually confirm the match result again" before the task is complete, but the system has in fact already run the match when the invoice is saved. This misunderstanding leads them to open Excel to "confirm" a second time.

**Constraints**:

- **Tolerance setting**: The PO amount tolerance is currently set to ±0% (per the CFO's instruction), so any difference, even one cent, triggers an exception. For senior purchasing staff, small exchange-rate differences (common on imported materials) must go through the exception workflow on every line, which makes the system seem "more troublesome than the old one."
- **Interface flow**: The three-way match result is buried in the third tab of Transaction Code `MIRO`, whereas in the old system it appeared front and center on the main invoice entry screen.

---

### Step 3 — Gap Analysis

**Perception Gaps**

Core features such as automatic three-way match, batch approval and payment proposals are almost invisible to Group A, for three reasons:

1. **Missing signifier**: The `MIRO` main screen gives no visual hint that "the system has already matched automatically." The old system showed a green "Match successful" banner at the top of the screen; S/4HANA replaced it with a small icon on the third tab, which senior users have never switched to.
2. **Insufficient training scope**: The implementation training (2 days) covered only the invoice entry flow. It did not show how to read the match result or when no additional manual confirmation is needed.
3. **Inertia masking**: Eight years of muscle memory on the old system leads Group A to replicate old behavior in the new one, and their motivation to explore new features on their own is low.

**Actualization Gaps**

The exception workflow is partly perceived (Group A knows "something is running") but is not actualized, for these reasons:

1. **Organizational norm barrier**: Managers require "ask me first if there's a problem, don't approve things in the system on your own," so nobody dares to press the approve button in the exception workflow.
2. **Misaligned incentives**: Purchasing staff are measured on an "invoice error-free rate." Using the system override does not count as an error, but manually confirming once more in Excel serves as "insurance."

**False Affordance**

"After entering the invoice, manually confirm the match" → the system has actually already done it, but without clear feedback, users perceive it as "an extra step needed."

---

### Step 4 — Intervention Recommendations

| Gap type | Intervention | Owner | Target timeline |
|----------|----------|----------|----------|
| Perception gap (signifier) | Add a "match status" field to the `MIRO` main screen (a custom SAP Fiori tile) showing a green/yellow/red indicator | IT + Basis | Q2 2026 |
| Perception gap (training) | Run a 2-hour refresher for Group A focused on demonstrating "you no longer need to open Excel" scenarios | System implementation consultant | Q2 2026 |
| Actualization gap (norms) | The CFO issues a memo explicitly authorizing purchasing staff to approve directly within the tolerance range, without line-by-line manager confirmation | CFO | Q2 2026 |
| Actualization gap (tolerance) | Relax the tolerance to ±2% (for exchange-rate differences); ±0% applies only to local-currency purchases | Finance department | Q2 2026 |
| False affordance | After an invoice is saved, show a system message: "Three-way match completed, no manual confirmation needed" | IT | Q2 2026 |

---

## Result

```markdown
## Affordance Analysis: SAP S/4HANA Three-Way Match x Jingding Precision Senior Purchasing Specialists

### Actor Profile
- Role: Senior purchasing specialists (Group A, 5 people)
- Capabilities: Deeply familiar with the old ERP's operating procedures; strong at manual matching in Excel; only basic S/4HANA operating skills
- Goals: Ensure payment accuracy, avoid audit findings, maintain the current work rhythm

### Affordance Map
| Affordance | Exists? | Perceived? | Actualized? | Gap Type |
|-----------|---------|------------|-------------|----------|
| Automatic three-way match PO/GR/IR | ✅ | ❌ | ❌ | Perception gap (missing signifier) |
| Exception workflow approval | ✅ | ⚠️ | ❌ | Actualization gap (norms + incentives) |
| Batch approval of matching invoices | ✅ | ❌ | ❌ | Perception gap (never trained) |
| Payment proposal generation | ✅ | ❌ | ❌ | Perception gap |
| Manual override of match result | ✅ | ✅ | ✅ (excessive) | — |
| "Match completed on entry" (automatic) | ✅ | ❌ (mistakenly believed to be manual) | ❌ | False affordance |

### Constraints
- ±0% tolerance: any fractional difference triggers an exception, making the system seem more cumbersome than the old one and reinforcing fallback behavior
- Match result buried in the third tab: the visual flow does not fit users' existing mental model

### Gap Analysis
- Perception gaps: The automatic match result is not visible (missing signifier + changed flow); batch functions have never been demonstrated
- Actualization gaps: Organizational norms forbid self-approval; the KPI design makes manual confirmation a "rational" insurance behavior
- False affordances: Users mistakenly believe the system requires one more manual confirmation, leading to duplicate Excel work

### Recommendations
1. Perception gap (signifier): Add a match status indicator light to the Fiori main screen so the match result is visible in the main flow
2. Perception gap (training): Give Group A a 2-hour refresher to break the old habit of "still having to open Excel"
3. Actualization gap (norms): The CFO gives written authorization for purchasing staff to approve on their own within the tolerance range
4. Actualization gap (tolerance): Keep ±0% for local-currency purchases; relax to ±2% for foreign-currency purchases
5. False affordance: After an invoice is saved, show a clear system message to remove the mistaken perception that "another confirmation is needed"
```

**Core diagnosis summary**: The S/4HANA three-way match affordance objectively exists, but a changed signifier design, insufficient training scope and organizational norms together create perception and actualization gaps. The technical functionality is complete. The root cause lies in design communication and the organizational context of the actor-artifact relationship, not in missing functionality.
