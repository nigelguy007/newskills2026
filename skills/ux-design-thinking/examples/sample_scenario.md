# Example: Fitness App Retention Collapse — Finding the Real Cause and Redesigning

## Scenario

FitLoop is a Taiwanese startup that launched a fitness app built around AI-personalized workout plans.
Nine months after launch, the numbers have deteriorated sharply:

- Day-7 retention: 41% → 18% (the gap with competitor Nike Training Club's 34% keeps widening)
- Paid conversion rate: 1.2% (industry average is 3–5%)
- App Store rating: 3.1 stars, with negative-review keywords such as "too complicated" and "every time I open it I don't know where to start"

Vivian, the product owner, goes to designer Kevin: "Users keep saying it's complicated. Should we change the home page to a simpler one-page design?"

Kevin decides to run through Design Thinking first, so the team doesn't jump straight to a solution.

---

## Analysis

### Stage 1 — Empathize

Kevin organized a 5-day research effort. Instead of surveys, he used observation and interviews:

**Methods**
- Contextual Inquiry: followed 8 users as they used the app in real workout settings, including the gym, living rooms at home, and office stairwells
- Interviewed 12 former users who churned between day 7 and day 14 (recruited via push notification)
- Read the 90 most recent negative App Store reviews

**Key insights**

| Observed behavior | What users said | Underlying feeling |
|---|---|---|
| After opening the app, pauses for 8–15 seconds, scrolls up and down, then closes it | "I don't know what I should train today" | Decision fatigue |
| Workout plan completion rate is 23%, but single-exercise completion rate is 91% | "Each set of exercises is fine, the plan is just too long" | Gap between expected time and actual time |
| 62% of users only open the app within 2 minutes before working out | "I'm already in the locker room, I don't have time to set things up slowly" | The usage context is "low attention, high urgency" |
| Churned users almost all leave on days 4–6, not day 1 | "The first few days felt fresh, then it felt impossible to keep up" | Gave up before a habit loop had formed |

**Biggest surprise**: Users don't find the app "too complicated." They find it hard to know "what to do today." The sense of complexity comes from the decision, not the interface.

---

### Stage 2 — Define

**POV Statement**

> Office workers who are just starting a fitness habit need to know "what to do today" the moment they arrive at the gym,  
> because their cognitive resources have already been drained by a full day of work, and any step that requires a decision becomes a reason to quit.

**How Might We questions** (expanded from the POV)

1. HMW let users see today's task within 3 seconds of opening the app, with no choices required?
2. HMW make the plan's time commitment believable (rather than "about 30 minutes")?
3. HMW step in proactively on days 4–6 of a user's journey (when the habit is most fragile), instead of waiting passively?
4. HMW design the sense of accomplishment from "completing a workout" so that it becomes a trigger that brings people back?
5. HMW make users feel the app knows them, instead of starting over every time?

> **Deliberately excluded HMW**: "HMW simplify the interface" — this is Vivian's default solution, not the problem itself.

---

### Stage 3 — Ideate

**Divergent phase** (Kevin led a 90-minute cross-functional workshop with 6 people)

Produced 54 ideas, covering:
- Notification and reminder mechanisms (11)
- Home page information architecture changes (9)
- Plan personalization logic (14)
- Social and competition mechanics (8)
- Reward and achievement systems (12)

**Convergent phase** (dot voting + impact × feasibility matrix)

Narrowed down to 3 concepts:

| Concept | Core idea | Hypothesis to test |
|---|---|---|
| **Zero-Decision Launch** | Opening the app immediately shows "Today's Plan" with no taps required; the plan is generated automatically by AI based on the last workout | If the opening decision is eliminated, the share of users who start a workout will rise from 41% to 60%+ |
| **Micro-Commitment Plan** | Every plan is a fixed 20 minutes, with the exact seconds displayed (not "about 20 minutes") | If the time commitment is believable, plan completion will rise from 23% to 45%+ |
| **Day 5 Rescue** | When the app detects a user has not opened it for 2 consecutive days (falling on days 4–6), it sends a personalized message plus a lower-barrier plan (5 minutes) | A targeted intervention can lift day-7 retention by 10+ percentage points |

---

### Stage 4 — Prototype

**Decided to test Concept A (Zero-Decision Launch) first**, because it affects all users and carries the highest risk.

**Prototype type**: Clickable Figma prototype (no code)

**Prototype scope** (deliberately limited):
- Only the main flow of "open app → see today's plan → start the first exercise"
- No AI logic implemented: a hard-coded fake plan simulates it
- No secondary features such as the settings page or history

**Specific hypotheses tested**:
1. When users see a "Start Now" button on the home page, do they hesitate or want to "look at other options" first?
2. Do users accept "AI decides for you," or do they need a sense of control?

Build time: 2 days (Kevin alone)

---

### Stage 5 — Test

**Test execution**: Recruited 10 target users (who had never used FitLoop) to operate the prototype in a simulated scenario

**Observed results**

| Test item | Result |
|---|---|
| Average time from opening the app to tapping "Start Workout" | Original 42 seconds → prototype 9 seconds |
| Share who started a workout (within 5 minutes) | Original 3/10 → prototype 9/10 |
| Share who "wanted to pick a plan themselves" | 3 of 10 (but after the test they said "if the AI recommends accurately, I can accept it") |
| Most frequently asked questions | "Will it recommend the same thing tomorrow?" "Can I change it?" |

**Validation**: Zero-decision launch does significantly reduce friction; the hypothesis holds.

**Unexpected finding**: Users need an "escape hatch." They accept the AI making the decision, but they must feel they "can change it at any time" (even if they never actually do). This is the key design requirement for the next round.

**Loop back to Define**: Add to the POV:
> Users are willing to hand over decision-making, provided they feel they keep control (even if it's an illusion).

---

## Result

```markdown
# Design Thinking Sprint: FitLoop 留存率改善

## Empathize
- User: 剛開始健身習慣的台灣上班族，使用情境為健身房 / 下班後，低認知資源狀態
- Key insights from research:
  - 流失發生在第 4–6 天，不是第 1 天
  - 決策疲勞（不知道今天做什麼）是主因，不是介面複雜度
  - 62% 用戶在健身前 2 分鐘才開 App，屬於「高急迫、低注意力」情境
- Surprises: 用戶完成單一動作的意願很高（91%），問題在課表啟動門檻

## Define
- POV: 剛開始健身的上班族需要打開 App 立刻知道今天做什麼，
  因為工作消耗了決策資源，任何選擇步驟都會變成放棄的理由。
- How Might We:
  1. HMW 讓用戶 3 秒內看到今日任務？
  2. HMW 讓時間承諾變得可信？
  3. HMW 在第 4–6 天主動介入？
  4. HMW 把完成感設計成回訪觸發器？
  5. HMW 讓用戶感覺 App 認識自己？

## Ideate
- Ideas generated: 54
- Top 3 concepts:
  1. Zero-Decision Launch（直接顯示今日 AI 課表）
  2. Micro-Commitment 課表（精確 20 分鐘，顯示秒數）
  3. Day 5 Rescue（連 2 天未開 App 時觸發降門檻版課表）

## Prototype
- Prototype type: Figma 可點擊原型（硬編碼假課表）
- What it tests: 消除開場決策是否降低啟動摩擦；用戶是否接受 AI 代為決定

## Test
- User feedback: 9/10 人在 9 秒內啟動訓練（原版 42 秒、3/10 人）
- Validated: 零決策設計大幅降低摩擦，啟動率從 30% → 90%
- Invalidated: 「用戶不需要控制感」——實際上需要隱性逃生門（「我可以改」）
- Next iteration: 加入 AI 課表旁的小字「輕觸可修改」，即使 90% 人不會用
```

**Prioritized next actions**:

1. **Immediately**: Implement Zero-Decision Launch (estimated 2 weeks of engineering); A/B test target: start rate +20 pp
2. **Second round**: Micro-Commitment Plan with exact time display (estimated 1 week)
3. **Third round**: Day 5 Rescue notification logic (estimated 3 weeks, needs backend support)
4. **Open question**: AI recommendation quality has not yet been tested. A separate Empathize cycle is needed, focused on how accurate the AI's recommendations feel to users.

---

Skipped: I left the Chinese text inside the fenced code block untouched, since the instructions say to keep the code fence contents as-is apart from comments. Say so if you want that template translated too.
