# Example: Onboarding Junior Data Analysts at FinSight Analytics

## Scenario

Maya Chen, head of L&D at FinSight Analytics (a 50-person financial data startup in Taipei (台北)), faces the following problem:

> Every quarter we hire 4–6 fresh graduates as Junior Data Analysts. They all have a statistics background, but in their first month they often get stuck in the gap between "knowing the formulas" and "knowing how to apply them to a real case." Right now we have them read the internal wiki and shadow a senior looking at dashboards, but three months in, the quality of the reports they produce independently is uneven. Please redesign this onboarding.

**Problems with the current approach:**
- Reading the wiki = passive reception; it does not let them construct applied knowledge
- Watching dashboards = no ZPD (Zone of Proximal Development) intervention at all, so juniors can only imitate surface form
- Prior knowledge is never assessed, so everyone is fed the same content

---

## Analysis

### Step 1: Assess Prior Knowledge

The juniors' backgrounds on entry differ significantly:

| Background type | Share | Already knows | Gaps |
|---------|------|------|------|
| Statistics/Math majors | ~50% | Hypothesis testing, regression concepts | Business logic, SQL, stakeholder communication |
| IS/Finance majors (資管/財金系) | ~30% | Basic Excel analysis, finance knowledge | Statistical rigor, Python/SQL |
| Computer Science majors | ~20% | Strong programming ability | Financial domain knowledge, interpreting business questions |

**Prior knowledge trap**: Statistics majors are familiar with p-values, but in the FinSight context their schema is "significant = important," a common misconception. If new knowledge is built on this faulty schema, it will reinforce the false belief that "statistical significance = business significance," so it must be broken directly in the first week.

### Step 2: Design Authentic Tasks

The original wiki + dashboard tasks were **context-free knowledge transmission**. They are redesigned as three authentic scenario tasks, built on FinSight's actual business situations:

1. **Task A (Weeks 1–2)**: Analyze a customer churn dataset with a known answer (de-identified real data), identify which features correlate with churn, and present the findings orally to a "simulated PM."
2. **Task B (Weeks 3–4)**: Take over a SQL query and analysis draft that a Senior left half-finished, find the logic gaps, complete it, and write an executive summary.
3. **Task C (Weeks 5–8)**: Independently take on a mini-project (a small client request pre-scoped by a Senior), owning it end to end from problem definition to report delivery.

Each task is a scaled-down version of real FinSight work, with low cost of failure but high contextual fidelity, which meets the requirements of situated learning.

### Step 3: Scaffold the ZPD

The ZPD starting point differs for each background type, but the scaffolding structure is the same:

**Task A: High Support (model → coach)**
- The Senior demonstrates a complete analysis workflow (thinking aloud, verbalized reasoning)
- The Junior reruns the same data, with the Senior giving prompts on the side but not the answer
- A 10-minute daily check-in: "Where are you stuck right now? What is your hypothesis?"

**Task B: Medium Support (coach → hints)**
- The Junior receives an incomplete artifact and must diagnose the gaps on their own
- The Senior does one code review a week (asking questions only, not making direct edits)
- Peer pairing (two juniors review each other's SQL and pose questions to each other)

**Task C: Low Support (hints → fading)**
- The Junior schedules their own work; the Senior steps in only when the Junior asks for help
- Fading mechanism: in Week 5 they may ask any question; in Week 6 they may only ask "I've already tried X and Y, what other directions are there?"; in Weeks 7–8 the Senior plays the client and gives no more technical hints

**ZPD monitoring indicators**: If a junior makes no progress on Task A for more than 2 hours, escalate support immediately (a warning sign of the frustration zone); if a junior completes Task A without any hints, skip them straight to the second week of Task B (a warning sign of the boredom zone).

### Step 4: Enable Social Construction

Two social construction structures are added:

- **Weekly Sense-Making Circle (30 minutes every Friday)**: All juniors take turns sharing "I used to think X, but it's actually Y" for the week. This forces schema conflicts into words, turning individual cognitive conflict into collective negotiation.
- **Cross-background Pairing**: Statistics + CS majors are paired (complementary prior knowledge), and Finance + Statistics majors are paired (the tension between business sense and rigor).

---

## Result

```markdown
# Constructivist Learning Design: FinSight Junior DA Onboarding (8-Week)

## Learner Analysis
- Prior knowledge: 統計/程式/財金背景各異；共同缺口為業務情境判斷與 stakeholder 溝通
- Developmental level: 可在指導下執行單步分析，無法獨立完成端到端 analytical workflow
- ZPD target: 在低強度提示下，獨立定義問題、執行分析、交付 executive-level 報告

## Learning Environment
- Authentic task: 去識別化真實客戶數據 + 真實 client request（mini-project）
- Social interaction: Cross-background peer pairing + Weekly Sense-Making Circle
- Multiple perspectives: PM 視角（Task A oral report）、Senior 視角（Task B code review）、Client 視角（Task C 角色扮演）

## Scaffolding Plan
| Phase | Support Level | Activities | Fading Strategy |
|-------|-------------|------------|-----------------|
| Week 1–2 | High | Senior 示範 + 每日 10-min check-in + junior 重跑相同數據 | Senior 從「示範」轉「只問問題」 |
| Week 3–4 | Medium | 接手不完整 artifact + peer code review + 每週 1 次 senior Q&A | Senior 從「每週」改「每兩週」介入 |
| Week 5–8 | Low | 獨立 mini-project；第 7–8 週 senior 扮演 client，不給技術提示 | Junior 主動求助才介入；介入只問方向不給答案 |

## Assessment
- Process assessment: Weekly Sense-Making Circle 記錄（schema 衝突次數、解決品質）；Senior 在 code review 中追蹤「問問題品質」進步曲線
- Authentic assessment: Task C 最終報告由真實 PM 評分（不知道是 onboarding 作業），標準與正式 client deliverable 相同
```

**Expected improvement**: The root cause of the uneven quality three months in was "no ZPD intervention + no opportunity for schema conflict." The core changes in this design:
1. Each junior's scaffolding intensity is adjusted dynamically according to their ZPD (not one-size-fits-all)
2. Faulty prior knowledge (such as "statistical significance = business significance") is directly challenged by the PM role in the Task A oral report, forcing restructuring
3. The independent deliverable at the end of Week 8 is itself the proof that fading is complete
