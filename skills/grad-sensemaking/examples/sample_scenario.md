# Example: Sensemaking Failure in a B2B SaaS Customer Churn Crisis

## Scenario

**Asker's background**: The VP of Product at Kairos Analytics, conducting a post-mortem on a major customer loss.

**Situation**:

Kairos Analytics is a B2B SaaS company that provides a data analytics platform for the insurance industry, with roughly $11M in ARR in 2024. Its largest customer, Meridian Insurance ($2.4M ARR, 22% of total revenue), announced in Q3 2024 that it would not renew. The contract expires on October 31, 2024.

A post-hoc investigation found that many early warning signals appeared over the preceding six months, but the internal team never interpreted them as churn risk. The VP of Product wants to understand: **Why were these signals missed at the time? How did the organization interpret the situation?**

Known event timeline:
- 2024-04: Meridian's new CTO (hired externally, with no insurance background) starts
- 2024-05: Meridian's usage drops 31%; the customer success team records it as "quarter-end closing cycle effect"
- 2024-06: Meridian cancels the planned QBR (quarterly business review)
- 2024-07: Kairos proactively proposes a module upgrade (priced at +$340K/year); Meridian does not respond
- 2024-08: Meridian's IT department begins asking Kairos technical support about "the most complete format for data export"
- 2024-09: Meridian's legal team sends a contract clarification letter asking for details of the early termination clause
- 2024-10: Meridian formally gives notice of non-renewal

**User's question**: "Our CSM team isn't careless. They saw these signals, so why did they still interpret them wrongly?"

---

## Analysis

### Step 1: Define the sensemaking event

**Triggering event**: Meridian's new CTO started (April 2024), bringing a new framework for re-evaluating existing vendor relationships.

**Time boundary**: April 2024 (CTO starts) → October 2024 (churn confirmed). This is the six-month window in which the Kairos team needed to rebuild its understanding of the relationship from "stable partnership."

---

### Step 2: Seven-property analysis

| Property | Evidence | Impact on interpretation |
|------|------|------------|
| **Identity construction** | Kairos internally positions itself as "the technical leader in insurance data analytics"; the CSM team habitually frames customer problems as "they need more training" | When Meridian's usage dropped, the first reaction was "they don't understand the product well enough yet," not "they've lost interest in the product" |
| **Retrospect** | In the Q2 review, the CSMs explained the May usage drop as "quarter-end closing cycle." This explanation was built after the numbers appeared, by applying a pattern that had occurred before | Quarter-end fluctuations really had occurred over the past two years, which made this retrospective story credible enough to block further investigation |
| **Enactment** | The proactive +$340K upgrade proposal in July itself sent Meridian the signal that "Kairos thinks the relationship is perfectly fine" | The upgrade proposal confirmed to Meridian that Kairos was unaware of its internal assessment, strengthening the CTO's resolve to replace the vendor; Kairos's action created the outcome it was trying to avoid |
| **Social** | The CSMs and Account Executive reinforced each other's "technical issue, not strategic issue" interpretive frame in internal communication; no one linked the multiple signals together and escalated them to management | Collective consensus silenced dissenting signals. One CSM raised "are they evaluating competitors?" in a private Slack message, but the question was never brought into formal discussion |
| **Ongoing** | Each month's signal was digested individually rather than treated as an evolving narrative; the June QBR cancellation and the August export-format inquiry were seen as two unrelated events | With no monitoring of the sensemaking process itself, accumulating signals could never cross the threshold set by each individual explanation |
| **Extracted cues** | Noticed: usage numbers, support ticket counts. Ignored: the CTO's background (from the tech industry, used to modular procurement), the active nature of the QBR cancellation (Meridian cancelled it rather than postponing), the legal inquiry about early termination | Selective attention reinforced the "technical/operational issue" frame; the legal inquiry was the strongest churn signal, but it was routed to the legal department and never relayed back to the CSMs |
| **Plausibility over accuracy** | The adopted story: "Quarter-end fluctuation + new CTO needs a settling-in period, Q4 will stabilize." This story is internally consistent, matches past experience, and requires no uncomfortable action | Accuracy sacrificed: Meridian was conducting a systematic vendor re-evaluation. The plausible story let the team keep acting (carry on with normal work), but in completely the wrong direction |

---

### Step 3: Points where sensemaking broke down

**Key breakdown**: The August export-format inquiry was a clear migration signal, but because no one owned "cross-functional signal integration," this thread flowed through the technical support system and was never turned into an update to the customer's health score.

**Commitment trap**: The July upgrade proposal created a kind of psychological lock-in inside the company. Once the proposal was sent, admitting that the customer might leave amounted to admitting the proposal was a misjudgment. This made the August–September signals harder to read objectively.

**Identity threat**: Accepting the interpretation "we may lose our largest customer" would threaten the CSM team's professional identity. Avoiding that interpretation was partly self-protection.

---

### Step 4: Consequence assessment

1. **Action consequences**: In July–September the team executed a "deepen the relationship" strategy (upgrade proposal, training invitations) rather than a "retain an at-risk customer" strategy (executive-level outreach, learning about competitors, exploring alternatives)
2. **Alternative interpretations that were closed off**: The frame "the new CTO brings a different vendor management philosophy" never entered collective discussion, even though it was the single hypothesis that best explained all of the signals
3. **Organizational learning loss**: The root cause of the $2.4M churn was not a product problem but a failure of the sensemaking system. If it is not explicitly diagnosed, the next large-customer renewal cycle will repeat the same pattern

---

## Result

```markdown
## Sensemaking Analysis: Kairos Analytics — Meridian Insurance Churn

### Triggering Event
- Event: Meridian Insurance's new CTO starts and initiates an implicit vendor re-evaluation process
- Temporal scope: April 2024 (CTO starts) → October 2024 (churn confirmed); sensemaking effectively stabilized with the September legal inquiry, yet the team still did not reframe

### Seven Properties Assessment
| Property | Evidence | Impact on Interpretation |
|----------|----------|------------------------|
| Identity construction | Kairos positions itself as a technical leader and defaults customer problems to adoption/training problems | Closed off the interpretive path "the customer may be re-evaluating us at a strategic level" |
| Retrospect | The May usage drop was interpreted after the fact as a quarter-end cycle fluctuation | Historical patterns supplied a plausible but wrong explanation, preventing deeper digging |
| Enactment | The July upgrade proposal sent the customer the wrong relationship signal | Accelerated the CTO's resolve to replace the vendor; Kairos's action partly manufactured the churn |
| Social | CSM/AE collective consensus reinforced the "technical issue" frame; private dissent never surfaced | Silenced the early doubt closest to the truth |
| Ongoing | Signals were digested individually month by month, with no cumulative narrative | Could not trigger a threshold effect that would bring in management |
| Extracted cues | Attended to quantitative metrics; ignored the CTO's background, the active nature of the QBR cancellation, and the legal inquiry | Signal selection reinforced the existing frame rather than challenging it |
| Plausibility | Adopted the story "new CTO settling-in period, Q4 will stabilize" | Sacrificed accuracy for coherent action; the story was good enough but pointed the wrong way |

### Sensemaking Breakdowns
- **Signal silos**: The August export-format inquiry (technical support) and the September legal inquiry (legal department) were not integrated back into the CSMs' customer health model
- **Commitment trap**: After the July proposal was sent, the internal cognitive cost made objective reading of later signals harder
- **Identity defense**: Accepting the churn interpretation would require giving up the identity of "indispensable technical partner"

### Consequences
1. July–September was spent on a deepening strategy rather than a retention strategy, wasting the only window for intervention
2. Competitor assessment, executive-level relationship building, and exploration of alternative partnership models: none of the actions that might have saved the contract took place
3. If the organization does not explicitly diagnose this sensemaking failure, the same pattern will repeat in the next large-customer renewal cycle
```

**Practical recommendations for the VP of Product**:

Set up a cross-functional signal integration mechanism (each month, aggregate support tickets, legal inquiries, usage trends, and QBR attendance into a single customer health score) to break down signal silos. Equally important, institutionalize a safe space for "challenging the dominant interpretation." In this incident, the voice closest to the truth was a private Slack message that was never brought into formal discussion.
