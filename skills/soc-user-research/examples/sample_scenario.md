Below is the full content of `sample_scenario.md`. Please write it to `soc-user-research/examples/sample_scenario.md`:

---

```markdown
# Example: Investigating Checkout Abandonment in an E-commerce Store

## Scenario

**Company**: Lumio — a small-to-mid-sized design and home-goods e-commerce store in Taiwan, with about 45,000 monthly active users  
**Situation**: The product team noticed that over the past three months the checkout abandonment rate climbed from 58% to 72%, while the conversion rate fell 14% over the same period.  
Google Analytics shows most users leaving at the "enter shipping address" step, but can't explain why.

**User's question**:
> "We know where we're losing people, but not why. We'd like to run a survey asking users why they didn't buy. Would that work?"

---

## Analysis

### Step 1 — Confirm the research question

The core question to answer is: **Why do users abandon at the address step?**

This is a "Why" question, not a "How many" question.

Applying the Iron Law:
> "Why" questions → Interviews / Observation (qualitative methods)

The product team wants to use a survey, but a survey can only quantify options that are already known (for example, "Please select your reason for abandoning: A/B/C"). If the pain points aren't yet clear, a survey will miss the real problem. **Run interviews first to find the causes, then use a survey to validate their scale.**

---

### Step 2 — Method selection

| Question | Suitable method | Unsuitable method | Rationale |
|------|---------|-----------|------|
| Why do users abandon their orders? | Depth interview | Survey | Requires understanding mental models and context, not counting |
| Which pain points are most widespread? | Survey (follow-up) | — | Do it after interviews confirm the answer options |

**Chosen method: Depth Interview**
- Sample: 12 participants
  - 8 = abandoned at the address step in the past 30 days (recruited via backend event logs + email)
  - 2 = completed a purchase (control group, to rule out site-wide problems)
  - 2 = bought from a competitor after abandoning (churned users, the most valuable)
- Excluded: first-time visitors (too early in the journey to evaluate the checkout flow)

---

### Step 3 — Interview guide design

**Warm-up (2 minutes)**
> "To start, could you tell me about your usual online shopping habits? About how often do you buy, and what do you usually buy?"

**Context reconstruction (5 minutes)**
> "Think of the most recent time you added something to your cart on Lumio. Can you walk me through that whole process again, starting from when you opened the site?"

**Core questions (20 minutes)**
1. "Did you end up completing that order? (If not) What happened afterward?"
2. "You mentioned stopping when you got to the address step — what was going through your mind at that moment?"
3. "Was there anything on that page that made you hesitate or feel unsure?"
4. "Did you end up getting that item? Where did you buy it?" (must ask churned users)
5. "If you were describing that shopping experience to a friend, what would you say?"

**Question styles to avoid**:
- ❌ "If we added Line Pay, would you have bought it?" (hypothetical)
- ❌ "Do you think our checkout form is a hassle?" (leading)
- ❌ "Would you consider using Lumio again next time?" (no predictive value)

**Closing confirmation (3 minutes)**
> "Let me check that I understood you correctly — you mainly stopped because you weren't sure whether you could pick up at a convenience store, and then you couldn't find customer service, so you closed the page for the time being. Is that right?"

---

### Step 4 — Analysis (after the interviews)

**Affinity mapping results (12 interviews)**:

| Theme | Occurrences | Representative quote |
|------|---------|-----------|
| Unsure whether a convenience-store pickup option exists | 9/12 | "I kept scrolling down looking for FamilyMart, and when I couldn't find it I didn't want to fill anything in" |
| Payment methods other than credit card aren't obvious | 7/12 | "I thought it was card only, so I figured forget it" |
| Page loads too slowly (mobile) | 5/12 | "It started spinning halfway through filling it out, so I just closed it" |
| Can't find shipping cost information | 6/12 | "I didn't know how much shipping would be. I only found out after filling everything in, so I cancelled" |
| Insufficient trust in the brand (new users) | 3/12 | "I couldn't see anything about returns or exchanges, so I wasn't sure and decided not to buy yet" |

**Key finding**: The main driver of abandonment is not "the flow is too tedious" but an **information architecture problem** — users can't find the key decision information (delivery methods, payment options, shipping cost) before they have to fill in their details.

---

## Result

### Research plan output

```markdown
# User Research Plan: Lumio Checkout Abandonment Investigation

## Research Questions
1. What are the actual reasons users abandon at the shipping address step?
2. What different experience do competitors offer in the same situation?

## Method
- Type: Depth Interview
- Rationale: The core question is a "Why" question and requires understanding context and mental models; a survey cannot cover unknown pain points
- Sample: 12 participants (8 abandoned / 2 completed purchase / 2 abandoned then went to a competitor); recruited via backend event logs + email
- Timeline: 5 days recruiting, 2 weeks interviewing, 3 days analysis, 20 days total

## Discussion Guide
Core questions: "Walk me through that shopping experience" → "What were you thinking when you got to the address step?" → "What happened afterward?"
Avoid: hypothetical questions, leading questions

## Analysis Plan
- Affinity mapping of transcripts, grouped by pain-point theme
- Themes raised by 5 or more participants are treated as priority improvements
- Analyze churned-user interviews separately to identify competitor advantages
```

### Recommendations for the product team

1. **Fix the information architecture first, rather than redesigning the flow**: Add a "delivery options summary" (including convenience-store pickup) and a "shipping cost explanation" at the top of the form page. This is expected to reduce the biggest trigger for abandonment.
2. **Run the survey in a second phase**: With five pain-point themes now known, you can design a survey with the right answer options and validate how widespread each issue is among 500 users.
3. **Don't ask "Would you buy next time?"**: People predict their own behavior poorly. A/B test the fixed page directly and let conversion rates speak.
```
