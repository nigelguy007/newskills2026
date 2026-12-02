I have no tool access, so I'm writing sample_scenario.md directly.

```markdown
# Example: Institutionalizing Remote Work — A Structuration Analysis of a Taiwanese Software Startup

## Scenario

**Company background**: Kryptos Inc., Taipei, a 120-person B2B SaaS startup founded in 2019.

After the pandemic hit in March 2020, Kryptos was forced to go fully remote within 72 hours. At first this was treated as an emergency measure, but two years later (2022) the engineering, product, and design departments all explicitly opposed returning to the office. Management faced a dilemma. Forcing a return could trigger a wave of resignations. Staying fully remote, however, had degraded onboarding quality for new hires (retention fell from 91% to 74%) and fragmented cross-department collaboration (the average time to resolve a cross-department bug report grew from 3.2 days to 7.8 days between 2021 and 2022).

**Analysis request**: The HR VP asked: "Is the problem with the remote model a matter of personnel discipline, or a matter of organizational structure? If it's the latter, would changing the behavioral rules fix it, or do we need to change something deeper?"

---

## Analysis

### Step 1: Identify the social practice

**Core practice**: Asynchronous Slack communication plus a weekly synchronous video sprint review, which together form the main routine for cross-department collaboration.

**Actors**: Engineers (65), product managers (12), designers (8), managers (15)

**Institutional context**: Before the pandemic, the office culture relied on "walking over to ask" as the main mechanism for information flow, and managers' authority derived partly from physical visibility (seeing who was at their desk and who was in which meeting room). After the move to remote work, the material basis of these conventions (office space) disappeared, but the actors' expectation structures were not updated to match.

---

### Step 2: Structural decomposition

| Structural dimension | Rules / Resources | Modality | Interaction dimension |
|---------|------------|---------------------|---------|
| **Signification** | Interpretive convention that "synchronous = urgent, asynchronous = can wait"; "online status" symbolizes work commitment | Interpretive scheme: Slack green dot = present, read-but-no-reply = slacking | Communication: messages are interpreted as signals of priority level rather than for their content |
| **Domination** | Allocative resources: Slack channel architecture, Notion document write permissions; authoritative resources: ticket assignment rights on the sprint board (monopolized by PMs) | Facility: PMs control requirement priority, and designers cannot reorder the backlog | Power: engineers and designers exercise implicit resistance through "unread" messages or delayed replies |
| **Legitimation** | Norms: Slack messages should be answered "within 4 hours during working hours" (unwritten but widely enforced); Google first before asking, and don't interrupt colleagues lightly | Normative expectations: proactively asking questions is read as insufficient independence, and silence is read as lack of competence | Sanction: new hires who ask too many questions are told to "Google more," creating a spiral of silence |

---

### Step 3: Tracing the duality of structure

| Dimension | Structure as medium (enabling action) | Structure as outcome (how action reproduces / transforms structure) |
|------|------------------------------|--------------------------------------|
| **Signification** | Slack's asynchronous framing makes work across distributed time zones possible; "online status" gives managers a substitute for visibility | Each time a manager judges commitment by online status, this interpretive scheme is reinforced; engineers learn to perform being online, but actual collaboration does not increase |
| **Domination** | The PM's ticket assignment right provides a coordination focal point for collaboration and reduces confusion about direction | But each time a PM reorders priorities unilaterally without negotiation, the power asymmetry across departments is reproduced, and engineers get used to passively waiting for requirements |
| **Legitimation** | The "Google first, then ask" norm lowers the cost of interruption in remote work and fits the principle of deep work | But each time a new hire gets a cold response for asking a question, the shame around asking is reproduced, the onboarding spiral of silence deepens, and retention ultimately declines |

**Key finding**: The increase in cross-department resolution time from 3.2 days to 7.8 days is not a "personnel discipline problem." It results from the structural reproduction of two dimensions, signification and legitimation. While following the existing rules, actors keep reinforcing the very structures that slow collaboration down.

---

### Step 4: Agency assessment

**Discursive consciousness**:
- Engineers can say "PMs often change requirements suddenly" and "asking questions gets you labeled as not independent." These are complaints that can be put into words.
- PMs can say "designers deliver too slowly, and engineers reply on Slack inefficiently."

**Practical consciousness**:
- Without anyone discussing it, engineers naturally set their Slack status to `🎧 Focusing` to avoid being disturbed. This is bodily know-how carried out without being put into words.
- Designers habitually leave to-do items in Figma rather than updating Notion, bypassing the PM's document review node. This is a tacit practice of resistance.

**Unintended consequences**:
- The "Google first, then ask" norm was meant to reduce interruptions, but it leads new hires to hide problems and pretend to understand. Mistakes are then discovered only in code review after they have already been made, which raises the overall cost of fixing them.
- The surge in Slack channels (34 in 2020 to 187 in 2022) is the result of members creating their own informal communication nodes to bypass the official channel approval process.

---

### Reproduction vs. transformation

**Reproduction mechanisms**:
1. The weekly sprint review is mainly a PM briefing, with other roles attending passively → reproduces the one-way nature of signification
2. Managers measure commitment by "Slack reply speed," members perceive this and respond by performing being online → reproduces the structure of domination
3. Silence is treated as a sign of competence → new hires don't ask questions → onboarding fails → reproduces the punitive norms within legitimation

**Opportunities for transformation (fault lines)**:
1. The surge to 187 Slack channels shows that members are already informally bypassing the formal structure. This is a sign of **agency**, not a discipline problem.
2. Some senior engineers have formed a spontaneous "tech channel" (#infra-chat), building horizontal collaboration that needs no PM approval. This is evidence that a new structure is emerging.
3. The designers' Figma to-do habit shows they have enough **reflexive monitoring** capacity, but are pushed onto roundabout paths by the existing legitimation structure.

---

## Result

```markdown
## Structuration Analysis: Kryptos Inc. Remote Collaboration Institutionalization (2020-2022)

### Practice Under Analysis
- Practice: Cross-department asynchronous communication (Slack) + weekly synchronous sprint review
- Actors: Engineers, PMs, designers, managers (120 people in total)
- Institutional setting: Pandemic-driven forced remote work, with no accompanying institutional update

### Structural Decomposition
| Dimension | Structure (Rules/Resources) | Modality | Interaction |
|-----------|---------------------------|----------|-------------|
| Signification | Online status = commitment; asynchronous = can wait | Slack green-dot interpretive scheme | Messages are read as priority signals |
| Domination | PM monopoly on ticket assignment; Slack channel administrator model | Scheduling and channel control facilities | Engineers exercise implicit resistance through "delayed replies" |
| Legitimation | "Google first, then ask" informal norm; silence = competence | Shame norms around asking questions | New hires get cold responses → hide problems |

### Duality of Structure
| Dimension | Structure as Medium | Structure as Outcome |
|-----------|--------------------|--------------------|
| Signification | Asynchronous framing makes cross-time-zone work possible | Performative online behavior is reinforced, with no improvement in collaboration quality |
| Domination | Assignment rights provide a coordination focal point | The habit of engineers passively waiting for requirements is reproduced |
| Legitimation | Reduces interruptions, protecting deep-work time | New-hire spiral of silence deepens, retention 91% → 74% |

### Agency Assessment
- Discursive consciousness: Members can clearly point out that PMs change requirements frequently and that asking questions is seen as lacking independence
- Practical consciousness: Embodied avoidance habits such as spontaneously setting the "🎧 Focusing" status and leaving informal to-dos in Figma
- Unintended consequences: Slack channels surged from 34 to 187; new-hire error rates rose because questions were hidden

### Reproduction vs. Transformation
- Reproduction mechanisms: Weekly PM-led review → one-way signification; online-status evaluation → performance culture; silence norm → onboarding failure
- Transformation potential: Spontaneous #infra-chat horizontal channel emerging; designers' Figma workaround shows reflexive agency; the 187 channels are informal institutional substitutes, showing members are willing but lack a legitimate channel
```

### Response to the HR VP

This is **not** a discipline problem, and it is not simply a problem of behavioral rules.

The root cause is that the rules and resources in three structural dimensions were never updated for the remote model, so actors keep reproducing the structures that make collaboration fail while following the existing rules. **Changing behavioral rules (for example, mandating a 4-hour Slack reply window) would only reinforce performative online presence and would not fix fragmented collaboration.**

Based on the structuration analysis, transformative interventions should target:
1. **Signification**: Replace online-status evaluation with output visibility mechanisms (merged PR counts, design delivery milestones), cutting the interpretive link between "green dot = commitment"
2. **Domination**: Redistribute ticket assignment rights into a "PM proposal + three-party asynchronous confirmation" process, giving engineers and designers a facility for negotiation
3. **Legitimation**: Institutionalize "asking questions" during onboarding as a weekly new-hire Q&A channel, staffed on rotation by senior engineers, so that asking becomes a **normative expectation** rather than a source of shame
```
