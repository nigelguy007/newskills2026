# Example: Learning Objectives Review for an Online Data Analysis Course

## Scenario

Mei-Ling, a course designer at DataCamp Taiwan, is developing an online course called "Introduction to Business Data Analysis." The target learners are e-commerce practitioners who have basic Excel skills but no statistics background. She has written six learning objectives for the first unit and asks the AI to review whether they reach "higher-order thinking" and to help strengthen them.

**Original learning objectives (Unit 1: Descriptive Statistics):**

1. Remember the definitions of mean, median, and standard deviation
2. Understand when to use the median instead of the mean
3. Use Excel to calculate descriptive statistics for a set of sales data
4. Analyze the differences in sales distribution between two product categories
5. Evaluate which chart best presents quarterly sales trends
6. Build a monthly sales report template that includes descriptive statistics

---

## Analysis

### Step 1: Identify the Knowledge Type

| Objective | Knowledge type | Rationale |
|------|----------|------|
| Objective 1 | **Factual** | Terminology definitions; no need to understand relationships |
| Objective 2 | **Conceptual** | Requires understanding the principles governing when each statistic applies |
| Objective 3 | **Procedural** | Tool operation steps |
| Objective 4 | **Conceptual** | Requires understanding the concept of distribution and comparing them |
| Objective 5 | **Conceptual** | Requires understanding the principles of chart selection |
| Objective 6 | **Procedural** | The process of producing a structured document |

### Step 2 & 3: Cognitive Level Classification and Verb Check

| Objective | Original verb | Cognitive level | Diagnosis |
|------|----------|----------|----------|
| 1 | "Remember" the definitions | **Remember** | Verb and level are consistent, but it is not observable → change to "list" |
| 2 | "Understand" when | **Understand** | ⚠️ "Understand" is not observable → change to "explain" or "give examples of" |
| 3 | "Use Excel to calculate" | **Apply** | Verb and level are consistent, and it is observable ✓ |
| 4 | "Analyze the differences" | **Analyze** | ⚠️ Pseudo-analysis: if learners merely contrast two numbers, this is really Understand. Add a requirement to "identify" the shape of the distribution or "attribute" the causes of the differences |
| 5 | "Evaluate which chart" | **Evaluate** | ⚠️ Insufficient prerequisites: learners have not yet been asked to "analyze" chart characteristics, so the risk of skipping a level is high |
| 6 | "Build a template" | **Create** | The verb is correct, but a "template" is a structured output, so confirm that learners have a sufficient Analyze/Evaluate foundation |

**Iron Law warning: Objective 5 (Evaluate) and Objective 6 (Create) appear in the course sequence before Analyze has taken root, which creates a risk of skipping cognitive levels.**

### Step 3: Revision Recommendations

| Original objective | Revised objective | Explanation of change |
|--------|-----------|----------|
| 1 | **List** the definitions and calculation formulas of the mean, median, and standard deviation | "List" is observable and remains at Remember |
| 2 | **Explain** why the median represents a typical value better than the mean in right-skewed sales data, and **give an example** | Changed from "understand" to two observable verbs, ensuring Understand |
| 3 | Keep unchanged ✓ | |
| 4 | **Compare** the sales distributions of two product categories (central tendency, dispersion), and **infer** possible business reasons for the differences | Adds an attribution requirement, ensuring Analyze rather than Understand |
| 5 | Add a bridging objective: **classify** the use cases of common business chart types (line/bar/scatter) → then keep the "evaluate" objective | Adds an Analyze-level bridge to avoid skipping a level |
| 6 | **Design** a monthly sales report template that includes a written rationale for how the descriptive statistics were chosen | Adds a rationale requirement, so that Create must show traces of Evaluate |

### Step 4: Mapping to Assessment Methods

| Cognitive level | Objective | Suggested assessment |
|----------|------|----------|
| Remember | Objective 1 | Multiple-choice question (identify the correct definition) |
| Understand | Objective 2 | Short-answer question: given a set of order amounts containing outliers, choose a statistic and explain why |
| Apply | Objective 3 | Hands-on task: upload a real sales CSV and submit a screenshot of the Excel output |
| Analyze | Objective 4 | Case question: compare the weekly sales data of "3C accessories" vs. "apparel," identify the distribution differences, and propose hypotheses |
| Evaluate | Objective 5 | Scenario question: given three chart options, explain which best presents the trend and point out the limitations of the other two |
| Create | Objective 6 | Project: using the raw monthly data of a fictional e-commerce store, deliver a complete report template and a document explaining the choice of metrics |

---

## Result

```markdown
# Learning Objectives Analysis: Introduction to Business Data Analysis — Unit 1 (Descriptive Statistics)

## Taxonomy Mapping
| Objective | Cognitive level | Knowledge type | Verb | Assessment method |
|------|---------|---------|------|---------|
| List the definitions of three statistics | Remember | Factual | List | Multiple-choice question |
| Explain the advantage of the median in skewed distributions and give an example | Understand | Conceptual | Explain, give an example | Short-answer question |
| Use Excel to calculate descriptive statistics for sales | Apply | Procedural | Calculate | Hands-on task |
| Compare the distribution differences of two product categories and infer the causes | Analyze | Conceptual | Compare, infer | Case question |
| Evaluate the choice of chart for quarterly trends and explain its limitations | Evaluate | Conceptual | Evaluate, explain | Scenario question |
| Design a monthly report template with a rationale for decisions | Create | Procedural | Design | Project |

## Cognitive Level Distribution
- Lower-order (Remember, Understand, Apply): 3 objectives, 50%
- Higher-order (Analyze, Evaluate, Create): 3 objectives, 50%
- Balance assessment: **Appropriate**. A 50/50 split is reasonable for an introductory course; for an advanced course, the lower-order share could be reduced to 30%

## Alignment Check
- Objectives ↔ Instruction: the instructional content on "classifying chart types" needs to be added (the original syllabus lacks a segment for Analyze-level work on charts)
- Objectives ↔ Assessment: fully aligned ✓ (every level has a corresponding assessment)

## Recommendations
1. **Add instructional content**: Before Objective 5 (Evaluate), add a 15-minute lecture on a "chart selection decision tree," corresponding to the added Analyze bridging objective
2. **Remove pseudo-verbs**: Replace "understand" and "be familiar with" with observable verbs throughout; Mei-Ling can consult the level-by-level verb list in `references/verb-taxonomy.md`
3. **Traces of decision-making in Create**: The grading rubric for Objective 6 should explicitly require learners to "explain the reason for choosing each metric"; otherwise it becomes a fill-in-the-format exercise (still stuck at Apply)
```
