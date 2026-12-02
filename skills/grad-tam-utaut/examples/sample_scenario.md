```markdown
# Example: ERP Upgrade Adoption Challenges in Manufacturing

## Scenario

**Primax Components**, a precision parts manufacturer in Taichung (about 420 employees), completed an SAP S/4HANA implementation in Q3 2025, replacing a 14-year-old legacy ERP system. The IT department invested NT$18M and expected stable usage within 6 months (target: 85% of production line supervisors logging in daily and completing work order reporting).

Three months after go-live (December 2025), actual daily active usage was only **41%**. Supervisors had widely reverted to paper records, which office staff then back-entered into the system. Management asked: "Why are the supervisors unwilling to use the new system? What can we do?"

## Analysis

### Step 1 — Defining the Technology and User Group

- **Technology**: SAP S/4HANA, including a mobile interface (tablet); main functions are work order pickup, progress reporting, and exception reporting
- **Target users**: Production line supervisors (n=68), aged 32–55, average tenure 9 years, most with vocational high school or junior college education, with daily work centered on physical equipment
- **Nature of adoption**: **Mandatory** (non-voluntary). Company policy requires all work orders to be reported through the system, but enforcement has not been thorough

### Step 2 — Construct Measurement (based on 12 supervisor interviews + a company-wide survey, 7-point scale)

| Construct | Score (1-7) | Key Drivers | Key Barriers |
|-----------|-------------|-------------|--------------|
| Performance Expectancy | **3.2** | Real-time inventory visibility (recognized by a few supervisors) | Supervisors believe paper work orders are faster than the system; exception reporting is slower than LINE |
| Effort Expectancy | **2.4** | — | Small font on tablet interface; work order flow takes 7 clicks (2 steps on paper); touchscreen unresponsive when wearing gloves |
| Social Influence | **4.1** | Plant manager's public support; some senior supervisors leading by example | Peers commonly say "typing into the system is no match for asking the master"; plant culture values speed over process |
| Facilitating Conditions | **2.9** | 2 tablets provisioned per line | Network signal frequently drops in Zone C; average IT support response time is 4 hours; no formal training records |

**Behavioral Intention score: 2.7 / 7** (very low)

### Step 3 — Moderator Variables and Barrier Diagnosis

**Age effect:** Supervisors aged 40 and above (61%) score significantly lower on Effort Expectancy (mean 2.1 vs. 3.1 for younger supervisors), reflecting lower tolerance for system complexity.

**Experience effect:** With an average tenure of 9 years, supervisors are highly familiar with the old process and strongly perceive the cost of switching. This, rather than lack of ability, is the core reason for low PEOU (perceived ease of use).

**Mandatory-use paradox:** Although use is mandatory, the consequences of non-compliance are unclear (managers have not imposed penalties), which weakens the effect of Social Influence. Social Influence should be strongest in mandatory settings, but inconsistent enforcement has instead reinforced a collective perception that "you don't have to use it."

**Root barrier priority:**
1. **Effort Expectancy (weakest, 2.4)**: The interface design is badly mismatched with the operating context
2. **Facilitating Conditions (2.9)**: Infrastructure gaps block the conversion of usage intention into behavior
3. **Performance Expectancy (3.2)**: Supervisors do not see "what's in it for me"

### Step 4 — Intervention Design

Intervene first on the weakest constructs:

**Effort Expectancy intervention (highest priority)**
- Work with SAP to customize a "Supervisor Quick Interface": compress work order reporting to 3 steps and remove non-essential fields
- Procure waterproof styluses that work with gloves (budget NT$120K)
- Build Wi-Fi relay nodes in Zone C (IT department to complete within 6 weeks)

**Facilitating Conditions intervention**
- Designate one "system contact" (Super User) per shift, with IT issues answered within 30 minutes
- Establish an offline cache mode so entries can still be logged when the network is down and synced once connectivity is restored

**Performance Expectancy intervention**
- Display "real-time inventory accuracy" weekly on the plant floor board, attributing the figure to supervisors' system reporting
- Introduce a work order completion incentive: supervisor groups with monthly system usage ≥ 90% receive a 0.5% performance bonus

**Social Influence reinforcement**
- The plant manager personally announces that from March 2026, paper reports will no longer count as formal work order records, formally enforcing the policy
- Select 3 influential senior supervisors as "promotion ambassadors," giving them priority input on system customization

## Result

## TAM/UTAUT Analysis: SAP S/4HANA — Primax Components Production Line Supervisors

### Construct Assessment

| Construct | Score (1-7) | Key Drivers | Key Barriers |
|-----------|-------------|-------------|--------------|
| Performance Expectancy | 3.2 | Real-time inventory visibility | Supervisors perceive no personal work benefit; system is slower than current habits |
| Effort Expectancy | 2.4 | — | 7-step work order flow; touch interface unsuited to glove environment; unstable signal |
| Social Influence | 4.1 | Plant manager support; some senior supervisors leading by example | Inconsistent enforcement leads to collective wait-and-see; "speed culture" resists process orientation |
| Facilitating Conditions | 2.9 | Tablets deployed | Zone C disconnections; slow IT response; no formal training provided |

### Moderator Effects
- **Age**: Supervisors aged 40 and above have lower Effort Expectancy (2.1) and are the main risk group; prioritize 1-on-1 hands-on coaching
- **Experience**: Long tenure creates strong habit inertia; a clear demonstration of relative advantage is needed rather than generic training
- **Voluntariness**: Nominally mandatory but loosely enforced; recommend implementing an audit mechanism in Q1 2026 to activate normative pressure

### Intervention Recommendations
1. **Effort Expectancy**: Customize a supervisor quick interface (3 steps), procure glove-compatible styluses, and strengthen wireless coverage in Zone C — *expected completion within 8 weeks, target Effort score raised to 4.5+*
2. **Facilitating Conditions**: Super User program + offline cache mode — *removes "environmental obstacles" as an excuse*
3. **Performance Expectancy**: Visual attribution on the floor board + usage-based performance bonus — *lets supervisors see "what's in it for me"*
4. **Social Influence**: Formally stop accepting paper records on 2026-03-01; ambassador program — *shifts the cost of waiting from "no benefit" to "clear loss"*

**Forecast**: If Effort Expectancy rises to 4.5 and Facilitating Conditions to 4.0, UTAUT path coefficient estimates suggest Behavioral Intention could rise from 2.7 to 4.8–5.2, corresponding to usage of roughly 70–78%. Reaching the 85% target will still require the social influence mechanisms to be enforced in practice.
```
