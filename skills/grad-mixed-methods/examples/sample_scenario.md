# Example: EdTech Platform Course Completion Rate Study

## Scenario

**Company**: Learnify, a B2C online learning platform in Taiwan focused on workplace skills courses (data analysis, UI/UX, programming).

**Background**: The product team found that the overall course completion rate in Q3 2025 was only 23%, far below the industry benchmark of 40%. The marketing director asked for the causes to be identified and the rate raised to 35%. Researcher Wang Fang already has quantitative data (learning behavior logs, completion rates, a survey with N=1,240), but her regression model explains only 31% of the variance (R² = 0.31), and the cause of the remaining variance is unclear.

**User question**:
> "I ran a logistic regression and found that video length and login frequency predict completion, but the model's explanatory power is insufficient and I don't know what the real barriers are. Should I add interviews? Would that count as mixed methods?"

---

## Analysis

### Step 1: Choose the Design Type

Wang Fang's situation fits the **Explanatory Sequential design**:

- The QUANT phase is already complete (logistic regression, N=1,240)
- The QUANT results are statistically significant, but explanatory power is insufficient (R² = 0.31 → 69% of the variance is unexplained)
- A qual phase is needed to **explain** "why" factors beyond video length and login frequency affect completion

```
設計結構：QUANT → qual（大寫為主導 strand）
目的：用質性訪談解釋量化模型無法捕捉的機制
```

> ⚠️ Note: Explanatory sequential design requires the QUANT phase to be fully finished before the qual phase is designed. Wang Fang's situation fits perfectly: her regression is done, and she is only now planning the interviews.

---

### Step 2: Confirm the Quantitative Strand Results

| Variable | OR | 95% CI | p |
|------|-----|--------|---|
| Video length > 15 minutes | 0.54 | [0.44, 0.66] | < .001 |
| Weekly login frequency | 1.38 | [1.22, 1.56] | < .001 |
| Course price tier (high price) | 1.12 | [0.95, 1.32] | .18 |
| Completion certificate (yes/no) | 1.09 | [0.91, 1.30] | .34 |

**Key quantitative finding**: Video length and login frequency are significant, but R² = 0.31. In addition, "people who wanted to finish" and "people who gave up" show no difference in self-reported motivation scores on the survey (t = 1.2, p = .23), which means motivation is not a dimension the quantitative survey can capture.

**QUANT drives qual sampling**: From N=1,240, select:
- Group A (N=15): high login frequency but did not complete (anomaly group)
- Group B (N=15): low login frequency but completed (positive deviant group)
- Rationale: The behavior of these two groups runs opposite to the model's predictions, so interviews are most likely to reveal the mechanisms behind the unexplained variance in R²

---

### Step 3: Design and Execute the Qualitative Strand

**Method**: Semi-structured in-depth interviews, 45-60 minutes each (Zoom), in Traditional Chinese.

**Sampling logic**: Purposive sampling + information richness. 15 people in each group, continuing until theoretical saturation (no new themes emerged after the 11th participant).

**Key interview themes** (derived from the QUANT results):
1. "Do you remember the circumstances the last time you logged into a course?" (explores the context behind login frequency)
2. "When you come across a video longer than 15 minutes, how do you decide whether to keep watching?" (explores the mechanism behind abandoning long videos)
3. "Does completing this course have concrete meaning for your work or life?" (explores the texture of motivation)

**Analysis**: Thematic Analysis (Braun & Clarke's six steps), coded independently by two researchers, Cohen's κ = 0.78 (acceptable reliability).

**Main themes**:
1. **Lack of micro-accountability**: Learners are used to environments where "someone is waiting for them," and online courses lack an external accountability structure
2. **Time lag in workplace application**: They learned something but "can't use it at work for now," so they set it aside and forget to come back
3. **Misjudged cognitive cost of long videos**: A 15-minute video is actually perceived as "a block of time requiring 30 minutes of focus"

---

### Step 4: Integration (Joint Display)

| Quantitative Finding | Qualitative Finding | Meta-Inference |
|---------|---------|---------------|
| Video > 15 minutes → OR 0.54, completion rate halved | Learners treat long videos as tasks requiring a full block of time, which they can't reserve on weekdays → they shelve them | The key barrier is **cognitive scheduling cost**, not content difficulty; splitting course units into 8-12 minutes can lower the threshold |
| High weekly login frequency but no completion (anomaly group) | They log in often but leave after only 1-2 minutes; they describe a behavior pattern of "dropping in to see if I have time" | Login frequency is an **intent signal**, not a progress signal; "browsing logins" need to be distinguished from "learning logins" |
| Motivation survey scores: no difference between completers and non-completers (p=.23) | All interviewees said "the course is useful," but lacked the external accountability of "someone watching me" | Motivation itself does not predict completion; a **structural accountability mechanism** (study partners, progress reminders) is the decisive mediating variable |

---

### Convergence Assessment

- **Confirmed (convergent)**: The quantitative effect of video length (OR=0.54) is fully supported by the qualitative theme of "cognitive scheduling cost"
- **Complementary**: QUANT cannot capture the accountability mechanism, and qual supplies the complete barrier structure; only the two strands together form a complete picture
- **Divergent**: The quantitative model shows no significant effect for the completion certificate (p=.34), but in the Group B (low-frequency completers) interviews, 8 of 15 people said "this certificate is my material for changing jobs." The divergence arises because the quantitative measure covers the "full sample," while the certificate motivation operates only in a specific subgroup. Resolution: add a moderation analysis in follow-up research (certificate need × career-transition intent)

---

## Result

```markdown
## Mixed Methods Analysis: Learnify 課程完成率研究

### Design
- Type: Explanatory Sequential
- Priority: QUANT → qual
- Rationale: 迴歸模型（R²=0.31）解釋力不足，需質性訪談解釋殘餘變異的社會心理機制

### Quantitative Strand
- Method: Logistic regression，學習行為 log + 問卷
- Sample: N=1,240，平台全量 Q3 學習者
- Key findings: 影片長度 > 15 分鐘（OR=0.54）和週登入頻率（OR=1.38）顯著預測完課率；動機問卷無鑑別力

### Qualitative Strand
- Method: 半結構式深度訪談（Zoom）
- Sample: N=30（anomaly group 15 + positive deviant group 15），目的性抽樣至飽和
- Key findings: 三個核心主題——認知排程成本、職場應用時間落差、Micro-accountability 缺失

### Integration (Joint Display)
| Quantitative Finding | Qualitative Finding | Meta-Inference |
|---------------------|--------------------|--------------------|
| 影片 > 15 分鐘 → OR 0.54 | 長影片需要「完整時間塊」，平日無法預留 | 阻礙是排程成本，解法是切短單元（8-12 分鐘） |
| 高登入頻率 anomaly | 登入是「查看意圖」而非學習行為 | 需區分瀏覽 vs 學習登入，重新設計進度指標 |
| 動機問卷無鑑別力（p=.23） | 問責結構缺失是阻礙，非動機不足 | 學習夥伴制度或進度提醒是有效中介干預 |

### Convergence Assessment
- Confirmed: 影片長度效應與排程成本主題完全收斂
- Complementary: QUANT 提供效應量，qual 提供機制說明
- Divergent: 憑證效應在全樣本無顯著，在轉職族群質性顯著——後續需分群分析

### Meta-Inferences
1. 完課率的核心阻礙是**情境性排程成本與問責結構缺失**，而非動機或內容品質——這是任何單一 strand 均無法單獨揭露的結論
2. 平台干預優先序應為：① 切短影片單元 → ② 區分登入類型重設進度算法 → ③ 引入 Micro-accountability 機制（學習夥伴配對或每日提醒），預計可將完課率從 23% 提升至 35% 以上
```

---

Ponytail note: I translated the prose, headings and table cells, but left the Chinese text inside both code fences untouched, because the translation rules say to keep code blocks as they are and only translate comments in code. If you want the Learnify result template in English too, say so and I'll translate those fences. I haven't checked this against any other file in the skill.
