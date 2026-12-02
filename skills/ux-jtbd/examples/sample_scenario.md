# Example: Fitness Tracking App "Motifit" User Churn Analysis

## Scenario

Motifit is a Taiwan-based fitness tracking app that launched in Q3 2024. Three months later, its MAU fell from 12,000 to 6,800, a churn rate of 43%. The product team ran a survey, and the feedback centered on "not enough features" and "the interface is hard to use," so the team was preparing to schedule a batch of feature-development sprints.

Product owner Vera pulled a designer aside just before a meeting:

> "I don't think we've figured out why users are leaving. They say there aren't enough features, but Garmin and Apple Fitness have more features, and they didn't keep these users either. Maybe the survey asked the wrong questions. Can you re-analyze this using the JTBD framework?"

---

## Analysis

### Step 1: Identify the Trigger Situation

From behavior logs for the three weeks before cancellation and in-depth interviews with 5 churned users (30 minutes each), we found three recurring trigger situations:

| Situation | Frequency |
|------|---------|
| **Just starting an exercise plan** (New Year's resolution, doctor's advice, friends organizing a group) | 62% |
| **Hitting a plateau** (progress stalls, motivation fades) | 28% |
| **Restarting after a life event** (back from a business trip, recovered from illness) | 10% |

> 62% of users downloaded Motifit when they were "just starting an exercise plan"; they were not long-term exercisers.

---

### Step 2: Dig Out the Real Job

In the interviews we kept asking "Why? One level deeper?":

- User said: "I want to log my workouts." → Why?
- "So I know whether I'm hitting my goals." → Why does that matter?
- "Because I'm afraid of losing steam after a few days. I never followed through before." → Why would this time be different?
- "If I have a record, I can prove to myself that I really did it."

**Core Job (Job Story format):**

```
When 我立下運動目標卻對自己沒信心，
I want to 看見我真的在持續行動的具體證據，
so I can 相信這次我是認真的，不是又在騙自己。
```

This is a **self-persuasion** job, not "recording fitness data."

---

### Step 3: Break It Down Across Three Dimensions

| Dimension | Content |
|------|------|
| **Functional** | Create workout records, see streak days, generate weekly reports |
| **Emotional** | Feel like "I'm a person with self-discipline"; counter the disappointment in oneself |
| **Social** | (Relatively minor) Share progress with friends or the community and get recognition |

> The emotional dimension matters far more than the functional one: users did not leave because heart-rate analysis was missing, but because Motifit **could not make them believe they had followed through**.

---

### Step 4: Inventory of Existing "Hired Solutions" (the Real Competitors)

| Solution | What Job It Fulfills | Shortcomings |
|------|-------------|---------|
| Apple Fitness+ | Full-featured, heart-rate integration | Too complex for beginners, easily creates the frustration of "I can never meet this standard" |
| Paper workout journal | Handwriting gives a sense of ritual and reality | No streak reminders; after missing two days they don't want to look at it again |
| IG hashtag check-ins (#dayX) | Strong sense of social approval | The shame after a break is actually the reason they leave |
| Friends' LINE group | External accountability is most effective | Depends on others; they tend to stop when friends stop |
| **Motifit** | Clean interface, low download barrier | No reason to come back after a streak breaks; progress visualization is too weak |

**The real competition is not Garmin, but "giving up on the goal" itself.**

---

### Step 5: Forces of Progress Analysis

```
PUSH（推離現況）
- 三個月前的自己又沒做到，失望感累積
- 朋友開始討論體態改變，有比較壓力

PULL（吸引新方案）
- 看到 Motifit 廣告：「21 天打卡挑戰，找回運動習慣」
- 介面簡潔，看起來不像在被要求做功課

ANXIETY（對新方案的焦慮）
- 「我怕我又半途而廢，到時候更丟臉」
- 「我不知道我能做多少，怕設定目標太高」

HABIT（現有慣性）
- 不運動的生活已是預設值
- 偶爾用 LINE 群打卡就覺得「有做到了」
```

**Switching formula check:**
PUSH + PULL > ANXIETY + HABIT → the initial download makes sense.
But **after a streak breaks once, ANXIETY rises sharply** ("it's already broken, whatever"), and Motifit has no mechanism to reduce the anxiety of restarting.

---

### Step 6: Unmet Needs

1. **No restart mechanism**: After a streak breaks there is no "forgiveness button" or "flexible recovery," so users abandon the app instead of restarting.
2. **Insufficient emotional confirmation of "I really did it"**: After a check-in there is only a small animation, with no accumulated sense of self-identity (such as "you've stuck with it longer than 84% of beginners").
3. **Goal-setting barrier is too high**: Beginners don't know what a "reasonable amount of exercise" is, so they tend to set goals too high and fail quickly.

---

## Result

### JTBD Analysis Report

```markdown
# JTBD Analysis: Motifit 健身追蹤 App

## The Job
When 我剛立下運動目標卻對自己沒信心，
I want to 看見我真的在持續行動的具體證據，
so I can 相信這次我是認真的，不是又在騙自己。

## Three Dimensions
- Functional: 建立連續打卡紀錄、視覺化進步曲線、自動生成週報
- Emotional: 感覺「我是有自律能力的人」；消除反覆失敗帶來的自我懷疑
- Social: 在朋友面前展現持之以恆的形象（次要）

## Current Hires (Competition)
| Solution | What Job It Does | Where It Falls Short |
|----------|-----------------|---------------------|
| Apple Fitness+ | 全功能數據追蹤 | 對初學者形成「我達不到標準」的挫敗感 |
| 紙本日記 | 手寫帶來儀式感與真實感 | 中斷兩天即放棄，無提醒機制 |
| IG 打卡 (#dayX) | 社交認可感 | 中斷後的羞恥感成為不回來的原因 |
| 放棄目標本身 | 消除焦慮的捷徑 | ← 這是 Motifit 最大的隱形競爭者 |

## Forces of Progress
- Push: 反覆失敗的失望感；朋友體態改變帶來的比較壓力
- Pull: Motifit 的低門檻介面；「21 天挑戰」的具體承諾
- Anxiety: 怕再次半途而廢；不知道合理目標怎麼設定
- Habit: 不運動是預設狀態；LINE 群偶爾打卡已足夠（低標）

## Unmet Needs & Opportunities
1. Streak 斷掉後無重啟路徑 → 設計「補救日」機制（每月 2 次免罰）
2. 完成感太弱，自我認同未建立 → 加入累積身份標籤系統（「你已是 21 天以上的運動者」）
3. 初學者目標設定失敗率高 → 新手引導推薦「保底目標」（每週 2 次，每次 15 分鐘）
```

### Recommendation for Vera

**Don't run a feature sprint**, or at least not a sprint in the "more features" direction.

The root cause of churn is that Motifit does not help users restart **after their first failure**, so the zero-cost option of "giving up on the goal" wins.

Priority order:
1. **P0 (this quarter)**: Design the streak restart flow + recovery-day mechanism
2. **P1 (this quarter)**: Add "baseline goal" recommendations to beginner onboarding
3. **P2 (next quarter)**: Cumulative identity system (not numbers, but labels and titles)
4. **P3 (to be evaluated)**: Social features, built only after P0–P2 are validated, to avoid amplifying the shame of users who have failed
