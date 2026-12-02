# NSFC Proposal · Literature Search Strategy

When writing a National Natural Science Foundation of China (NSFC) proposal, literature search runs through three modules: "Rationale (立项依据) → Research Content (Methods) → Research Foundation (Comparison with Prior Work)". This guide gives the search paths the Agent should use first, and the data sources to choose for each division's field.

---

## 1. Use the Qinyan Academic unified search interface first

If the runtime environment has this repository's `qinyan-paper-search` Skill installed and `QINYAN_API_KEY` configured:

```bash
# Google Scholar（综合）
bash ~/.claude/skills/qinyan-paper-search/scripts/search.sh google \
  '{"query": "your topic", "max_results": 20, "date_from": "2020"}'

# PubMed（生物医学，仅英文）
bash ~/.claude/skills/qinyan-paper-search/scripts/search.sh pubmed \
  '{"query": "your topic", "max_results": 50, "date_from": "2020"}'

# ArXiv（理工 / CS / 数学物理，仅英文）
bash ~/.claude/skills/qinyan-paper-search/scripts/search.sh arxiv \
  '{"query": "your topic", "max_results": 50}'

# 万方（中文文献）
bash ~/.claude/skills/qinyan-paper-search/scripts/search.sh wanfang \
  '{"query": "你的关键词", "max_results": 50}'
```

> The install directory differs slightly across tools: Cursor uses `~/.cursor/skills/`, Codex uses `~/.codex/skills/`, and so on.

---

## 2. Choose search databases by division

NSFC has 9 science divisions, and each division has a different literature coverage priority:

| Science Division | First Priority | Second Priority | Third Priority | Notes |
|---|---|---|---|---|
| Mathematical and Physical Sciences | ArXiv | Google Scholar | INSPIRE-HEP | For mathematics, prefer MathSciNet |
| Chemical Sciences | Web of Science | SciFinder / Reaxys | ACS / RSC journal sites | Use SciFinder for reaction/compound searches |
| Life Sciences | PubMed | Web of Science | bioRxiv | PubMed queries must be in English |
| Earth Sciences | Web of Science | GeoRef | ArXiv (astro-ph) | For atmosphere and ocean topics, add NOAA |
| Engineering and Materials | Web of Science | IEEE Xplore | Engineering Village | Includes the materials database MaterialsProject |
| Information Sciences | ArXiv | DBLP | ACM/IEEE Digital Library | For top CS conference papers, prefer ArXiv preprints |
| Management Sciences | Web of Science | EconLit | Google Scholar | Mainly SSCI journals |
| Medical Sciences | PubMed | Embase | Cochrane Library | For clinical evidence, prefer Cochrane |
| Interdisciplinary Sciences | OpenAlex | Google Scholar | Discipline-specific databases | OpenAlex provides cross-disciplinary citation networks |

---

## 3. Search query templates

### 3.1 Rationale — finding research gaps

Goal: cover representative reviews and controversial conclusions from the past 5 years in the field, and pinpoint "the core contradiction or blind spot in existing research".

Template:

```
TS = ("核心研究对象") AND ("核心方法/机制") AND (review OR meta-analysis OR perspective)
TIME-SPAN: last 5 years
SORT: citations / year
```

Example (topological phase transitions in iron-based superconductors):
- Google Scholar / Web of Science:
  `"iron-based superconductor" AND ("topological phase transition" OR "spin-orbit coupling") AND review 2020..2025`
- ArXiv: `cat:cond-mat.supr-con AND ti:topological AND ti:iron`

### 3.2 Research Content — finding methods / technical routes

Goal: find the foundational papers for the intended methods, plus method improvements from the past 3 years.

Template:

```
TS = ("拟采用方法的精确技术名") AND ("应用对象")
FILTER: methods papers, protocol papers
```

### 3.3 Research Foundation — benchmarking against the applicant's own work

Goal: when writing "the applicant's prior work", find 2–3 highly cited papers in the same field as benchmarks, to argue that "the applicant's work is at the frontier of this field".

Template:

```
TS = ("本人代表作的核心议题") AND PY=最近5年
SORT: citations desc
```

---

## 4. Key points for writing the literature review (combined with search results)

When writing the review section, the Agent should:

1. **Narrow the focus layer by layer, from "macro background → meso research landscape → micro research gaps"**, citing 2–4 representative papers at each layer.
2. **Do not just pile up others' work.** Every paragraph needs commentary: use "However…" and "Existing research has yet to…" to reveal the research gap.
3. **Give domestic research its own paragraph**: review the past 5 years of results from domestic teams in the same field, and point out how this study differs from them (to avoid any suspicion of duplicate funding).
4. **Citation format**: APA `(Smith, 2023)` or numbered citations `[12]`, used consistently throughout.
5. **Figures and tables must cite their sources** and comply with copyright.

---

## 5. Compliance statement for AI-assisted search

Under NSFC's 2026 rules:
- ✅ **Allowed**: using AI to assist in searching for research developments and organizing references, but **all information must be verified manually** for authenticity
- ❌ **Prohibited**: using AI to directly generate proposal content; using AI-generated content that has not been verified
- ⚠️ **Required**: AI use must be fully and truthfully declared, and the relevant content must be labeled as required by national regulations

After helping with a search, the Agent should append to the end of the deliverable a suggested statement for the applicant to add, for example:

> During the literature search stage of this proposal, an AI assistant ([tool name/version]) was used to help screen and categorize relevant literature from the past 5 years. All specific viewpoints, data and conclusions cited were adopted only after the applicant personally verified the original texts. The body of the proposal was written independently by the applicant.
