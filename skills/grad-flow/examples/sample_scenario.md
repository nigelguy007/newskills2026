# Example: Student Churn Diagnosis for an Online Coding Platform

## Scenario

CodePath Taiwan is an online platform that offers career-change training for back-end engineers. The product team noticed that the completion rate for the week 3 course ("SQL JOIN and Subqueries" unit) dropped sharply from 78% in week 2 to 41%, and that many students close the page within 15 minutes of starting the practice problems.

The course is designed as follows:

- Each video runs 8–12 minutes, 6 videos in total
- Practice problems: given a realistic e-commerce dataset (5 tables), write 10 SQL queries
- Grading: a teaching assistant replies with grading results within 24 hours of submission
- Goal: students can independently complete multi-table JOINs + aggregate functions

Product owner Angela Chen wants to know: "Why are so many students giving up in week 3? How should we redesign this unit?"

---

## Analysis

### Step 1 — Locate the Skill–Challenge Space

**Skill assessment (at the start of week 3)**

Students have finished basic SELECT, WHERE, and GROUP BY in the first two weeks, but have not yet worked with multi-table relationships. Based on the platform's pre-test data:

| Student group | Self-rated SQL skill (1–10) | Share |
|----------|----------------------|------|
| Beginners (no database background) | 3–4 | 62% |
| Some foundation (have used Excel / simple SELECT) | 5–6 | 31% |
| Already have work experience | 7+ | 7% |

**Challenge assessment (week 3 practice problems)**

The practice problems span 5 tables and require 3–4 levels of nested JOINs, with an industry difficulty of about 6–7 (medium-high).

**Quadrant placement**:

```
高挑戰
    │
焦慮 │ ★ 第三週大多數學員（3–4 技能 vs 6–7 挑戰）
    │
────┼─────────────────
    │
冷漠 │              無聊
    │
   低技能 ──────── 高技能
```

**Conclusion**: 62% of the beginner group sits in the "anxiety" quadrant, with challenge far exceeding perceived skill. This explains why students abandon the practice problems within 15 minutes: it is not boredom, it is learned helplessness.

---

### Step 2 — Assess Flow Preconditions

| Condition | Status | Specific evidence |
|------|------|---------|
| **Clear proximal goals** | ❌ Not met | "Write 10 SQL queries" gives no intermediate milestones; students can't tell what progress lies between problem 1 and problem 10 |
| **Immediate feedback** | ❌ Not met | With 24-hour TA grading, students have no idea after submitting whether their JOIN logic is correct and cannot correct misunderstandings on the spot |
| **Skill–challenge match** | ❌ Not met | Beginner skill score is 3–4 while practice challenge is 6–7; the gap exceeds 2 units, far beyond the width of the flow channel |

All three preconditions are unmet, so flow is structurally impossible.

---

### Step 3 — Identify Flow Blockers

1. **Difficulty cliff (the main one)**: The examples in the videos only cover INNER JOINs across 2 tables, while the practice problems jump straight to 5 tables + LEFT JOIN + subqueries. The difficulty curve rises vertically, and students have no bridge.

2. **Delayed feedback loop**: With 24-hour grading, errors cannot be corrected right away. When students get stuck, they can only guess or give up, rather than adjust their strategy and try again.

3. **Vague goals**: "Write 10 queries" is an end point, not a milestone. Students have no signal telling them "this is how far I've mastered."

4. **Self-consciousness interference**: The platform forum publicly shows each person's submission count. Some students said, "I'm afraid of being seen trying many times without passing," which creates evaluation anxiety and further suppresses attempts.

5. **No mastery visualization**: There are no skill progress indicators such as "You've unlocked: 2-table JOIN," so students can't feel incremental growth.

---

### Step 4 — Design Recommendations

**Core principle**: Split the week 3 unit into three sub-levels with clearly graded skills, so that the challenge of each level falls in the +1 range of current skill, not +3.

**Recommended redesign of the difficulty curve**:

```
技能感知
 7 │                             ●── 關卡 C（5 表 + 子查詢）
 6 │                         ╱
 5 │                 ●── 關卡 B（3 表 + LEFT JOIN）
 4 │             ╱
 3 │     ●── 關卡 A（2 表 INNER JOIN）
 2 │ ╱
 1 └─────────────────────────────────────
   第一週基礎   關卡A   關卡B   關卡C
```

**Specific action items**:

1. **Tiered challenges**: Split the 10 problems into 3 levels: Level A (2 problems, 2-table JOIN) → Level B (4 problems, 3 tables + GROUP BY) → Level C (4 problems, complex subqueries). Each level unlocks only after the previous one is completed.

2. **Instant automated grading**: Introduce a SQL execution sandbox. After submission, show the difference between the query result and the expected output in under 3 seconds, with a guiding hint such as "Your JOIN condition is correct, but the WHERE filter is wrong. Try again?", replacing 24-hour manual grading.

3. **Visible proximal goals**: Show "Concepts tested: INNER JOIN + COUNT" on each problem, and after completion show a green checkmark and "Mastered: multi-table aggregation."

4. **Remove the public submission count**: Make submission counts private in the forum, or show "Class average attempts: 4.2" instead to normalize multiple attempts and lower evaluation anxiety.

5. **Mastery signals**: After each level is completed, generate a personalized "SQL skill map" with unlocked nodes marked, so skill growth becomes visible.

---

## Result

```markdown
## Flow Analysis: CodePath Taiwan — 第三週 SQL 課程

### Current State Diagnosis
- Perceived skill level: Low（62% 學員自評 3–4 / 10）
- Perceived challenge level: High（練習題難度 6–7 / 10）
- Current experience zone: **Anxiety（焦慮）**

### Precondition Check
| Condition | Status | Evidence |
|-----------|--------|----------|
| Clear goals | Unmet | 無中間里程碑；學員不知道階段性目標 |
| Immediate feedback | Unmet | 24 小時批改，錯誤無法即時修正 |
| Skill-challenge match | Unmet | 技能 3–4 vs 挑戰 6–7，差距 > 2 單位 |

### Flow Blockers
- 難度斷層：影片範例（2 表）→ 練習題（5 表）跳躍過大，無橋接設計
- 回饋延遲：24 小時批改使學員卡住後只能放棄
- 目標模糊：缺乏近端里程碑，學員無進度感
- 評估焦慮：公開提交次數引發自我意識干擾

### Design Recommendations
1. **挑戰重分層**：10 題拆為 A/B/C 三關（難度梯度 3→5→7），依序解鎖
2. **即時 SQL 沙箱批改**：< 3 秒回傳差異比對 + 引導提示，取代人工批改
3. **近端目標 + 掌握可視化**：每題標示考點，完成後解鎖「技能地圖」節點
4. **移除公開提交計數**：改為顯示班級匿名平均，降低評估焦慮
```

**Expected impact**: If the skill–challenge gap is narrowed from 3 units to 1 unit, and immediate feedback and proximal goals are put in place, then per Csikszentmihalyi's ESM (Experience Sampling Method) research, flow should occur more often. The completion-rate target can be set to recover from 41% to 65–70% (benchmarked against the week 2 baseline, with allowance for reasonable difficulty attrition).

> **Note**: For the high-challenge Level C, the 7% of students with work experience may feel bored. Consider offering this group optional "advanced challenge problems" (open-ended query optimization) to keep their flow balanced.
