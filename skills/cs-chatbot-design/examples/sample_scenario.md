# Example: Reservation Bot Design for a Hot Pot Chain

## Scenario

**Company**: Ja Bai Er Hot Pot (呷百二火鍋), a mid-sized Taiwanese chain with 15 locations
**Background**: Reservations currently happen entirely by phone. On weekends, 3 phone operators can't keep up, and the abandonment rate is as high as 40%. Marketing manager Jenny wants to deploy a reservation bot on the LINE Official Account, with a goal of handling 70% of reservation requests without human intervention.

**Jenny's question**:
> "We want to build a LINE bot so customers can book tables themselves. It needs to collect the table, party size and time, and also let people look up or cancel an existing reservation. I'm not sure where to start."

---

## Analysis

### Step 1: Clarify the Intent Catalog

Start by identifying the core intents from Ja Bai Er's use cases (goal: cover 80% of inquiries):

| Intent | Description | Example Utterances | Priority |
|--------|-------------|--------------------|---------|
| `make_reservation` | New reservation | "I'd like to make a reservation", "Book a table for 4 on Saturday", "I want to reserve a table" | H |
| `check_reservation` | Look up an existing reservation | "What time is my reservation?", "Can you confirm my booking?" | H |
| `cancel_reservation` | Cancel a reservation | "Cancel my reservation", "We can't make it anymore", "Cancel my Friday booking" | H |
| `modify_reservation` | Change party size or time | "Change it to 6 people", "Can I move it up to 6 o'clock?" | M |
| `check_availability` | Ask whether a specific time slot is open | "Are there seats at 7 PM on Saturday?", "Are there any free tables tomorrow?" | M |
| `check_hours` | Ask about opening hours | "What time do you open?", "What's the latest I can book?" | M |
| `check_location` | Ask about branch locations | "Where is the Daan branch?", "Is there one near an MRT station?" | L |
| `fallback` | Unrecognized input | Any input that doesn't match the above | H |

> **8 intents, covering an estimated 90%+ of inbound messages. Don't build finer-grained sub-intents yet (for example, splitting `modify_reservation` further). Decide that from the conversation logs after launch.**

---

### Step 2: Main Reservation Flow (Slot Filling)

`make_reservation` is the most complex multi-turn conversation and requires 4 slots:

| Slot | Type | Validation | If missing |
|------|------|-----------|--------|
| `branch` | String (branch name) | Must be one of the 15 branches | Ask "Which branch would you like to book?" |
| `party_size` | Integer 1–20 | More than 10 people → hand off to a human (private room needed) | Ask "How many guests?" |
| `date` | Date | Within 60 days from today, on a business day | Ask "Which day?" |
| `time` | Time | 11:30–14:00 / 17:00–21:30 | Ask "What time?" |

**Full conversation flow (happy path)**:

```
1. User: "I'd like to make a reservation"
2. Bot:  "Sure! Which branch would you like to book?
          [Xinyi] [Daan] [Banqiao] … (quick menu)"
3. User: selects "Daan"
4. Bot:  "How many guests?"
5. User: "4 people"
6. Bot:  "Which day?"
7. User: "This Saturday" → system resolves to 2026-04-11
8. Bot:  "What time? (Available slots: 12:00 / 17:30 / 18:00 / 18:30 / 19:00)"
9. User: selects "18:30"
10. Bot: "Let me confirm: Daan branch, 4 guests, 4/11 (Sat) 18:30. Is that right?
           [Confirm] [Change]"
11. User: "Confirm"
12. Bot:  "Reservation confirmed! ✅ Booking number #A2847.
           Please arrive 30 minutes before your meal. The table will be released if you are more than 15 minutes late.
           To cancel or change, reply with your booking number."
```

**Exception paths**:
- **Party size > 10**: "Parties of 10 or more need a private room. I'll connect you with branch staff 😊" → handoff
- **Time slot full**: "18:30 is fully booked. Would 18:00 or 19:00 work?" → re-select time slot
- **Non-business day (Monday)**: "The Daan branch is closed on Mondays. Please choose another date."

---

### Step 3: Lookup and Cancellation Flows (Single-turn + Confirmation)

**`check_reservation`** (single turn, identity verification required):
```
User: "Look up my reservation"
Bot:  "Please enter your booking number or the last 4 digits of your mobile number:"
User: "2847"
Bot:  "Found it! #A2847 — Daan branch, 4 guests, 4/11 18:30.
        [Cancel reservation] [Change reservation] [Done]"
```

**`cancel_reservation`** (confirmation required, to prevent accidental taps):
```
User: "Cancel my reservation"
Bot:  "Please enter your booking number:"
User: "A2847"
Bot:  "Confirm cancellation: Daan branch 4/11 18:30, 4 guests. This cannot be undone.
        [Yes, cancel] [Keep it]"
User: "Yes, cancel"
Bot:  "#A2847 has been cancelled. We hope to see you next time 🙏"
```

---

### Step 4: Fallback Strategy

```
1st fallback:
  Bot: "Sorry, I didn't catch that 😅 I can help you with:
         [Make a reservation] [Look up reservation] [Cancel reservation] [Branch info]"

2nd fallback (consecutive):
  Bot: "Let me connect you with a live agent. One moment!"
       → Transfer to the LINE customer service account or leave a phone number for a callback
```

---

### Step 5: Setting Metric Targets

| Metric | Target | How it's calculated |
|--------|------|---------|
| Intent accuracy | > 88% | Manual sample check of the first 1,000 conversations |
| Containment rate | > 70% | Conversations that don't trigger a handoff / total conversations |
| Fallback rate | < 12% | Fallback intent triggers / total messages |
| Reservation completion | > 65% | Successful completions after entering `make_reservation` / starts |
| CSAT | > 4.2/5 | One rating question sent after a reservation is completed |

---

## Result

```markdown
# Chatbot Design: Ja Bai Er Hot Pot (呷百二火鍋) LINE Reservation Bot

## Intent Catalog
| Intent | Description | Example Utterances | Priority |
|--------|-------------|-------------------|---------|
| make_reservation | New reservation (multi-turn slot filling) | "I'd like to make a reservation", "Book a table for 4 on Saturday" | H |
| check_reservation | Look up an existing reservation | "What time is my reservation?", "Confirm my booking" | H |
| cancel_reservation | Cancel a reservation (confirmation required) | "Cancel my reservation", "We can't make it anymore" | H |
| modify_reservation | Change party size or time | "Change it to 6 people", "Can I come earlier?" | M |
| check_availability | Ask whether a specific time slot is open | "Are there seats at 7 on Saturday?" | M |
| check_hours | Ask about opening hours | "What time do you open?", "What's the latest?" | M |
| check_location | Ask about branch locations | "Where is the Daan branch?" | L |
| fallback | Unrecognized input | — | H |

## Dialogue Flows

### make_reservation (main flow)
1. User: "I'd like to make a reservation"
2. Bot: Ask for branch (quick menu)
3. User: Select branch
4. Bot: Ask for party size
5. User: Give party size (>10 → handoff)
6. Bot: Ask for date
7. User: Give date
8. Bot: Ask for time (show only slots with availability)
9. User: Select time
10. Bot: Confirmation summary + [Confirm]/[Change]
11. User: Confirm
12. Bot: Reservation confirmed + booking number

### cancel_reservation
1. User: "Cancel my reservation"
2. Bot: Ask for booking number
3. User: Provide number
4. Bot: Show reservation details + second confirmation
5. User: Confirm cancellation
6. Bot: Cancellation confirmed

## Fallback Strategy
- 1st miss: Redirect + quick menu (4 main functions)
- 2nd consecutive miss: Transfer to a live agent

## Metrics Targets
| Metric | Target |
|--------|--------|
| Intent accuracy | > 88% |
| Containment rate | > 70% |
| Fallback rate | < 12% |
| Reservation completion | > 65% |
| CSAT | > 4.2/5 |
```

**Three things to do before launch**:
1. Run UAT with **10+ real customers who are not branch staff**, and record how they phrase their first message (this is where your training data comes from).
2. Connect `check_availability` to the live reservation system. Otherwise the bot will show "available" when the system has no seats, which damages trust.
3. Set up a weekly review of the conversation logs. For the first three months, review 50 failed conversations each week and update the training data each time.
