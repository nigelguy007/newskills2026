# National Social Science Fund (国社科) Proposal · Literature Search Strategy

When writing a National Social Science Fund of China (国家社会科学基金) application, literature search runs through three modules: "Rationale for Topic Selection → Research Content → Research Foundation". Social science fields differ markedly from the natural sciences: **Chinese and English literature carry equal weight, disciplines cross over, and policy literature sits alongside academic literature**. The search strategy therefore differs accordingly.

---

## 1. Prefer the Qinyan Academic Unified Search Interface

If the runtime environment has this repository's `qinyan-paper-search` Skill installed and `QINYAN_API_KEY` configured:

```bash
# Wanfang (first choice for Chinese social science literature)
bash ~/.claude/skills/qinyan-paper-search/scripts/search.sh wanfang \
  '{"query": "你的关键词", "max_results": 50, "date_from": "2020"}'

# Google Scholar (foreign-language literature, cross-disciplinary)
bash ~/.claude/skills/qinyan-paper-search/scripts/search.sh google \
  '{"query": "your topic", "max_results": 20, "date_from": "2020", "language": "english"}'
```

> The install directory differs slightly between tools: Cursor uses `~/.cursor/skills/`, Codex uses `~/.codex/skills/`, and so on.
>
> **Note**: PubMed and ArXiv mainly serve science, engineering and medicine and are rarely used in the social sciences. Use them only for interdisciplinary work (e.g. quantitative economics, computational social science, empirical psychology).

---

## 2. The Authoritative Search Source for NSSFC Review · CNKI

NSSFC review experts **most often use CNKI (China National Knowledge Infrastructure, 中国知网)** as their baseline reference, so every Chinese-language reference in the proposal must be findable as a record on CNKI.

If the environment provides no CNKI API (the usual case), the Agent should:

1. Ask the user to search CNKI manually in a browser and supply the keyword combinations used
2. Have the user copy the bibliographic records of the 10-20 core papers into Markdown, from which the Agent organizes the review
3. Required CNKI sub-databases:
   - **Academic Journals**: covers CSSCI (Chinese Social Sciences Citation Index) source journals
   - **China Doctoral Dissertations Full-text Database**
   - **National Social Science Fund Project Results Database** (must check, to locate "existing projects of the same kind")

**CNKI search-expression template**:

```
SU = ("核心研究对象") AND ("核心理论/视角") AND PT = "期刊"
TIME = 2020-2025
SORT BY: 被引用次数 DESC
SOURCE FILTER: CSSCI 来源期刊
```

---

## 3. Choosing Databases by Discipline

The NSSFC covers 25 disciplines, and each has its own priorities for literature coverage and authoritative databases:

### 3.1 Philosophy

| Priority | Database | Notes |
|---|---|---|
| ★★★ | CNKI Philosophy and Social Sciences | Mainly Chinese |
| ★★★ | The Philosopher's Index | Specialized philosophy index |
| ★★ | JSTOR | International philosophy classics |
| ★ | Ancient-texts databases (Chinese Ancient Books Resource Library, 中华古籍资源库) | For history of Chinese philosophy |

### 3.2 Economics (Theory / Applied / Public Finance / Finance)

| Priority | Database | Notes |
|---|---|---|
| ★★★ | EconLit (EBSCO) | Core international economics index |
| ★★★ | NBER Working Papers | Cutting-edge working papers |
| ★★★ | CNKI Economics and Management | Chinese core |
| ★★ | RePEc / SSRN | Open access |
| ★ | CEIC / Wind | Chinese economic data |

### 3.3 Law

| Priority | Database | Notes |
|---|---|---|
| ★★★ | PKULaw (北大法宝) | Chinese law + judicial cases |
| ★★★ | Juristic Cases (聚法案例) | Judicial case search |
| ★★★ | CNKI Law | Chinese academic literature |
| ★★ | HeinOnline | Full text of foreign law journals |
| ★ | Westlaw / LexisNexis | Common-law case law |

### 3.4 Political Science / International Studies

| Priority | Database | Notes |
|---|---|---|
| ★★★ | CNKI Politics, Military and Law | Chinese core |
| ★★★ | SSCI Political Science | International journals |
| ★★ | Think-tank reports (RAND / Brookings / CSIS) | Policy research |
| ★★ | JSTOR Political Science | Classic literature |

### 3.5 Sociology / Ethnology / Demography

| Priority | Database | Notes |
|---|---|---|
| ★★★ | CNKI Social Sciences Series I | Chinese core |
| ★★★ | SocINDEX | Specialized sociology index |
| ★★ | SSCI Sociology | International journals |
| ★ | Wanfang / VIP (维普) | Supplement for completeness |

### 3.6 History / Archaeology

| Priority | Database | Notes |
|---|---|---|
| ★★★ | Chinese Ancient Books Resource Library (中华古籍资源库) | National Library of China |
| ★★★ | Airusheng Database (爱如生数据库) | Full-text search of ancient texts |
| ★★★ | CNKI History / Archaeology | Chinese core |
| ★★ | JSTOR History | International classics |
| ★ | Project MUSE | Humanities journals |

### 3.7 Literature / Linguistics / Foreign Literature

| Priority | Database | Notes |
|---|---|---|
| ★★★ | CNKI Literature / Language and Writing | Chinese core |
| ★★★ | MLA International Bibliography | Authority for language and literature |
| ★★ | A&HCI | Arts & Humanities Citation Index |
| ★ | Chinese Classics Library (中华经典古籍库) | Ancient literature |

### 3.8 Journalism and Communication / Library and Information Science

| Priority | Database | Notes |
|---|---|---|
| ★★★ | CNKI Journalism and Communication | Chinese core |
| ★★★ | Communication Abstracts | International communication studies |
| ★★ | Web of Science: Communication | SSCI |
| ★ | Industry media (*Chuanmei* 《传媒》, *Journalist Monthly* 《新闻记者》) | Policy and practice |

### 3.9 Education / Psychology

| Priority | Database | Notes |
|---|---|---|
| ★★★ | CNKI Education and Social Sciences (Comprehensive) | Chinese core |
| ★★★ | ERIC | Authority for education |
| ★★★ | APA PsycInfo | Authority for psychology |
| ★★ | SSCI Education / Psychology | International journals |

### 3.10 Management

| Priority | Database | Notes |
|---|---|---|
| ★★★ | CNKI Economics and Management | Chinese core |
| ★★★ | ABI/INFORM Global | International business and management |
| ★★ | Web of Science: Management | SSCI |
| ★ | Case libraries (Harvard / China Management Case Sharing Center) | Case studies |

---

## 4. Search-Expression Templates

### 4.1 Rationale for Topic Selection — International Research Review

```
SU = ("核心概念" English term) AND ("理论视角") AND (review OR meta-analysis OR perspective)
TIME = last 5 years (2020-2025)
SORT BY: citations / journal impact
DATABASES: CNKI 外文 + Web of Science (SSCI/A&HCI) + 学科专业库
```

### 4.2 Rationale for Topic Selection — Domestic Research Review

```
SU = ("核心概念" 中文) AND ("理论视角" 中文)
TIME = 2020-2025
FILTER: CSSCI 来源期刊
SORT BY: 被引用次数 DESC
DATABASES: CNKI 学术期刊
```

### 4.3 Checking Existing NSSFC Projects of the Same Kind (Mandatory)

CNKI → Knowledge Service Platform → "Projects"
Or visit the [National Social Science Fund project database](http://fz.people.com.cn/skygb/sk/index.php/index/seach):

```
项目类别：国家社科基金（全部）
关键词：[与本课题核心议题相关]
近 5 年立项
```

**This step is critical**: you must find the 3-5 most relevant recently funded projects and state explicitly in the proposal how this project "differs from them" (to avoid any suspicion of duplicate funding).

### 4.4 Research Foundation — Locating the Applicant's Prior Work

```
作者 = [申请人姓名]
TIME = 近 5 年
FILTER: CSSCI / SSCI / 核心期刊
```

---

## 5. Key Points for Writing the Literature Review (Using the Search Results)

When writing the review for the topic-selection rationale, the Agent should:

1. **"Describe : evaluate = 3:7"**: every paragraph must carry its own evaluation and judgment; do not just pile up other people's views.
2. **A turning sentence at the end of each paragraph**: "However...", "But existing research has yet to...", "It is worth noting that..."
3. **International and domestic research in separate paragraphs**: international research first, domestic research after, and a final comparison of similarities and differences between the two.
4. **Explicit comparison with similar projects**: devote a separate paragraph to reviewing similar NSSFC projects funded in the past 5 years, pointing out how this study differs.
5. **Follow GB/T 7714 for the reference format**:
   - Journal article: Author. Title[J]. Journal name, year(issue): pages.
   - Monograph: Author. Title[M]. Place of publication: Publisher, year.
   - English: Author, A. (Year). Title. *Journal Name*, Volume(Issue), Pages.

---

## 6. Citation Notes for the Anonymized Version of the Search Results

When preparing the **anonymized version (活页版)**, take extra care when citing literature:

- ✅ Allowed: author name + year + journal name (when it does not point to the applicant's identity)
- ❌ Forbidden: citing the applicant's own papers in the form "X's latest research" with the name attached
- ⚠️ **Applicant self-citation**: must be rewritten anonymously, e.g. "existing research (researcher's name withheld)..."

After helping with the review search, the Agent should specifically remind the user to check the anonymized version for self-citations that reveal identity.

---

## 7. Compliance Statement for AI-Assisted Search (Recommended for Applicants)

> In the literature search stage of this proposal, an AI assistant ([tool name/version]) was used to help screen and categorize Chinese and foreign literature from the past 5 years. All specific viewpoints, data and conclusions cited were adopted only after the applicant personally verified the original texts. The body of the proposal was written independently by the applicant.
