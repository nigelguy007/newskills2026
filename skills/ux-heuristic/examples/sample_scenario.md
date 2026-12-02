# Example: Task Creation Flow Audit for a SaaS Project Management Tool

## Scenario

**Company:** Planify (a Taiwanese B2B SaaS company offering project management tools for small and mid-sized businesses)
**Timing:** March 2026, before the end-of-quarter sprint. Product owner Vivian noticed that 23% of the complaints reported by customer support concentrated on the "task creation" flow.

Vivian's question:
> "Customer support says many people only discover after creating a task that they assigned it to the wrong person, typed the due date in the wrong format, or don't know whether the task was created after pressing submit. We're short on time. Can you help me quickly find the highest-priority problems?"

**Evaluation scope:** Task creation flow (3 screens: new task form → submission confirmation → task detail page)
**Evaluator:** 1 UX expert (this is a quick review; ideally 3-5 evaluators)

---

## Analysis

### Step 1: Define scope and task script

The evaluation target is the full flow of "creating a task with a due date that is assigned to a colleague."

Screens covered:
1. Sidebar "+ New Task" button → task form modal
2. Form submission → system response
3. Task detail page (where the user lands after the task is created)

---

### Step 2: Walkthrough + violation marking (screen by screen)

#### Screen A: Task form modal

| Element | Observation |
|------|------|
| Title field | No character count hint; input is truncated after 150 characters with no warning |
| Due date | Plain text input with placeholder `YYYY/MM/DD`, but the system accepts `MM/DD/YYYY` and converts it silently |
| Assignee | Dropdown requires scrolling through a list of 80+ names, with no search box |
| Priority | Default value is "Medium", but there is no visual distinction (the three dots for High/Medium/Low are similar in color) |
| Submit button | No state change after clicking; the modal closes after about 1.5 seconds |

#### Screen B: After form submission

- The modal closes immediately with no confirmation message (no toast, no banner)
- With network latency, users cannot tell whether the task was created successfully

#### Screen C: Task detail page

- Automatically redirects to the detail page (but only when the action is done on the same page; arriving from an email link does not redirect)
- Error scenario: if the due date format ultimately cannot be parsed, it displays "Invalid date" with no explanation or guidance for correcting it

---

### Step 3: Severity ratings

| # | Location | Heuristic | Issue description | Severity |
|---|------|----------|----------|--------|
| 1 | Submit button | #1 Visibility of system status | After clicking submit, the button shows no loading state and the modal simply closes. Users are unsure whether the action succeeded, and double-clicking commonly creates duplicate tasks | **4** |
| 2 | Due date field | #5 Error prevention | The system accepts two date formats (YYYY/MM/DD and MM/DD/YYYY) and converts silently, so users have no way to tell whether the date was misinterpreted | **4** |
| 3 | Error screen | #9 Help users recognize, diagnose, and recover from errors | Date parsing failure shows "Invalid date" with no explanation of the cause or how to fix it, leaving users to guess | **3** |
| 4 | Assignee dropdown | #6 Recognition rather than recall | A list of 80+ names with no search forces users to scroll to find someone, leading to a high rate of wrong assignments | **3** |
| 5 | Priority options | #4 Consistency and standards | The three levels High/Medium/Low (dark orange/orange/light orange) are hard to tell apart and violate the usual red/yellow/green convention | **2** |
| 6 | Title field | #1 Visibility of system status | No character counter; input is truncated after 150 characters, but users get no warning before truncation | **2** |
| 7 | Modal | #3 User control and freedom | If the user clicks outside the modal while the form is half filled, it closes and clears immediately, with no "confirm leave" prompt | **2** |
| 8 | Task detail page | #10 Help and documentation | The detail page has no guidance on how to edit; first-time users often assume a task cannot be modified after creation | **1** |

---

### Step 4: Prioritization

**Severity 4 (must fix before release):**
- Issue #1: Submit button lacks feedback → add a loading spinner + success toast
- Issue #2: Date format converted silently → accept a single unified format, or replace the plain text input with a date picker

**Severity 3 (high priority this quarter):**
- Issue #3: Error message offers no guidance → change to "Invalid due date format. Please use YYYY/MM/DD, for example 2026/06/30"
- Issue #4: Assignee has no search → add live search filtering to the dropdown

---

## Result

```markdown
# Heuristic Evaluation: Planify Task Creation Flow

## Summary
- Total violations found: 8
- Severity 4 (catastrophe): 2
- Severity 3 (major): 2
- Severity 2 (minor): 3
- Severity 1 (cosmetic): 1

## Critical Issues (Severity 3-4)
| # | Location | Heuristic | Issue | Severity | Recommendation |
|---|----------|-----------|-------|----------|---------------|
| 1 | Submit button | #1: Visibility of system status | No loading state after clicking submit; the modal closes silently, and repeated clicks create duplicate tasks | 4 | Add a loading spinner; show the toast "Task created" on success |
| 2 | Due date field | #5: Error prevention | Dual formats converted silently; users cannot tell whether the date is correct | 4 | Switch to a date picker; or fix a single format and show the parsed result in real time |
| 3 | Error screen | #9: Error recovery assistance | "Invalid date" gives no explanation; users do not know how to fix it | 3 | Have the error message explain the correct format and provide an example |
| 4 | Assignee dropdown | #6: Recognition rather than recall | 80+ people with no search; scrolling is slow and error-prone | 3 | Add live search filtering (start filtering after 2 characters are typed) |

## Other Issues (Severity 1-2)
| # | Location | Heuristic | Issue | Severity |
|---|----------|-----------|-------|----------|
| 5 | Priority options | #4: Consistency and standards | High/Medium/Low colors are hard to distinguish and violate the red/yellow/green convention | 2 |
| 6 | Title field | #1: Visibility of system status | No character count; no warning before truncation | 2 |
| 7 | Modal | #3: User control and freedom | Clicking outside clears the form directly, with no leave confirmation | 2 |
| 8 | Task detail page | #10: Help and documentation | No "how to edit" guidance; first-time users assume it cannot be modified | 1 |
```

**Recommended actions for Vivian:**

The direct root causes of this 23% share of complaints are Issue #1 (duplicate tasks) and Issue #2 (wrong dates). These two Severity 4 issues should be fixed first in this quarter's sprint. After the fixes, complaints of this type are estimated to drop by 60-70%. Issues #3 and #4 go into this quarter's backlog.

> ⚠️ Note: This review was done by a single evaluator, whose discovery rate is roughly 35%. If you want full validation before the redesign, we recommend adding usability tests with 3-5 users to confirm the real impact of #4 (assignee search).
