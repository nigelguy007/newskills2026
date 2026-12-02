---
name: nsfc-proposal
description: 'Guides writing National Natural Science Foundation of China (NSFC) proposals under 2026 rules for Young Scientists (C), Excellent Young (B) and Distinguished Young (A) funds: basic info, rationale, research content, foundation and AI declaration. Use when the user says ''NSFC proposal'', ''国自然 application'' or ''Young Scientists Fund draft''.'
license: MIT
---

## When to use

- Drafting the opening 500 characters of an NSFC rationale section
- Checking a proposal against the 2026 page limit and no-standalone-plan rules
- Organizing five representative works and the personal contribution statement

---
name: nsfc-proposal
description: Write National Natural Science Foundation of China (NSFC) grant proposals, covering the latest 2026 specifications for the Young Scientists Fund (Category C), the Excellent Young Scientists Fund (Category B), and the National Science Fund for Distinguished Young Scholars (Category A). Provides a phased writing workflow for the basic information, abstract, rationale, research content, research foundation, CV, and ethics and AI-assistance declaration modules, with a built-in literature search strategy and a quality self-check checklist. Tool-neutral, compatible with Claude Code / Cursor / Codex / OpenClaw / Gemini CLI. Trigger words: 国家自然科学基金, 国自然, NSFC, 青基, 青年基金, 优青, 杰青, 面上项目, natural science foundation of china, nsfc grant, 青年科学基金申报
metadata:
  author: qinyan-academic
  version: "1.0.0"
  category: 04-研究方法与科学思维
  applicable-tools: ["claude-code", "cursor", "codex", "openclaw", "gemini-cli"]
license: MIT
---

# Writing a National Natural Science Foundation of China (NSFC) Proposal

## Overview

This Skill guides an AI Agent in helping users write **National Natural Science Foundation of China (NSFC)** (国家自然科学基金) proposals, based on the latest official 2026 specifications, and covers three project types: Young Scientists Fund (Category C), Excellent Young Scientists Fund (Category B), and Distinguished Young Scholars (Category A). It differs from the repository's existing `research-grants` skill (aimed at overseas funders such as NSF/NIH/DOE) in that it is designed specifically for the **mainland China NSFC system**. It follows the three-module body structure (Rationale / Research Content / Research Foundation) that came out of the "slimmed down, higher quality" reform, and gives particular guidance on the new 2026 review mechanisms (phased review, first-screening on the opening 500 characters, AI-assistance declaration).

**Academic integrity statement**: Using AI to directly generate proposal content is prohibited. AI may only be used to assist with literature search, structural organization, and language polishing. All scientific views, research ideas, and innovation points must come from the applicant personally, and the accuracy of facts must be verified by a human.

---

## When to Use This Skill

Trigger this Skill when the user's request involves any of the following:

- Writing, revising, or polishing any module of an NSFC proposal
- Asking about application specifications, length limits, application codes, or sub-category notes for the Young Scientists Fund / Excellent Young Scientists Fund / Distinguished Young Scholars
- Checking whether a proposal meets the 2026 "slimmed down" requirements (no more than 30 pages, no standalone "research plan" section, etc.)
- Assessing whether the rationale presents its innovation within the first 500 characters (to cope with phased review)
- Organizing the 5 representative works and writing the "statement of personal contribution"
- Writing compliance documents such as ethics review, the AI-assistance declaration, and human genetic resources notes

---

## Quick Reference: Core Differences Among the Three Project Types

| Dimension | Category C (Young Scientists Fund) | Category B (Excellent Young Scientists Fund) | Category A (Distinguished Young Scholars) |
|---|---|---|---|
| Applicant age | Male ≤35 / Female ≤40 | Male ≤35 / Female ≤40 | Male ≤45 / Female ≤48 |
| Funding amount | ~240,000–300,000 RMB | ~2 million RMB | ~4 million RMB (8 million for continuation) |
| Funding period | 3 years | 3 years | 5 years |
| Review focus | Innovation potential | Already has good research results | Top-tier talent who has achieved outstanding results |
| Body length limit | No more than 30 pages | No more than 30 pages | No more than 30 pages |
| Budget | Lump-sum system, no budget needed | Lump-sum system | Lump-sum system |
| Proposal structure (2026) | Rationale + Research Content + Research Foundation | Same as left | Same as left + applicant profile |

> For detailed specifications, see `references/NSFC_WRITING_SPEC.md`.

---

## Workflow

### Phase 1 · Information Gathering

Collect the following elements through dialogue (or through structured questions in tools that support them):

```
【申请类型】：C类（青基）/ B类（优青）/ A类（杰青）/ A类延续
【项目名称】：20字以内名词性短语
【申请代码】：必须选至二级（4位数字），可附2~3个辅助代码
【研究期限】：C/B类3年；A类5年
【关键词】：3-5个，含研究对象、核心方法、关键科学问题
【申请人信息】：职称、单位、研究方向、年龄（核对资格）
【拟解决的核心科学问题】：1-2句话
【现有研究基础】：已发论文（按相关性排序）、初步实验数据、技术平台
【是否涉及伦理 / 人遗 / 生物安全 / 临床】：用于决定附件清单
【是否使用 AI 辅助检索】：用于撰写AI使用声明
```

If the user's information is incomplete, ask follow-up questions about the fields that most affect the Agent's decisions (**application type, core scientific question, research foundation**); the rest can be filled with a "please add yourself" placeholder.

### Phase 2 · Literature Search

Following `references/LITERATURE_SEARCH.md`, choose a search strategy by discipline:

- **If the `qinyan-paper-search` Skill is installed** → call its unified search interface first (covers Google Scholar / PubMed / ArXiv / Wanfang (万方))
- **If `WebSearch` / `WebFetch` is available** → use keyword combinations to search for reviews and representative papers from the last 5 years
- **If no external-network tools are configured** → prompt the user to prepare a local PDF/Markdown literature library, and the Agent writes the review based on it

**Recommendations by discipline**:

| Department / field | Preferred databases | Notes |
|---|---|---|
| Life sciences / medicine | PubMed → Web of Science → Wanfang (万方) | PubMed accepts English queries only |
| Chemistry / materials | Web of Science → SciFinder → ArXiv | |
| Information / mathematics / physics | ArXiv → Google Scholar → DBLP | |
| Engineering / environment | Web of Science → Google Scholar → Wanfang (万方) / CNKI | |
| Interdisciplinary | OpenAlex → Google Scholar | Use OpenAlex to obtain citation networks |

### Phase 3 · Writing the Rationale (pages 6–10)

Follow the "inverted pyramid" structure in `references/NSFC_WRITING_SPEC.md` §3.1:

1. **Opening 500 characters** (extremely important; the focus of first screening in the 2026 phased review):
   - Sentence ①: the core scientific question of this research and its original point of entry
   - Paragraph ②: the essential difference from existing research
   - Paragraph ③: the potential scientific value
   - **Strictly avoid** opening with a large block of conventional review material
2. **Research background and the state of the field at home and abroad**: macro → meso → micro-level gaps, covering the core literature of the last 5 years
3. **Scientific question and rationale**: clearly state a "why/how" basic scientific question (not an engineering "how to do")
4. **Differences between Category C and Category B/A**:
   - Category C emphasizes the applicant's **ability to independently pose questions**
   - Categories B/A require substantial support from prior work

### Phase 4 · Writing Research Content + Research Foundation

**Research content** (pages 10–14) — 2026 reform requirements:

- The mandatory requirement for standalone "research plan / technical route / annual schedule" sections is cancelled
- Research methods must be **woven naturally** into the narrative of the research content
- All sub-contents must be unified along the axis of the **core scientific question**, progressing logically rather than listed in parallel
- Features and innovation points are best written as a separate passage, 2–4 items, each containing four elements: [type] + [current state] + [breakthrough] + [significance]

**Research foundation** (pages 6–10) — golden rules for selecting and ordering the 5 representative works:

| Dimension | Requirement |
|---|---|
| Timeliness | Last 5 years preferred; CNS (Cell/Nature/Science) flagship journals and high-level sub-journals may be relaxed |
| Journal level | At least 3 papers in CAS Zone 2 or above; avoid journals on the warning list or On-hold |
| Author order | Category C emphasizes first authorship (≥2 papers as sole first author in Zone 2 or above) |
| Relevance | The 5 papers revolve around the same direction, forming a "mechanism discovery → validation → extension" chain |
| Ideal mix | 3 directly related + 1 extension + 1 high-impact corroborating paper |

**Format for the statement of personal contribution to representative works** (strengthened requirement for 2026):
> "In this study, I was responsible for: [specific contribution], accounting for approximately [X]% of the workload."

### Phase 5 · Compliance and Self-Check

After completing the draft, check item by item against `references/QUALITY_CHECKLIST.md`:

- **Formal completeness**: application code, page count, attachments (ethics / human genetic resources / biosafety)
- **Content quality**: the opening 500 characters, whether the innovation points are supported by literature comparison, relevance of the representative works
- **Integrity and compliance**: AI-assistance declaration, over-application check, differences from ongoing projects

Output the final proposal draft (Markdown format) with a summary of the self-check results attached.

---

## Tool Compatibility Notes

This Skill uses plain Markdown + YAML frontmatter and **does not depend on any tool-specific syntax**. How to use it in each Agent:

| Tool | Loading method | Invocation suggestion |
|---|---|---|
| Claude Code | `~/.claude/skills/nsfc-proposal/`, frontmatter recognized automatically | Triggered when the user says "帮我写国自然青基" ("help me write an NSFC Young Scientists Fund proposal") |
| Cursor | `.cursor/skills/nsfc-proposal/`, or reference SKILL.md in `.cursorrules` | @SKILL.md in chat |
| Codex CLI | `~/.codex/skills/nsfc-proposal/`, as prompt context | Use `codex --skill nsfc-proposal` or include it in the initial prompt |
| OpenClaw | `~/.openclaw/skills/nsfc-proposal/` | Same as Claude Code |
| Gemini CLI | `~/.gemini/skills/nsfc-proposal/` | Reference the SKILL.md path in the system prompt |

Install command:

```bash
curl -fsSL https://raw.githubusercontent.com/LeonChaoX/qinyan-academic-skills/main/install.sh | \
  bash -s -- -s nsfc-proposal --tool <claude|cursor|codex|gemini|openclaw>
```

---

## Referenced Files

| File | Purpose |
|---|---|
| `references/NSFC_WRITING_SPEC.md` | Complete writing specification (basic information, abstract, the three main body modules, CV, special cases) |
| `references/LITERATURE_SEARCH.md` | Literature search strategy and recommended data sources for each department |
| `references/QUALITY_CHECKLIST.md` | Pre-submission self-check checklist covering form / content / integrity |

---

## Common Error Warnings

| Error | Correction |
|---|---|
| Piling up boilerplate ("has major theoretical significance") | Explain significance with concrete data, mechanisms, and comparisons |
| Scattered research directions (≥5 independent sub-directions) | Focus on 2–3 core questions and dig deep |
| Inflated goals ("establish a complete theoretical system") | Change to specific scientific goals achievable within 3 years |
| Missing methods | Weave key method descriptions into the research content |
| Innovation points lack literature-comparison support | Add a "current state + breakthrough" comparison for each one |
| Length out of control (over 30 pages) | Cut boilerplate; every sentence must carry substantive information |
| Representative works unrelated to the project | Select only strongly related results and explain personal contribution in detail |

> **Final reminder**: The proposal must be written by the applicant personally. This Skill serves only as a structural framework and writing guide; all scientific content must come from the applicant's own research work and scholarly thinking. A high-quality proposal reflects the applicant's academic thinking and ability to express it, not the mechanical application of a template.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [LeonChaoX/qinyan-academic-skills](https://github.com/LeonChaoX/qinyan-academic-skills) (commit `df5a498a81e0`), licensed under **MIT**. The original licence text is in `LICENSES/LeonChaoX__qinyan-academic-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
