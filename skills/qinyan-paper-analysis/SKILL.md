---
name: qinyan-paper-analysis
description: Analyzes one academic paper through the Qinyan Academic OpenAPI and reports its research objectives, methodology, main findings and limitations, working from the PDF, source page or abstract. Use when the user asks 'analyze this paper', 'summarize the methods of this DOI', or 'what are the limitations of this study'.
license: MIT
---

## When to use

- Getting a structured summary of one paper's objectives, methods and findings
- Working out a paper's limitations from its full text or abstract
- Analyzing a paper from a DOI, PDF link or pasted abstract

# Qinyan Academic - Paper Analysis

## Overview

This skill uses the paper analysis endpoint of the Qinyan Academic OpenAPI to perform an in-depth analysis and interpretation of a single academic paper. The system retrieves the paper content (via PDF, web page or abstract) and generates a structured research analysis report covering the research objectives, methodology, main findings and research limitations.

**Academic integrity statement:** The analysis is generated from the actual content of the paper and will not fabricate or guess information the paper does not contain. If the full paper content cannot be retrieved, the analysis is limited to the information that is available (such as the abstract), and the user is told clearly about the limits of the analysis.

## Prerequisites

Before use, make sure that:
1. The `QINYAN_API_KEY` environment variable is set (apply for a key at https://platform.qinyanai.com/)
2. `curl` and `python3` are available in the environment

```bash
export QINYAN_API_KEY="your-api-key-here"
```

## API Endpoint

**Endpoint URL:** `https://api.qinyanai.com/v1/paper-search/analyze`

### Request Parameters

| Parameter | Type | Required | Description |
|------|------|------|------|
| title | string | Yes | Paper title (1-1024 characters) |
| authors | string[] | Yes | List of authors |
| abstract | string | No | Paper abstract (up to 10000 characters) |
| doi | string | No | DOI identifier |
| source_url | string | No | URL of the paper page |
| pdf_url | string | No | Direct PDF link (highest priority) |
| language | string | No (default "中文") | Output language: "中文" or "en" |

**Note:** At least one of `abstract`, `source_url` and `pdf_url` must be provided so the system can retrieve the paper content. `pdf_url` has the highest priority and gives the most complete analysis.

## Usage

Call it through the `scripts/analyze.sh` script:

```bash
bash scripts/analyze.sh '<json_payload>'
```

### Examples

Basic analysis (via DOI):
```bash
bash scripts/analyze.sh '{"title": "Attention Is All You Need", "authors": ["Ashish Vaswani", "Noam Shazeer", "Niki Parmar"], "doi": "10.48550/arXiv.1706.03762", "language": "中文"}'
```

Analysis via PDF link:
```bash
bash scripts/analyze.sh '{"title": "BERT: Pre-training of Deep Bidirectional Transformers", "authors": ["Jacob Devlin"], "pdf_url": "https://arxiv.org/pdf/1810.04805.pdf", "language": "中文"}'
```

Analysis via abstract:
```bash
bash scripts/analyze.sh '{"title": "论文标题", "authors": ["作者1", "作者2"], "abstract": "本文提出了...", "language": "中文"}'
```

English output:
```bash
bash scripts/analyze.sh '{"title": "Paper Title", "authors": ["Author1"], "doi": "10.xxxx/xxxxx", "language": "en"}'
```

## Response

The API returns a structured analysis result:

```json
{
  "success": true,
  "message": "Paper analysis completed successfully",
  "paper_title": "论文标题",
  "analysis": {
    "研究目标": "提出一种新的...",
    "方法论": "设计了...",
    "主要发现": "实验结果表明...",
    "研究限制": "本研究主要在...方面存在局限"
  }
}
```

## Output Format

When presenting the analysis results to the user, organize them in the following structure:

1. **Basic paper information**
   - Title, authors, DOI, etc.

2. **Research objectives**
   - The core problem the paper sets out to solve

3. **Methodology**
   - The research methods, technical approach and experimental design used

4. **Main findings**
   - The core results and conclusions

5. **Research limitations**
   - The limitations and shortcomings of the study

## Workflow Suggestions

1. If the user provides only the paper title, first try to retrieve the full information (DOI, abstract, etc.) through a literature search
2. Prefer `pdf_url` (most complete analysis), then `source_url`, and finally `abstract`
3. After the analysis is complete, suggest to the user whether further literature searches or related paper recommendations are needed

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [LeonChaoX/qinyan-academic-skills](https://github.com/LeonChaoX/qinyan-academic-skills) (commit `df5a498a81e0`), licensed under **MIT**. The original licence text is in `LICENSES/LeonChaoX__qinyan-academic-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
