---
name: ops-org-behavior
description: 'Diagnoses organizational behavior in three layers: individual motivation (Maslow, Herzberg, SDT), team development (Tuckman), and culture (Schein, Hofstede), then lists layered interventions. Use when a team has low morale, a raise had no effect, or the user cites Maslow, Tuckman or Schein.'
metadata:
  category: WP-09 Business School — Management
  tags:
  - org-behavior
  - motivation
  - maslow
  - herzberg
  - sdt
  - tuckman
  - schein
  - hofstede
  - culture
  - emba
  audience: Taiwan EMBA part-time students, senior executives, HR managers
license: MIT
---

## When to use

- Diagnosing low morale or resignations on a team.
- Explaining why a raise or bonus had no effect on motivation.
- Analyzing culture change or cross-cultural friction in a case.

# Organizational Behavior Diagnostic Toolkit

## Positioning

The question EMBA cases ask most often is not "which theory is best" but "where exactly is this company or team stuck." This skill integrates the three pillars of OB (**motivation**, **teams**, **culture**) into one diagnostic line, helping students:

1. Diagnose in layers (individual motivation → team dynamics → organizational culture)
2. Avoid the "Maslow for everything" framework bias
3. Produce an actionable intervention list (who, does what, when to review)

**Boundaries with neighboring Asgard skills**:
- `grad-sdt` — single-theory deep dive on Self-Determination Theory (intrinsic/extrinsic motivation, the three basic psychological needs)
- `grad-social-identity` — social identity theory
- `grad-sensemaking` — Weick's organizational sensemaking
- `grad-flow` — Csikszentmihalyi's flow
- **This skill** — an **integrated diagnostic toolkit**. It does not replace the depth of the theories above; in case analysis, use this skill first to decide "which theory to dig into."

## When to Use

**Triggers**
- A new manager takes over a team and needs a quick diagnosis
- A case shows symptoms such as "low morale," "wave of resignations," "raises had no effect," or "change is blocked"
- Cultural integration (after an acquisition, or between old and new business units)
- Managing cross-border or cross-generational teams
- Case assignments for EMBA OB / HR / leadership courses

**Not applicable**
- Diagnosing a leader's personal style → use `ops-leadership-styles`
- Deep dive on a single motivation theory → use Asgard `grad-sdt` and similar
- Talent review and succession planning (strategic HR) → use `ops-talent-strategy` (to be developed)
- Technical details of compensation design → use Asgard `algo-hr-compensation`

## IRON LAW — Three Iron Laws of Organizational Behavior Diagnosis

```
IRON LAW 1: The symptom is at the individual layer; the root cause is often at the culture layer
"Employees aren't proactive" may be a motivation problem (individual layer),
but more likely it is an organizational story that "effort doesn't matter" (culture layer).
The diagnosis must walk all three layers; it cannot stop at whichever layer complains the loudest.
```

```
IRON LAW 2: Herzberg's asymmetry
Pay, environment, relationships = hygiene factors (absent → dissatisfaction; present → no satisfaction)
Achievement, recognition, growth = motivators (absent → no dissatisfaction; present → real satisfaction)
A raise cannot fix a lack of achievement. The reverse is also true.
```

```
IRON LAW 3: Culture won't change because only the surface was changed
Schein's three levels: artifacts (visible) → espoused values (written on the wall) → basic assumptions (never spoken).
90% of "culture transformations" change only the first two levels.
What is really stuck is the basic assumption nobody dares discuss ("our industry is just like this...").
```

## Rationalization Table — When Claude is tempted to say "this case is an exception," ask first

| Possible thought | But the Iron Law still applies, because |
|---|---|
| "The case describes high turnover, so just start from the motivation layer and be done" | All three layers must be walked (individual / team / culture); stopping at the individual layer = misdiagnosis. At minimum, flag which layer lacks data |
| "The boss only has a raise budget, so recommend a raise" | Still make the point: a raise is a hygiene factor; it removes dissatisfaction but is not motivation. The achievement gap needs a separate set of interventions |
| "Basic Assumptions are too hard to dig out; stop at Espoused Values" | Even if they can't be dug out, state in the conclusion that "the basic-assumptions layer is inferential"; skipping this layer = an incomplete diagnosis |

## Three-Layer Diagnostic Framework

```
┌─────────────────────────────────────────────────┐
│ Layer 3: Organizational culture (Schein / Hofstede) │
│   Ask: What are the "basic assumptions" here?       │
│   Tools: Schein's three levels, Hofstede's six      │
│          dimensions, cultural network analysis      │
└─────────────────────────────────────────────────┘
                      ↑ shapes
┌─────────────────────────────────────────────────┐
│ Layer 2: Team dynamics (Tuckman / Belbin)           │
│   Ask: Which development stage is the team in?      │
│        Are the roles complete?                      │
│   Tools: Tuckman's five stages, Belbin team roles   │
└─────────────────────────────────────────────────┘
                      ↑ shapes
┌─────────────────────────────────────────────────┐
│ Layer 1: Individual motivation (Maslow / Herzberg / SDT, etc.) │
│   Ask: What is each member "fighting for"?          │
│        Why are they "not fighting"?                 │
│   Tools: Maslow, Herzberg, McGregor, McClelland, SDT│
└─────────────────────────────────────────────────┘
```

**Diagnostic order**: bottom-up (first listen to individual members → observe team interaction → infer the underlying culture).
**Intervention order**: top-down (if culture doesn't change, the lower layers are wasted effort) or both at once.

## Layer 1: Individual Motivation Tools

### Maslow's Hierarchy of Needs
From low to high: **physiological → safety → love and belonging → esteem → self-actualization**.

**Common EMBA misuse**: assuming that all modern employees are at the "self-actualization" level. In reality:
- Manufacturing line workers: often stuck at the "safety" level (worried about layoffs and workplace injuries)
- Startup employees: low pay but strong self-actualization motivation
- Mid- and senior-level managers: stuck at the "esteem" level (power, status)

### Herzberg's Two-Factor Theory
**Hygiene factors**: compensation, work environment, company policy, peer relationships, quality of supervision
→ absent → **dissatisfaction**; sufficient → **no dissatisfaction** (but not the same as satisfaction)

**Motivators**: achievement, recognition, the work itself, responsibility, growth
→ absent → **no drive**; sufficient → **real motivation**

**How to use**: employee complaint → classify as hygiene or motivator → apply the right remedy.
**Taiwan context**: bosses often misjudge, thinking a raise can make up for a "lack of achievement."

### McGregor's Theory X/Y
- **Theory X**: assumes employees are inherently lazy and need strict control
- **Theory Y**: assumes employees are inherently responsible and need a supportive environment

**Self-fulfilling prophecy**: a manager's assumptions shape employee behavior. Use Theory X for long enough and employees really do become X.

### McClelland's Three Needs
| Need | Characteristics | Suitable roles |
|---|---|---|
| Need for achievement (nAch) | Challenging goals, self-improvement | Sales, entrepreneurs, project leads |
| Need for power (nPow) | Influencing others, controlling resources | Senior executives, politicians |
| Need for affiliation (nAff) | Harmonious relationships, being accepted | Customer service, HR, team collaboration |

**How to use**: staffing key positions, career coaching, and motivation design tailored to the individual.

### SDT (Self-Determination Theory) Essentials
Three basic psychological needs: **autonomy, competence, relatedness**.
When satisfied → intrinsic motivation; when unsatisfied → extrinsic motivation takes over (prone to fatigue).

For in-depth discussion use Asgard `grad-sdt`.

## Layer 2: Team Dynamics Tools

### Tuckman's Five Stages of Team Development

| Stage | Characteristics | Leadership intervention |
|---|---|---|
| Forming | Polite, wait-and-see, dependent on the leader | Provide clear goals and roles |
| Storming | Conflict, power struggles, resistance | **Don't suppress it**; guide constructive conflict |
| Norming | Consensus forms, working rules are established | Delegate, strengthen team rituals |
| Performing | Highly autonomous, creative output | Coach; support rather than direct |
| Adjourning | Project ends, people move on | Ritualized farewell, knowledge capture |

**Key insight**: **a team that skips Storming will not go straight to Performing**. A boss who avoids conflict leaves the team stuck in a pseudo-Norming (surface harmony, private grumbling).

### Belbin's Nine Team Roles (summary)
**Thinking roles**: Plant (idea generator), Monitor Evaluator (analyst), Specialist (expert)
**Action roles**: Shaper (driver), Implementer (executor), Completer Finisher (finisher)
**People roles**: Coordinator, Teamworker (peacemaker), Resource Investigator (resource scout)

**How to use**: diagnose team role gaps (for example, all Implementers and no Plant → weak innovation).

## Layer 3: Organizational Culture Tools

### Schein's Three Levels

```
1. Artifacts ── what you can see and hear
   Office design, dress, rituals, language, stories
   → Easy to observe, easy to misread

2. Espoused Values ── written down, spoken aloud
   Mission and vision, core values, public commitments
   → May be only on the surface; not necessarily practiced internally

3. Basic Assumptions ── never questioned
   "In our line of work, overtime is a given," "The boss has the final say," "Newcomers can't challenge seniors"
   → What truly determines behavior, but extremely hard to change
```

**Common EMBA pitfall**: case assignments cover only Artifacts + Espoused Values and don't dare dig into Basic Assumptions.

### Hofstede's Six Cultural Dimensions

| Dimension | Two poles | Typical Taiwan score |
|---|---|---|
| Power distance | Low / high | High (58) |
| Individualism / collectivism | Collectivist / individualist | Collectivist (17) |
| Masculinity / femininity | Feminine / masculine | Medium (45) |
| Uncertainty avoidance | Low / high | Medium-high (69) |
| Long-term / short-term orientation | Short / long | Long-term (93) |
| Indulgence / restraint | Restraint / indulgence | Restraint (49) |

**How to use**:
- Taiwanese firms expanding into Southeast Asia or Europe/US → compare against home-country cultural differences
- Foreign firms entering Taiwan → anticipate management friction points
- Avoid treating Hofstede as a "nationality = personality" stereotype; use it only as a reference for organizational design

### Cameron & Quinn's Competing Values Framework (CVF)
Four culture types: **Clan, Adhocracy, Market, Hierarchy**.
The OCAI questionnaire can quantify the gap between the current and desired state.

## Diagnostic Workflow

> Skip steps that don't apply to the case; the following is the full set of candidate paths, not a checklist to run in full.

```
Step 1: Gather symptoms and observations
  - Interviews (3–5 individual members)
  - Observation (meetings, office traffic flow, communication patterns)
  - Records (turnover rate, engagement surveys, reward and disciplinary records)

Step 2: Attribute by layer
  - Layer 1: Is this member's complaint about hygiene or motivators? Which Maslow level are they stuck at?
  - Layer 2: Which Tuckman stage is the team stuck in? Are the roles complete?
  - Layer 3: What Basic Assumptions do the Artifacts / Espoused Values reflect?

Step 3: Find the leverage points
  - Low cost, high impact: usually in Layers 1–2
  - Root fix: usually in Layer 3 (but takes 1–3 years)

Step 4: Intervention list
  - Immediate (this week): usually hygiene factors or Tuckman interventions
  - Mid-term (3–6 months): motivator design, team role adjustments
  - Structural (12 months+): culture transformation, ritual redesign

Step 5: Set review metrics
  - Turnover rate, engagement, NPS, culture surveys
  - Re-test each quarter to avoid "change it and forget it"
```

## Output Format

```markdown
# Organizational Behavior Diagnosis: {case / team name}

## 1. Symptom Summary
(3–5 observable phenomena, avoiding value judgments)

## 2. Layer 1 — Individual Motivation Analysis
### Key Member Profiles
| Member | Maslow level | Main need (Herzberg) | McClelland dominant need |
|---|---|---|---|
| A | ... | ... | ... |

### Where Motivation Fails
(Why are the current incentive measures ineffective?)

## 3. Layer 2 — Team Dynamics Analysis
- Current Tuckman stage: {...}
- Sticking point: {...}
- Role gaps (Belbin): {...}

## 4. Layer 3 — Organizational Culture Analysis
### Schein's Three Levels
- Artifacts: {...}
- Espoused Values: {...}
- Basic Assumptions (hardest to see): {...}

### Hofstede / CVF Observations (optional)
{cross-cultural or type comparison}

## 5. Diagnostic Conclusion
- At which layer is the main sticking point?
- How do the layers reinforce one another?
- Root-cause hypothesis (falsifiable)

## 6. Intervention List
### Immediate (this week)
### Mid-term (3–6 months)
### Structural (12 months+)

## 7. Review Metrics
(How will we know it works?)

## 8. Limitations and Risks
- Data limitations of this diagnosis
- Side effects of the interventions (e.g., Storming may intensify short-term conflict)
```

## Examples

### Correct Application
**Case**: A Taiwanese tech company acquired a Japanese competitor. Eighteen months after the acquisition, the Taiwan–Japan teams are still in constant conflict, and turnover among the Japanese engineers is 28%.

**Layered diagnosis**:
- Layer 1: The Japanese engineers lack Herzberg motivators (achievement, recognition) — meetings on the Taiwan side are mostly in Chinese, and the Japanese side is marginalized
- Layer 2: The team is stuck in Storming, but the Taiwan-side managers suppress it ("don't air family matters in public")
- Layer 3:
  - Artifacts: bilingual email policy, hybrid rituals
  - Espoused Values: "One Team"
  - Basic Assumptions: the Taiwan side "wins on speed," the Japanese side "wins on quality"; the two sets of assumptions have never been openly aligned

**Interventions**:
- Immediate: hold key meetings in English, set up a weekly speaking slot for a Japanese-side representative
- Mid-term: run a "conflict dialogue workshop" to bring Storming into the open
- Structural: jointly craft "a third culture for the new company," rather than having the Taiwan side assimilate the Japanese side

**What is right here**: all three layers dug into, a sensible mix of interventions, and acknowledgment of the fundamental nature of Basic Assumptions.

### Incorrect Application
- Using only Maslow to explain the "Japanese-side turnover" → stops at the individual layer and ignores the cultural rift
- Attributing the Japanese side's culture to "that's just how Japanese people are" → Hofstede misused as a nationality stereotype
- Rolling out the "One Team" slogan without changing basic assumptions → only Espoused Values move; the three layers are not aligned
- Suppressing Storming for the sake of surface harmony → Tuckman stalls, a false Norming

## Gotchas

- **Layer mismatch**: treating a culture problem as a motivation problem (a raise to fix "nobody dares tell the truth") → the money is spent and the problem remains
- **Over-correcting on Maslow being outdated**: Maslow is not an iron law, but it is still a useful classification tool; abandoning it entirely leaves students without a shared vocabulary
- **Measuring the wrong Herzberg factor**: "Our pay isn't high, but everyone finds the work meaningful, so they stay" → often survivorship bias; the people who left were the ones pushed out by hygiene factors
- **Tuckman misdiagnosis**: treating "silence" as Norming (it may actually be Forming's wait-and-see or Storming's suppression)
- **Schein's Basic Assumptions can't be dug out**: this takes time and psychological safety, and one interview won't get there; a case assignment can openly state that "the assumptions layer is an inferential conclusion"
- **Hofstede nationalization**: "Japanese people are all long-term oriented" is a misuse; cultural dimensions are group-level statistical tendencies, not individual labels
- **Patience in culture change**: promising to change the culture in 6 months = guaranteed failure. Basic assumptions take at least 18–36 months. In the short term you can only change rituals and systems
- **Trade-offs under a case-assignment word limit**: within 5,000 words, first walk all three layers in "outline," then pick one layer to dig into; this beats exhausting a single layer

## References

- Comparison of motivation theories and the evolution of empirical research → see `references/motivation-theories.md`
- In-depth analysis of Schein's three levels of organizational culture → see `references/schein-culture.md`
- Notes on Taiwanese / East Asian corporate culture and applying Hofstede → see `references/tw-culture-context.md`
- Notes on the OB / HR course orientations of various EMBA programs → see `references/emba-ob-courses.md`
- Further reading: Asgard `grad-sdt` (SDT deep dive), `grad-social-identity` (social identity), `grad-sensemaking` (sensemaking), `grad-flow` (flow), `algo-hr-turnover` (turnover prediction), `ops-leadership-styles` (this repo, leadership styles)

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
