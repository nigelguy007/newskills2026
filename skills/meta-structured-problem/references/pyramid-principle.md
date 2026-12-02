# Pyramid Principle — Writing Guide

Barbara Minto developed this framework at McKinsey. Its core proposition is just one: **give the answer first, then the reasons.**

---

## Core Structure: The Pyramid

```
         ┌─────────────────┐
         │ Main recommendation / answer │  ← Say it in the very first sentence
         └────────┬────────┘
        ┌─────────┼─────────┐
        ▼         ▼         ▼
   [Argument 1] [Argument 2] [Argument 3]    ← MECE, 3-5 of them
        │         │         │
     [Details] [Details] [Details]           ← Expand only when asked
```

**Every level must answer the "Why?" or "How?" of the level above it.**

---

## Three Organizing Logics

### 1. Deductive
Best for: the audience already agrees on the framing of the problem and you are deriving a conclusion

```
Premise 1: All high churn stems from a poor onboarding experience
Premise 2: Our 30-day retention is 20 percentage points below the industry
─────────────────────────────────────────────
Conclusion: Our onboarding experience is the main cause of churn
```

**Pitfall**: If a premise is disputed, the conclusion is rejected along with it. When the audience does not accept the premises, switch to the inductive approach.

### 2. Inductive
Best for: several independent pieces of evidence that point to the same conclusion

```
Conclusion (stated first): We should close the northern warehouse

Argument 1: The northern warehouse has the lowest per-person throughput nationwide (2,100 items/person)
Argument 2: Northern rent is 3.2 times that of the Taichung warehouse
Argument 3: 95% of northern orders can be delivered from Taichung within 4 hours
```

Each argument stands on its own, and together they support the conclusion.

### 3. Situational (SCR / Situation-Complication-Resolution)
Best for: persuading a skeptical audience, and for Executive Summaries written for senior leaders

| Component | What to say | Example |
|------|--------|------|
| Situation | Background facts both sides already know | "Q3 gross margin was 18%, against a target of 25%" |
| Complication | The tension that disrupts the status quo | "A competitor cut prices by 15% this quarter; if we do not respond, Q4 customer churn is estimated at 30%" |
| Resolution | The recommendation (the answer) | "We recommend launching a cost restructuring program, with a target of restoring gross margin to 23% within 6 months" |

SCR is not a narrative sequence of "background → problem → analysis → conclusion"; the Resolution is the apex of the Pyramid and must still come first.

---

## The Complete Writing Process

### Step 1: Define the Apex (What is your point?)
Ask yourself one question, then answer it fully in one sentence:

> "If the reader only reads the first line, what should they take away?"

Bad version: "This report analyzes the user churn problem."  
Good version: "Waive delivery fees immediately for users who order 3+ times per week; this can win back 15% of the market share lost to churn within 90 days."

### Step 2: Identify the Supporting Arguments
List all the reasons. Then ask:

1. **Are these arguments MECE?** Do any overlap? Is any key reason missing?
2. **Is each argument strong enough?** If you removed it, would the conclusion still hold? If so, delete it.
3. **Is the number right?** Fewer than 3 usually looks thin; more than 5 is hard for readers to remember.

### Step 3: Order the Arguments
There are three ordering principles; choose one:

| Principle | Best for | Example |
|------|---------|------|
| **Descending order of impact** | Persuasion / recommendations | Put the most powerful argument first |
| **Chronological order** | Plans / processes | Do A first, then B, then C |
| **Structural order** | Diagnosis / analysis | Revenue side, cost side, capital side |

Mixing principles makes the reader lose their sense of direction; pick one and apply it consistently.

### Step 4: Write the Transitions
The logical relationship between arguments needs to be stated explicitly; do not make readers guess:

```
"Three reasons support this recommendation:"          ← inductive transition
"From this we can conclude:"                          ← deductive transition
"The situation has fundamentally changed, because:"   ← SCR transition
```

### Step 5: Add Evidence at the Detail Level
Expand the detail level only when asked, or when you expect pushback.  
The job of the detail level is to **support the argument**, not to show how much work you did.

---

## Common Mistakes Reference Table

| Error pattern | Symptom | How to fix |
|---------|------|---------|
| **Autopsy report** | Opens with background, methodology and data, with the answer buried at the end | Move the conclusion to the first line |
| **Argument turned into description** | "Sales fell" (a statement of fact, not an argument) | Change to "Sales fell because of poor pricing" (includes causality) |
| **Fake MECE** | "Problem: technology, marketing, customer service" (overlapping categories) | Break it down again with an Issue Tree and confirm there is no overlap |
| **Too many arguments** | 7-8 arguments laid out flat | Group them, with no more than 5 per group, and add another level |
| **Support drifting off-topic** | Data at the detail level does not directly support the argument above it | Ask "Which argument does this data support?" If you cannot answer, delete it |

---

## Complete Example: Market Share Loss for a Food Delivery App

**Scenario**: A manager asks, "Why is our market share declining? What should we do?"

### Bad Version (Narrative Order)

> We analyzed the data from the past two quarters. First, looking at user numbers, new user acquisition grew 5%, but churn rose from 8% to 14%. Next, looking at competitors, Panda launched a free-delivery promotion. Our average order value is NT$280, versus NT$310 for Panda... (continues for 3 pages)... Therefore we recommend launching a loyalty program.

Problem: The answer comes last, so the manager has to read everything before learning what the recommendation is.

---

### Good Version (Pyramid Order)

**Apex (first sentence):**
> We recommend launching a free-delivery threshold program for users who place 12 or more orders per month, which is projected to stop 60% of churn within 90 days and recover NT$1.2M in monthly revenue.

**Three arguments:**

**Argument 1: Churn is concentrated among high-frequency users**
- Churn rose from 8% to 14% (+6pp)
- Of this, 72% came from users who previously ordered 3+ times per week
- This group contributes 58% of our GMV

**Argument 2: Churn is strongly correlated with the delivery fee increase**
- In the month after the fee rose from NT$39 to NT$59 (+51%), churn in this group jumped 9pp
- Over the same period, Panda launched a "free delivery on orders over NT$250" offer
- User survey: 47% of churned users cited "delivery fee too expensive"

**Argument 3: The free-delivery threshold program is financially viable**
- The target users (12 or more orders per month) number 84,000
- Average gross margin per order is NT$42, and the free-delivery cost is NT$20 per order
- If 60% of churned users are won back, the net GMV gain exceeds the program cost by 3.1 times

**Next steps:**
1. Launch an A/B test within 2 weeks (the control group stays at current pricing)
2. After 4 weeks, evaluate the change in retention to decide on a full rollout

---

## Applying the Pyramid to Oral Presentations

Written and oral structure are the same, but oral delivery needs extra signposting sentences:

```
Opening (apex):  "My recommendation today is X, for three reasons."
Argument 1:      "First, ... (data) ..."
Argument 2:      "Second, ... (data) ..."
Argument 3:      "Third, ... (data) ..."
Closing (restate): "So I recommend X, which we can test within 2 weeks at the earliest."
```

Do not say "Next I'm going to cover the background"; give the conclusion directly. Add background only when someone asks.

---

## Quick Self-Check List

Before sending out any analysis, ask these five questions:

- [ ] Is the first sentence the recommendation / answer, rather than a statement of background?
- [ ] Are the arguments MECE (no overlap, no gaps)?
- [ ] Does each argument have specific data or facts behind it?
- [ ] Is the number of arguments between 3 and 5?
- [ ] Does every item at the detail level directly support the argument above it?
