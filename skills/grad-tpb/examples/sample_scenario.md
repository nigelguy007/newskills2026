I'll write the example directly from the content and requirements in SKILL.md:

```markdown
# Example: Behavioral Intention Analysis of Employee Adoption of a Zero-Trust VPN

## Scenario

MitraCloud is a Taiwanese B2B SaaS company with about 280 employees. In Q1 2026, the IT department mandated a zero-trust architecture, requiring all employees to switch from the legacy SSL VPN to the new ZTNA client (Cloudflare Access) by 2026-03-31.

One month after launch, IT manager Vivian observed that:

- After the mandatory switch, about **38% (107 people)** still fell back to the old VPN at least once a week (IT had not yet fully shut down the old channel, keeping it as a grace period)
- In the internal satisfaction survey, the average score for "I intend to keep using the new system long term" was only 3.1 / 7
- The support tickets contained many comments like "I know I should use the new one, but whenever I'm in a hurry I still use the old one"

Vivian wants to know: why does the intention exist while the behavior is inconsistent? Which link is the highest-leverage point for intervention?

---

## Analysis

### Step 1 — Behavior Specification (TACT)

| Dimension | Definition |
|------|------|
| **Target** | MitraCloud's internal protected company resources (GitLab, Confluence, Grafana) |
| **Action** | Launch the Cloudflare Access client for every remote access, instead of the legacy SSL VPN |
| **Context** | Working from any non-office network (home, on the go, business travel) |
| **Time** | Every time employees work remotely, starting Q2 2026 |

> A precise definition keeps later surveys and focus-group interviews from meaning different things by "using the new system."

---

### Step 2 — Assessment of the Three Predictors

Vivian commissioned the internal People Ops team to run a quick survey of 120 sampled employees on a 7-point Likert scale (1 = strongly disagree, 7 = strongly agree), together with 8 stratified focus-group interviews (2 each for engineers, sales, PMs, and finance).

#### Attitude — average 5.1 / 7 ✅ Fairly positive

**Core behavioral beliefs:**

| Belief | Outcome evaluation (+/−) | Belief strength (1–7) | Weighted contribution |
|------|--------------|--------------|---------|
| ZTNA is more secure than the old VPN | + 6.2 | 5.8 | +36.0 |
| The new system may make my login slower | − 5.5 | 4.9 | −26.9 |
| No need to remember a password after the switch, so it's more convenient | + 4.8 | 4.1 | +19.7 |
| The client occasionally crashes after version updates | − 4.7 | 3.6 | −16.9 |

Employees broadly agree that the new system is more secure, but they worry about login latency and stability, so attitude leans slightly positive.

**Intervention potential: Medium** (the attitude foundation is sufficient; heavy persuasion is not needed)

---

#### Subjective Norms — average 3.8 / 7 ⚠️ Weak

**Key referents:**

| Referent | Perceived pressure (1–7) | Motivation to comply (1–7) | Weighted contribution |
|---------|--------------|--------------|---------|
| Direct manager | 4.1 | 5.6 | +23.0 |
| Teammates in the same group | 3.2 | 4.8 | +15.4 |
| IT department | 5.2 | 3.1 | +16.1 |
| Cross-department partners | 2.7 | 3.9 | +10.5 |

The focus-group interviews revealed a key pattern: **managers themselves often use the old VPN** (especially sales managers before client presentations), which reverses the modeling effect: "If the people above me do it too, why should I be strict about it?" The IT department has issued a clear directive, but the "motivation to comply" is low, because employees feel IT doesn't understand the pressures of the business front line.

**Intervention potential: High** (manager modeling behavior is a lever that can change immediately)

---

#### Perceived Behavioral Control (PBC) — average 3.4 / 7 ⚠️ Weakest

**Control beliefs:**

| Control factor | Nature | Power (1–7) | Frequency (1–7) | Weighted contribution |
|---------|------|----------|----------|---------|
| "Re-authenticating is too much hassle when I'm in a hurry" | Barrier | 5.9 | 5.4 | −31.9 |
| "ZTNA connections fail often when the Wi-Fi is unstable" | Barrier | 5.1 | 4.2 | −21.4 |
| "The company provides IT Helpdesk support" | Facilitator | 3.8 | 2.1 | +8.0 |
| "Once it's set up, it's actually very automatic" | Facilitator | 4.0 | 2.9 | +11.6 |

Employees accept the new system at the cognitive level (positive attitude), but the friction they hit in actual use (re-authentication frequency, connection stability) makes them feel it is "not within my control." PBC is the weakest of the three predictors, which directly triggers the Iron Law:

> **The intention exists, but PBC is low, so the conversion from intention to behavior fails.**

**Intervention potential: High** (the weakest item, so the greatest leverage)

---

### Step 3 — Intention Strength and Intention-Behavior Gap Assessment

- **Intention strength**: Moderate (a long-term usage intention of 3.1 / 7, plus verbal compliance paired with inconsistent behavior)
- **Intention-behavior gap risk**: **High**

Gap mechanism: Because PBC is so low, even employees who intend to use the new system revert to old habits as soon as time pressure or technical barriers appear. The 38% relapse behavior Vivian observed is a typical case of "situational control overriding intention."

---

### Step 4 — Intervention Design

**Primary lever: PBC (weakest, so tackle first)**

1. **Reduce re-authentication friction**: IT extends the ZTNA session lifetime from 4 hours to 12 hours and enables biometric login via Touch ID / Windows Hello, which should eliminate the "re-authenticating when in a hurry" barrier.
2. **Improve connection stability**: Build fallback rules for the 5 most frequently reported Wi-Fi scenarios (specific hotels, coworking spaces); open a real-time `#ztna-support` channel in Slack with a 15-minute response SLA.

**Secondary lever: Subjective Norms (manager modeling behavior)**

3. **Managers lead by example**: Vivian speaks directly with each department VP, asking managers to publicly show their own ZTNA usage on screen at the next all-hands meeting (making the descriptive norm visible); sales managers commit to deactivating their old VPN accounts.
4. **Peer social proof**: Show a live counter on the internal wiki homepage: "This week's zero-trust adoption rate: X%," leveraging the descriptive norm (most people are using it) rather than the injunctive norm (you should use it).

**Intention-behavior bridge: Implementation Intentions**

5. Work with HR to add the following to the onboarding checklist: "**If** I open my laptop at a coffee shop, **then** my first step is to click the Cloudflare Access icon." The if-then plan links the situational cue directly to the behavior, bypassing the intention depletion that comes with having to decide in the moment.

---

## Result

## TPB Analysis: Switching to the Cloudflare Access ZTNA Client

### Behavior Specification (TACT)
- Target: MitraCloud internal protected resources (GitLab, Confluence, Grafana)
- Action: Launch the Cloudflare Access client for every remote access
- Context: Any non-office network environment
- Time: Every remote work session, starting Q2 2026

### Predictor Assessment
| Predictor | Score | Key Beliefs | Intervention Potential |
|-----------|-------|-------------|----------------------|
| Attitude | 5.1 / 7 ✅ | High agreement on security; concerns about latency and stability | Low |
| Subjective norms | 3.8 / 7 ⚠️ | Managers do not lead by example; IT's credibility is insufficient | High |
| PBC | 3.4 / 7 ⚠️ | High authentication friction; high connection failure rate | High |

### Intention Strength: Moderate (3.1 / 7)
### Intention-Behavior Gap Risk: High

### Recommended Intervention
1. **PBC (primary)**: Extend sessions to 12 hours + biometric login to eliminate the most frequent barrier; set up a Slack support channel with a 15-minute SLA
2. **Subjective Norms (secondary)**: VP-level public commitment to deactivate the old VPN; show a live adoption-rate counter on the internal wiki
3. **Implementation Intention**: Embed an if-then plan in the onboarding checklist so that environmental cues such as "opening the laptop at a coffee shop" directly trigger the ZTNA launch behavior

**Expected metrics** (6 weeks after intervention): Old VPN usage drops from 38% to < 10%; long-term usage intention score rises from 3.1 to ≥ 5.0.
```
