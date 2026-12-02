---
name: qinyan-paper-search
description: Searches Google Scholar, Wanfang, PubMed and ArXiv through the Qinyan Academic OpenAPI, choosing sources by query language and subject, and returns titles, authors, years, DOIs and PDF links. Use when the user asks 'find papers on this topic', 'search Wanfang for Chinese studies', or 'look up recent arXiv papers on transformers'.
license: MIT
---

## When to use

- Finding papers on a topic across Google Scholar, Wanfang, PubMed or ArXiv
- Searching Chinese-language literature through Wanfang
- Retrieving recent preprints from ArXiv or PubMed with date filters

# Qinyan Academic - Literature Search

## Overview

This skill uses the Qinyan Academic OpenAPI to search literature across four major academic databases: Google Scholar, Wanfang (万方), PubMed, and ArXiv. It selects the best search strategy based on the language of the user's query and its subject area.

**Academic integrity statement:** All search results come from real academic databases. Never fabricate or guess literature information. If the search results are incomplete, tell the user so honestly.

## Prerequisites

Before use, make sure that:
1. The `QINYAN_API_KEY` environment variable is set (apply for a key at https://platform.qinyanai.com/)
2. `curl` and `python3` are available in the environment

```bash
export QINYAN_API_KEY="your-api-key-here"
```

## Smart Search Strategy

After receiving a user's search request, choose data sources according to the following strategy:

### Language Strategy
- **Chinese queries**: Use **Wanfang** first; Google Scholar can be searched at the same time
- **English queries**: Use **Google Scholar** first; other English-language databases can be searched at the same time

### Subject Strategy
- **Medicine / biomedicine / life sciences**: Use **PubMed** first (it does not support Chinese queries, so translate the query into English)
- **Computer science / science and engineering / mathematics / physics**: Use **ArXiv** first (it does not support Chinese queries, so translate the query into English)
- **Social sciences / humanities / general topics**: Use **Google Scholar** or **Wanfang** first

### Important Reminders
- **PubMed and ArXiv do not support Chinese queries**: If the user gives Chinese keywords and the search needs to cover either of these databases, first translate the query into accurate English academic terms, then run the search
- You can search several databases at once to get more complete results
- Tell the user which databases were actually used for the search

## Usage

Call the API through the `scripts/search.sh` script, specifying the data source and the search parameters:

```bash
bash scripts/search.sh <source> '<json_payload>'
```

Where `<source>` is one of: `google` | `wanfang` | `pubmed` | `arxiv`

### Parameters for Each Database

#### Google Scholar
```bash
bash scripts/search.sh google '{"query": "deep learning", "max_results": 20, "offset": 0, "date_from": "2020", "date_to": "2025", "author": "Hinton", "journal": "Nature", "language": "english"}'
```
| Parameter | Type | Required | Description |
|------|------|------|------|
| query | string | Yes | Search keywords; Boolean expressions supported (1-300 characters) |
| max_results | int | No (default 20) | Number of results to return, maximum 20 |
| offset | int | No (default 0) | Pagination offset |
| date_from | string | No | Start year, e.g. "2020" |
| date_to | string | No | End year, e.g. "2025" |
| author | string | No | Filter by author |
| journal | string | No | Filter by journal |
| language | string | No | "english" or "中文" (Chinese); leave empty for no restriction |

#### Wanfang (万方)
```bash
bash scripts/search.sh wanfang '{"query": "人工智能 教育", "max_results": 50, "date_from": "2020", "date_to": "2025"}'
```
| Parameter | Type | Required | Description |
|------|------|------|------|
| query | string | Yes | Search keywords; Chinese and English supported (1-300 characters) |
| max_results | int | No (default 50) | Number of results to return, 1-100 |
| date_from | string | No | Start year |
| date_to | string | No | End year |

#### PubMed
```bash
bash scripts/search.sh pubmed '{"query": "cancer immunotherapy", "max_results": 50, "offset": 0, "date_from": "2020", "date_to": "2025"}'
```
| Parameter | Type | Required | Description |
|------|------|------|------|
| query | string | Yes | Search keywords; PubMed query syntax supported (1-300 characters, English only) |
| max_results | int | No (default 50) | Number of results to return, 1-200 |
| offset | int | No (default 0) | Pagination offset |
| date_from | string | No | Start date, "YYYY" or "YYYYMMDD" |
| date_to | string | No | End date, "YYYY" or "YYYYMMDD" |

#### ArXiv
```bash
bash scripts/search.sh arxiv '{"query": "transformer attention", "max_results": 50, "offset": 0, "date_from": "2020", "date_to": "2025", "author": "Vaswani"}'
```
| Parameter | Type | Required | Description |
|------|------|------|------|
| query | string | Yes | Search keywords; ArXiv query syntax supported (1-300 characters, English only) |
| max_results | int | No (default 50) | Number of results to return, 1-100 |
| offset | int | No (default 0) | Pagination offset |
| date_from | string | No | Start date |
| date_to | string | No | End date |
| author | string | No | Filter by author |

## Output Format

Present the search results to the user in a structured way:

1. **Explain the search strategy**: Tell the user which databases were chosen and why
2. **Result list**: Each item includes:
   - Title (in bold)
   - Author list
   - Publication year / journal or source
   - Abstract (truncated as appropriate)
   - DOI link (if available)
   - PDF link (if available)
   - Data source label
3. **Result statistics**: The total number of results found

## Example Workflows

### User enters a Chinese query
```
用户: 帮我检索关于"深度学习在医学影像中的应用"的文献
```
(In English: "Help me search for literature on 'applications of deep learning in medical imaging'")
1. Identify it as a Chinese query in the medical field
2. Translate the query into English: "deep learning medical imaging applications"
3. Search **Wanfang** (Chinese literature) and **PubMed** (English medical literature) first
4. Combine the results and return them to the user

### User enters an English query
```
用户: Search papers about "large language models for code generation"
```
1. Identify it as an English query in the computer science field
2. Search **Google Scholar** and **ArXiv** first
3. Combine the results and return them to the user

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [LeonChaoX/qinyan-academic-skills](https://github.com/LeonChaoX/qinyan-academic-skills) (commit `df5a498a81e0`), licensed under **MIT**. The original licence text is in `LICENSES/LeonChaoX__qinyan-academic-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
