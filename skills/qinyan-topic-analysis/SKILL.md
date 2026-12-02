---
name: qinyan-topic-analysis
description: Runs large literature searches through the Qinyan Academic OpenAPI and proposes three to five research topics, each with research value, content outline, difficulties and supporting references. Use when the user asks 'help me pick a thesis topic', 'suggest research directions for LLMs in education', or 'analyze topics in this field'.
license: MIT
---

## When to use

- Choosing a thesis or grant topic in an unfamiliar research field
- Finding research gaps and trends across recent literature
- Getting a shortlist of topics with references for an advisor meeting

# Qinyan Academic (沁言学术) - AI Topic Analysis

## Overview

This skill uses the Qinyan Academic OpenAPI to run large-scale searches for relevant literature and combines them with AI analysis to give researchers systematic topic suggestions. The analysis covers research direction, research value, research content overview, analysis of research difficulties, and recommended related literature.

**Academic integrity statement:** All topic suggestions are based on literature that was actually retrieved. No literature or research trends are fabricated. The suggestions are for reference only; the final topic decision should take into account your advisor's opinion and your own research interests.

## Prerequisites

Before use, make sure that:
1. The `QINYAN_API_KEY` environment variable is set (apply for a key at https://platform.qinyanai.com/)
2. `curl` and `python3` are available in the environment

```bash
export QINYAN_API_KEY="your-api-key-here"
```

## Workflow

### Step 1: Run a Large-Scale Search for Relevant Literature

Based on the research field/direction the user provides, use `scripts/search.sh` to retrieve a large volume of literature from multiple databases.

**Search strategy:**
- Chinese-language fields: prefer Wanfang (万方) + Google Scholar
- English-language fields: prefer Google Scholar + ArXiv/PubMed
- Medicine: PubMed must be searched (Chinese queries must be translated into English)
- Science, engineering and computer science: ArXiv must be searched (Chinese queries must be translated into English)
- Retrieve at least 50-100 papers from each relevant database to ensure adequate coverage

```bash
# Search examples
bash scripts/search.sh google '{"query": "large language models education", "max_results": 20, "date_from": "2022"}'
bash scripts/search.sh arxiv '{"query": "large language models education", "max_results": 50, "date_from": "2022"}'
bash scripts/search.sh wanfang '{"query": "大语言模型 教育应用", "max_results": 50, "date_from": "2022"}'
```

**The search script parameter format is the same as in the literature search skill:**

| Data source | Command | Notes |
|--------|------|----------|
| Google Scholar | `bash scripts/search.sh google '<json>'` | Up to 20 results per call |
| Wanfang (万方) | `bash scripts/search.sh wanfang '<json>'` | Supports Chinese, 1-100 results |
| PubMed | `bash scripts/search.sh pubmed '<json>'` | English only, 1-200 results |
| ArXiv | `bash scripts/search.sh arxiv '<json>'` | English only, 1-100 results |

### Step 2: Literature Analysis and Topic Generation

Based on the large body of retrieved literature, analyze the state of the research, hot trends and research gaps, and generate topic suggestions.

### Step 3: Output Structured Topic Suggestions

## Output Format

For each recommended topic, output it in the following structure:

### Topic Suggestion Template

```
## 选题方向 [序号]：[选题名称]

### 选题方向
[具体的研究方向和切入点描述]

### 研究价值
[该选题的理论价值和实践意义，为什么值得研究]

### 研究内容概述
[该选题需要研究的主要内容、技术路线或方法框架]

### 研究难点分析
[该选题可能面临的主要技术难点、数据获取困难、方法挑战等]

### 相关文献
[列出5-10篇与该选题最相关的文献，标注来源]
- [1] 作者. 标题. 期刊/会议, 年份. DOI/URL
- [2] ...
```

## Analysis Requirements

1. **Number of topics**: Based on how broadly the literature covers the field, recommend 3-5 distinct topic directions
2. **Topic quality**:
   - Avoid topics that are too broad (such as "deep learning research")
   - Avoid topics that are too narrow (such as "improving a certain metric on a specific dataset")
   - Topics should be innovative and fill gaps in existing research
   - Topics should be feasible, completable within a reasonable time and with reasonable resources
3. **Literature support**: The related literature for each topic must come from actual search results and must not be fabricated
4. **Trend analysis**: Combine the publication-date distribution of the literature to analyze research trends
5. **Differentiation**: Different topics should differ clearly from one another and cover different research perspectives

## Example Workflow

```
用户: 我是计算机专业硕士研究生，想研究大语言模型在教育领域的应用，帮我分析选题

步骤1: 检索文献
- ArXiv: "large language models education" (50条)
- Google Scholar: "LLM education application" (20条)
- 万方: "大语言模型 教育" (50条)

步骤2: 分析文献趋势和研究空白

步骤3: 输出3-5个差异化选题建议，每个包含完整的五要素分析
```

Skipped: I left the template and example-workflow code blocks in Chinese, since the template headings are output strings the skill emits. I did not translate them to avoid changing what the skill outputs.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [LeonChaoX/qinyan-academic-skills](https://github.com/LeonChaoX/qinyan-academic-skills) (commit `df5a498a81e0`), licensed under **MIT**. The original licence text is in `LICENSES/LeonChaoX__qinyan-academic-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
