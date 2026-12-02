---
name: qinyan-citation
description: Retrieves literature metadata through the Qinyan Academic OpenAPI and formats references in GB/T 7714, IEEE, APA, MLA, Chicago or Harvard style, leaving unavailable fields as ellipses instead of inventing them. Use when the user asks 'format this reference in GB/T 7714', 'generate an APA citation for this paper', or 'give me the IEEE reference'.
license: MIT
---

## When to use

- Formatting references in GB/T 7714, APA, IEEE or another citation style
- Building a bibliography from a paper title or author name
- Checking that fields such as volume and pages were retrieved, not guessed

# Qinyan Academic (沁言学术) - Literature Citation

## Overview

This skill retrieves literature metadata through the Qinyan Academic (沁言学术) OpenAPI and generates properly formatted reference citations in the standard format the user specifies. It supports mainstream citation formats including GB/T 7714, IEEE, APA, MLA, Chicago and Harvard.

**Academic integrity statement (extremely important):**
- All citation information must come from literature metadata that was actually retrieved
- **Never fabricate or guess any citation information** (including volume, issue, page numbers, DOI, etc.)
- If a field is missing from the search results (such as volume, issue or page numbers), **you must mark it with an ellipsis (...) or [missing]**, and never invent it
- Advise the user to verify the completeness and accuracy of the citation information

## Prerequisites

Before use, make sure that:
1. The `QINYAN_API_KEY` environment variable is set (apply at https://platform.qinyanai.com/)
2. `curl` and `python3` are available in the environment

```bash
export QINYAN_API_KEY="your-api-key-here"
```

## Workflow

### Step 1: Search the literature

Based on the information the user provides (paper title, author, keywords, etc.), use `scripts/search.sh` to search the literature and obtain complete metadata.

```bash
bash scripts/search.sh <source> '<json_payload>'
```

Data source selection strategy:
- Chinese literature: prefer **Wanfang (万方) (wanfang)**
- English literature: prefer **Google Scholar (google)**
- Medical literature: prefer **PubMed (pubmed)** (the query must be in English)
- Computer science / science and engineering: prefer **ArXiv (arxiv)** (the query must be in English)

Parameters for each data source:

| Data source | Command | Core parameters |
|--------|------|----------|
| Google Scholar | `bash scripts/search.sh google '<json>'` | query, max_results(≤20), author, journal |
| Wanfang (万方) | `bash scripts/search.sh wanfang '<json>'` | query, max_results(≤100) |
| PubMed | `bash scripts/search.sh pubmed '<json>'` | query(English), max_results(≤200) |
| ArXiv | `bash scripts/search.sh arxiv '<json>'` | query(English), max_results(≤100), author |

### Step 2: Extract metadata

Extract the metadata fields needed for the citation from the search results:
- Authors (authors)
- Title (title)
- Journal / conference name (journal/venue)
- Publication year (year)
- Volume (volume)
- Issue (issue/number)
- Pages (pages)
- DOI
- URL
- Publisher (publisher)

### Step 3: Generate the standard citation format

Generate the citation in the format standard the user specifies. **Missing fields must remain marked as missing and must not be fabricated.**

## Supported citation formats

### 1. GB/T 7714 (Chinese national standard)

Suitable for Chinese academic papers and dissertations.

**Journal article format:**
```
[序号] 作者1, 作者2, 作者3, 等. 论文标题[J]. 期刊名, 年份, 卷(期): 起始页-终止页.
```
Example:
```
[1] 张三, 李四, 王五. 深度学习在医学影像中的应用研究[J]. 计算机学报, 2023, 46(3): 512-528.
```
Example with missing information:
```
[1] 张三, 李四. 深度学习在医学影像中的应用研究[J]. 计算机学报, 2023, ...: ...
```

**Conference paper format:**
```
[序号] 作者. 论文标题[C]//会议名称. 出版地: 出版者, 年份: 起始页-终止页.
```

**Dissertation format:**
```
[序号] 作者. 论文标题[D]. 学校所在地: 学校名称, 年份.
```

**Electronic document format:**
```
[序号] 作者. 标题[EB/OL]. (发表日期)[引用日期]. URL.
```

### 2. IEEE

Suitable for electrical engineering and computer science.

```
[序号] 作者缩写, "论文标题," 期刊名(斜体), vol. 卷号, no. 期号, pp. 起始页–终止页, 月份 年份, doi: DOI.
```
Example:
```
[1] A. Vaswani et al., "Attention is all you need," in Proc. Advances in Neural Information Processing Systems (NeurIPS), 2017, pp. 5998–6008.
```
Example with missing information:
```
[1] A. Vaswani et al., "Attention is all you need," in Proc. NeurIPS, 2017, pp. ...
```

### 3. APA (7th edition)

Suitable for social sciences, psychology and education.

```
作者1, A. B., & 作者2, C. D. (年份). 论文标题. 期刊名(斜体), 卷号(期号), 起始页–终止页. https://doi.org/DOI
```
Example:
```
Devlin, J., Chang, M. W., Lee, K., & Toutanova, K. (2019). BERT: Pre-training of deep bidirectional transformers for language understanding. In Proceedings of NAACL-HLT (pp. 4171–4186).
```

### 4. MLA (9th edition)

Suitable for the humanities and language and literature.

```
作者姓, 名. "论文标题." 期刊名(斜体), vol. 卷号, no. 期号, 年份, pp. 起始页–终止页.
```

### 5. Chicago (notes-bibliography style)

Suitable for history, art and the humanities.

```
作者姓, 名. "论文标题." 期刊名(斜体) 卷号, no. 期号 (年份): 起始页–终止页.
```

### 6. Harvard

Suitable for many disciplines; commonly used in Commonwealth countries.

```
作者姓, 名缩写. (年份) '论文标题', 期刊名(斜体), 卷号(期号), pp. 起始页–终止页. doi: DOI.
```

### 7. Vancouver

Suitable for medicine and biomedicine.

```
作者缩写. 论文标题. 期刊缩写名. 年份;卷号(期号):起始页-终止页.
```

## Rules for handling missing information (extremely important)

When a field needed for the citation is missing from the search results, handle it strictly according to the following rules:

| Missing field | How to handle |
|----------|----------|
| Volume | Keep as `...` or `[卷号缺失]` |
| Issue | Keep as `...` or `[期号缺失]` |
| Pages | Keep as `...` or `[页码缺失]` |
| DOI | Mark as "DOI缺失" or omit the DOI field |
| Publisher | Keep as `...` or `[出版社缺失]` |
| Publication month | May be omitted or marked as missing |

**Example (GB/T 7714, missing volume and pages):**
```
[1] Smith J, Brown A. Application of deep learning in NLP[J]. Nature Machine Intelligence, 2023, ...: ...
```

**Absolutely not allowed:**
- Fabricating volume, issue or page numbers that do not exist
- Guessing DOI numbers
- Inventing publishers or conference names

## Output format

```
## 参考文献（[格式名称] 格式）

[按格式要求列出的参考文献列表]

---

**注意事项：**
- 以下文献的 [具体字段] 信息未能从数据库获取，已用省略号标注，请作者自行补充核实
- 建议通过论文原文或出版商网站核实引用信息的完整性
```

## Example workflow

```
用户: 帮我生成以下论文的GB/T 7714格式引用：Attention Is All You Need

步骤1: 检索文献
bash scripts/search.sh google '{"query": "Attention Is All You Need Vaswani", "max_results": 5}'

步骤2: 从结果中提取元数据
- 标题: Attention Is All You Need
- 作者: Vaswani A, Shazeer N, Parmar N, 等
- 会议: Advances in Neural Information Processing Systems
- 年份: 2017
- 页码: 5998-6008

步骤3: 生成引用
[1] Vaswani A, Shazeer N, Parmar N, 等. Attention is all you need[C]//Advances in Neural Information Processing Systems. 2017: 5998-6008.
```

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [LeonChaoX/qinyan-academic-skills](https://github.com/LeonChaoX/qinyan-academic-skills) (commit `df5a498a81e0`), licensed under **MIT**. The original licence text is in `LICENSES/LeonChaoX__qinyan-academic-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
