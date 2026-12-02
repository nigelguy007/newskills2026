---
name: nssfc-proposal
description: 'Guides writing National Social Science Fund of China (NSSFC) annual applications for Key (A), General (B), Youth (C) and Western (X) projects: 300-character topic statement, rationale, innovations, budget estimate and anonymized review copy. Use when the user says ''NSSFC application'', ''国社科 申报书'' or ''make the review copy anonymous''.'
license: MIT
---

## When to use

- Writing the 300-character topic statement that opens a social science application
- Anonymizing the review copy (活页) so no author or institution appears
- Checking indirect costs against the 40% cap in the budget estimate

---
name: nssfc-proposal
description: Write annual project applications for the National Social Science Fund of China (NSSFC, 国家社会科学基金), based on the official 2025 template from the National Office for Philosophy and Social Sciences. Covers four project types: Key Project (A), General Project (B), Youth Project (C) and Western Region Project (X). Provides a phased writing workflow with modules for the data sheet, topic statement (300 characters), topic rationale, research content, innovations, research foundation, budget estimate and anonymized review copy (活页). Includes literature search strategies for the social sciences and a quality self-check list. Tool-neutral; works with Claude Code / Cursor / Codex / OpenClaw / Gemini CLI. Trigger terms: 国家社会科学基金, 国社科, 社科基金, NSSFC, philosophy and social sciences, key project, general project, youth project, western region project, social science application, 活页
metadata:
  author: qinyan-academic
  version: "1.0.0"
  category: 04-研究方法与科学思维
  applicable-tools: ["claude-code", "cursor", "codex", "openclaw", "gemini-cli"]
license: MIT
---

# Writing National Social Science Fund of China (NSSFC) Project Applications

## Overview

This Skill guides an AI Agent in helping users write **annual project applications for the National Social Science Fund of China (NSSFC)**, based on the official 2025 template from the National Office for Philosophy and Social Sciences. It covers four project types: Key Project (A), General Project (B), Youth Project (C) and Western Region Project (X). Unlike the existing `research-grants` Skill in this repository (for overseas natural science funders such as NSF and NIH) and `nsfc-proposal` (for the National Natural Science Foundation of China), this Skill is designed specifically for **mainland China's philosophy and social science fund**, with particular attention to:

- **The "topic statement" module added in 2025** (≤300 characters, a standalone paragraph, the first thing review experts read)
- **Anonymization requirements for the review copy (活页)** (no author name, institution, journal names of publications, collaborators or other identifying information)
- **Differences in disciplinary review standards** (25 discipline categories, each with different review priorities)
- **The three core review principles: "goal orientation, problem awareness, disciplinary perspective"**

**Academic integrity statement**: The scientific ideas, research approach and innovations in the application must come from the applicant personally. AI may only be used to assist with literature search, structural organization and language polishing, and all facts must be verified by a human.

---

## When to Use This Skill

Trigger this Skill when the user's request involves any of the following:

- Writing, revising or polishing any module of an NSSFC application
- Asking about the application rules, word limits or funding amounts for Key / General / Youth / Western Region Projects
- Checking whether an application meets the 2025 new requirements (300-character topic statement, standalone paragraph)
- Preparing the **review copy (活页)** (strict anonymization required)
- Organizing prior outputs (limited to 5 items, highly relevant to this project)
- Designing the budget estimate (indirect costs ≤40%, labor costs generally ≤30% of direct costs)

---

## Quick Reference: Core Differences Among the Four Project Types

| Dimension | A Key Project | B General Project | C Youth Project | X Western Region Project |
|---|---|---|---|---|
| Applicant eligibility | Associate senior title or above, or a doctoral degree | Associate senior title or above, or a doctoral degree | Under 35 years old | Employed personnel in western provinces/regions |
| Funding | RMB 350,000 | RMB 200,000 | RMB 200,000 | RMB 200,000 |
| Completion time | Basic research 3-5 years; applied research 2-3 years | Same as left | Same as left | Same as left |
| Review focus | Major theoretical and practical problems | Disciplinary frontier and innovativeness | Innovation potential and academic training | Economic and social development of the western region |

> For detailed specifications, see `references/NSSFC_WRITING_SPEC.md`.

---

## Workflow

### Phase 1 · Information Gathering

Collect the following elements through dialogue (or structured questions in tools that support them):

```
【课题名称】：不超过 40 个汉字，不加副标题
【项目类别】：A 重点 / B 一般 / C 青年 / X 西部
【学科分类】：一级学科 + 二级学科（如：社会学 / 社会学理论）
【研究类型】：A 基础研究 / B 应用研究 / C 综合研究
【关键词】：≤3 个，空格分隔
【申请经费】：A=35 万；B/C/X=20 万
【计划完成时间】：基础研究 3-5 年；应用研究 2-3 年
【预期成果形式】：专著 / 论文集 / 论文 / 研究报告
【申请人背景】：职称、研究方向、代表性成果
【课题组成员】：姓名、职称、单位、研究专长
【核心研究问题】：2-3 句话描述
【前期成果】：与本课题相关的已有成果，最多 5 项
【与已有项目关系】：无 / 有（说明联系与区别）
【是否需要活页版】：是 / 否（决定匿名化处理）
```

(English gloss of the fields above: Project title — no more than 40 Chinese characters, no subtitle. Project category — A Key / B General / C Youth / X Western Region. Discipline — first-level plus second-level discipline, e.g. Sociology / Sociological Theory. Research type — A basic research / B applied research / C comprehensive research. Keywords — ≤3, separated by spaces. Funding requested — A = RMB 350,000; B/C/X = RMB 200,000. Planned completion time — basic research 3-5 years; applied research 2-3 years. Expected output form — monograph / essay collection / paper / research report. Applicant background — title, research field, representative outputs. Project team members — name, title, institution, expertise. Core research question — 2-3 sentences. Prior outputs — existing outputs related to this project, at most 5. Relationship to existing projects — none / yes (explain connections and differences). Whether a review copy is needed — yes / no (determines anonymization).)

If the user's information is incomplete, follow up on the fields that most affect the Agent's decisions (**project category, discipline, core research question**); the rest can be filled with the placeholder "please supplement yourself".

### Phase 2 · Literature Search

Following `references/LITERATURE_SEARCH.md`, choose a search strategy by discipline:

- **Preferred**: CNKI (China National Knowledge Infrastructure, 中国知网), Wanfang (万方), VIP (维普) → Chinese core journals / CSSCI source journals
- **International**: JSTOR, SSCI, A&HCI, SAGE, Project MUSE
- **Specialized databases**:
  - Law: PKULaw (北大法宝), Jufaanli (聚法案例), Westlaw, HeinOnline
  - Economics: EconLit, NBER, CEIC
  - History: Chinese Ancient Books Resource Database (中华古籍资源库), Airusheng Database (爱如生数据库), JSTOR
  - Literature: CNKI Ancient Books Database, Chinese Classics Ancient Books Database (中华经典古籍库)
- **If the `qinyan-paper-search` Skill is installed** → use dual sources: `wanfang` (Chinese) and `google` (foreign-language)

**Suggested search orientation by discipline**:

| Discipline | Preferred databases | Notes |
|---|---|---|
| Philosophy / Religious Studies / Chinese Literature | CNKI → ancient books databases → JSTOR | Cover both Chinese and foreign-language sources |
| Economics / Applied Economics | EconLit → CNKI → NBER | Use CEIC/Wind for data sources |
| Law | PKULaw → CNKI → HeinOnline | Use Jufaanli/Westlaw for case searches |
| Sociology / Ethnology | CNKI → Wanfang → SSCI | Fieldwork materials must state how they were obtained |
| Political Science / International Studies | CNKI → SSCI → think tank reports | Use think tanks such as RAND/Brookings |
| Education / Psychology | CNKI → ERIC → APA PsycInfo | For empirical research, prioritize SSCI |
| History / Archaeology | Chinese Ancient Books Resource Database → CNKI → JSTOR | Historical sources must be critically examined for their scholarly lineage (辨章学术) |
| Journalism & Communication / Library & Information Science | CNKI → Communication Abstracts | For policy-related citations, cite 《传媒》 |

### Phase 3 · Writing the Topic Statement and Topic Rationale

The **topic statement (≤300 characters, new in 2025)** is the first thing review experts read and must be highly condensed:

- One coherent paragraph, **not a bulleted list**
- Covers three elements: ① the core research question ② the research perspective / theoretical framework ③ definitions of core concepts
- No author names or institution names

The **topic rationale (about 1,500-2,000 characters)** follows the principle of "description : critique = 3:7":

1. **Scholarly history and research progress** (about 500 characters):
   - International research: divide into 2-3 schools / stages, with representative figures + views + limitations
   - Domestic research: divide into 2-3 dimensions, assessing achievements and shortcomings
   - Existing NSSFC projects on similar topics (last 5 years): point out how this study differs
2. **Academic value and applied value** (about 800 characters):
   - 2-3 points of academic value: filling a gap / extending theory / offering a new framework
   - 1-2 points of applied value: policy basis / decision-making reference / responding to national strategy

### Phase 4 · Research Content, Innovations and Research Foundation

The **research content** (about 1,500 characters) must include an **outline or table of contents** (a visible framework):

```
第一部分：导论与研究设计（约 X 千字）
第二部分：【核心议题 A】的理论分析
第三部分：【核心议题 B】的实证检验
第四部分：【核心议题 C】的比较 / 案例分析
第五部分：结论与政策建议
```

(English gloss: Part 1: Introduction and research design (about X thousand characters). Part 2: Theoretical analysis of [core issue A]. Part 3: Empirical testing of [core issue B]. Part 4: Comparative / case analysis of [core issue C]. Part 5: Conclusions and policy recommendations.)

The **research plan** is laid out year by year (in table form) and must be strictly consistent with the "planned completion time".

The **innovations** (about 600 characters) must be listed as separate points, choosing 1-2 from each of three dimensions:
- Innovation in academic viewpoints
- Innovation in research methods
- Innovation in research perspective / topic

**Research foundation**:
- Academic CV (about 400 characters): education, visiting scholar stints and project experience related to this project
- Prior outputs (limited to 5): output title + form + publication information + **relevance to this project**
- Projects undertaken: in table form
- Relationship to existing projects / doctoral dissertation: if related, it must be stated explicitly as a "substantive extension" (text overlap <60%)

### Phase 5 · Review Copy Handling and Self-Check

**If the user needs a review copy (活页)**:

- Total length ≤ 7,000 characters (including the topic statement)
- **Strict anonymization**:
  - Delete the applicant's name, institution name and city (use "a certain university" or "a certain province" instead)
  - In prior outputs, delete journal names, publisher names and collaborators' names
  - Delete any description from which the applicant's identity could be inferred
- List prior outputs only by **output title + relevance to this project**, without specific publication details

Complete the final self-check using `references/QUALITY_CHECKLIST.md`, and output two files:
- `申请书_完整版_YYYY-MM-DD.md` (full version)
- `申请书_活页版_YYYY-MM-DD.md` (review copy, anonymized)

---

## Tool Compatibility Notes

This Skill uses plain Markdown + YAML frontmatter and **does not depend on any tool-specific syntax**. How to use it in each Agent:

| Tool | How to load | Usage suggestion |
|---|---|---|
| Claude Code | `~/.claude/skills/nssfc-proposal/`; frontmatter is recognized automatically | Triggered when the user says "help me write an NSSFC application" |
| Cursor | `.cursor/skills/nssfc-proposal/` or reference SKILL.md in `.cursorrules` | @SKILL.md in chat |
| Codex CLI | `~/.codex/skills/nssfc-proposal/`, used as prompt context | `codex --skill nssfc-proposal` or include in the initial prompt |
| OpenClaw | `~/.openclaw/skills/nssfc-proposal/` | Same as Claude Code |
| Gemini CLI | `~/.gemini/skills/nssfc-proposal/` | Reference the SKILL.md path in the system prompt |

Install command:

```bash
curl -fsSL https://raw.githubusercontent.com/LeonChaoX/qinyan-academic-skills/main/install.sh | \
  bash -s -- -s nssfc-proposal --tool <claude|cursor|codex|gemini|openclaw>
```

---

## Referenced Files

| File | Purpose |
|---|---|
| `references/NSSFC_WRITING_SPEC.md` | Complete writing specification (data sheet, topic statement, topic rationale, research content, innovations, research foundation, budget estimate, review copy rules) |
| `references/LITERATURE_SEARCH.md` | Literature search strategies for the social sciences and recommended data sources by discipline |
| `references/QUALITY_CHECKLIST.md` | Pre-submission self-check lists in four categories: format / content / anonymization / integrity |

---

## Common Error Warnings

| Error | Correction |
|---|---|
| Topic statement written as bullet points | Rewrite as one coherent paragraph |
| Topic rationale only "describes" and does not "critique" | End each paragraph with "However…" or "But existing research has not yet…" to reveal the research gap |
| Research content has no outline | A visible part / chapter framework must appear |
| Innovations are empty boilerplate | Each point must have substantive content, supported by comparison with the literature |
| Prior outputs unrelated to the project | List only outputs highly relevant to this project (≤5 items) |
| Review copy contains identifiable information | Delete names, institutions, journals and collaborators; use "a certain university" or "a certain province" instead |
| Budget items have no explanation | Every item needs a "purpose statement"; labor costs ≤30% of direct costs |
| Project title has a subtitle | Delete the subtitle; ≤40 characters reflecting the core research question |
| Research plan inconsistent with completion time | Lay it out year by year, strictly aligned with the "planned completion time" |

> **Final reminder**: The application must be written by the applicant personally. This Skill serves only as a structural framework and writing guide; all scholarly viewpoints and research approaches must come from the applicant's own scholarly accumulation and disciplinary thinking. A high-quality application reflects the applicant's disciplinary perspective and problem awareness, not mechanical application of a template.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [LeonChaoX/qinyan-academic-skills](https://github.com/LeonChaoX/qinyan-academic-skills) (commit `df5a498a81e0`), licensed under **MIT**. The original licence text is in `LICENSES/LeonChaoX__qinyan-academic-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
