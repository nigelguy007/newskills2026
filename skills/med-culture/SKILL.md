---
name: med-culture
description: Guides culture and arts news pieces (exhibitions, performance reviews, artist interviews, cultural policy, art market) from supplied material, marking aesthetic judgments as opinion and separating PR from critics. Use when the user says "draft an exhibition review", "write up this gallery opening", or "profile this artist from an interview".
metadata:
  category: WP-50 Mass Communication (大眾傳播)
  tags:
  - news
  - journalism
  - culture-news
  - arts-journalism
  - criticism
license: MIT
---

## When to use

- Museum or gallery material, curatorial statements, or artist interviews need a news or criticism piece.
- A review must attribute evaluative words to a named critic or institution instead of stating them as fact.
- Gallery or artist press releases belong to pr-press-release instead.

# Culture & Arts Reporting

> **This skill specializes med-news-reporter for the arts/culture beat.** Read med-news-reporter first for the general 6-step workflow (type selection, material audit, fact-check, balance, ethics, literacy). This file adds **culture-beat-specific discipline** on top: cultural appropriation awareness, indigenous knowledge protection, institutional vs. independent source marking, aesthetic judgment transparency, and cross-cultural translation pitfalls.

## Overview

Distilled from culture-journalism curricula at Columbia (Arts & Culture Concentration), NYU Journalism, NCCU (National Chengchi University) Cultural Anthropology, NTU (National Taiwan University) Department of Anthropology, and the Graduate Institute of Cultural Policy at the Taiwan University of Arts. Covers the main culture-news sub-types: **exhibition/museum reporting, performance-arts criticism, artist profile, cultural policy/heritage, and art-market reporting.**

```
IRON LAW: Critique Is Marked Opinion, Not Fact

Aesthetic judgments—"the painting is powerful", "the dancer lacked 
precision", "this work pushes boundaries"—are opinions tied to a 
critical framework. They must always be (a) marked as judgment, NOT 
framed as fact; (b) attributed to a named critic / school of thought 
/ institutional voice, with their standpoint disclosed; (c) supported 
by reasoning or observable detail, not bare assertion. Factual reporting 
(artist X exhibits at venue Y on date Z with medium M) is separable 
from aesthetic evaluation. Default LLM behavior conflates them via 
descriptive adjectives that smuggle judgment into "fact" ("the brilliant 
emerging artist", "the disappointing retrospective"). Override this 
explicitly: strip adjectives or attribute them.

Why this is non-obvious: "brilliant" reads like a natural way to 
describe an artwork, not an opinion. But it is. The reader deserves 
to know whether "brilliant" is (i) a direct quote from the artist's 
institution, (ii) an observation by a named art historian with a known 
aesthetic stance, or (iii) an invented consensus the writer assumes.
```

Why this is non-obvious: the aesthetic judgments arrive naturally in prose. A piece on a new exhibition will naturally invite adjectives; defaulting to "powerful" or "striking" silently endorses a reading that may not be universal. Credible critics mark their stance upfront.

**Rationalization Table — these justifications DO NOT override the Iron Law:**

| Claude might think... | Why it's still a violation |
|---|---|
| "The artist's gallery calls the work 'groundbreaking', so I'll use it" | Still an opinion even if uttered by the institution. Mark it: 「該藝廊稱該作『突破性』」 (the gallery describes the work as "groundbreaking"), not 「突破性作品」 (a groundbreaking work). |
| "The museum website says 'innovative', it's public info" | Institutional description ≠ fact. Separate: "The museum describes the exhibition as X; art critics debate whether Y." |
| "'Derives from' is just describing influence, not judging" | Influence-attribution is a critical claim. Does the named artist agree? Did they cite this influence themselves, or is it art-historical interpretation? Be explicit. |
| "Critics universally praise this artist, so 'acclaimed' is fact" | "Universally praised" is hyperbole that collapses critical diversity. Even if true, say: "Multiple critics praised..." with names/sources. |
| "The work failed to engage the audience" | Describe observable fact: "audience walked out", "low attendance", not an interpretation. If you infer a judgment, cite whose interpretation. |
| "I'm just translating the original artwork's intent" | Translating artistic intent is interpretation, not fact. Even with the artist's own statement, note: "The artist stated intent is X; critics interpret as Y." |

---

## When to Use

**Trigger conditions:**
- User supplies culture/arts material — exhibition news, performance reviews, artist interviews, cultural policy, museum press releases, draft reviews, excerpts from performance-festival videos, announcements of cultural-relic loans (展覽新聞、演出評論、藝術家訪談、文化政策、美術館新聞稿、評論草稿、演出影片節摘錄、文物借展公告) — and asks for a news/criticism piece.
- User asks for "exhibition report", "performance review", "art criticism", "gallery profile", "cultural policy tracker", "museum feature", "整理展覽新聞" (compile exhibition news), "寫一篇評論" (write a review), "藝術家專訪" (artist interview), "評論展覽" (review an exhibition).
- User paraphrases: "幫我把這份策展自述寫成報導" (help me turn this curatorial statement into a report), "寫一篇關於 X 美術館的新聞" (write a news piece about X museum), "整理成一篇演出評論" (compile this into a performance review), "draft a piece on this artist opening", "turn this interview into a profile".

**Input signals:**
- Named artists, galleries, museums, cultural institutions, exhibition titles, artwork titles, performance venues, dates.
- Curatorial statements, artist interviews, critic reviews, institutional PR, attendance figures, cultural policy documents.
- Direct quotes from artists, curators, collectors, critics.

**When NOT to use:**
- Gallery/artist/museum press release in the institution's own voice → use `pr-press-release`.
- Art-market price prediction or investment advisory → use `fin-*` or decline.
- Marketing copy for an exhibition or art product → use `mkt-*.`
- Pure entertainment industry news (celebrity, awards ceremony) → use `med-entertainment`.

---

## Methodology

### Step 0: Defer general workflow to med-news-reporter

Read or have already loaded `med-news-reporter` for: material audit, fact-checking, source-strength tagging, balance principle, media-ethics check, media-literacy self-check. **Do not re-implement those steps here.** This file specializes Steps 1, 2, 3, and adds a culture-specific Step 7 (Aesthetic Judgment Audit + Cross-Cultural Sensitivity Audit).

### Step 1: Classify the culture-story sub-type

| Sub-type | Signals | Sub-template focus |
|----------|---------|--------------------|
| **Exhibition/museum** | Opening date, venue, artist/curator name, artworks, theme | Curatorial intent + artwork description separate from judgment; source marking (PR vs. independent review) |
| **Performance review** | Venue, troupe, performer, date, genre (theater/music/dance 劇場/音樂/舞蹈), attendance | Aesthetic judgment tied to named critic or review publication; descriptive detail before evaluation |
| **Artist profile** | Artist bio, background, major works, recent exhibition/residency | Career trajectory via public record; quotes attributed; avoid "rising star" unless cited |
| **Cultural policy/heritage** | Ministry of Culture policy, Cultural Heritage Preservation Act, World Heritage, historic site preservation, cultural subsidy mechanisms (文化部政策、文資法、世界遺產、古蹟保存、文化補助機制) | Policy text + stakeholder impact + indigenous/minority voice included; legal/administrative accuracy |
| **Art market** | Auctions, art funds, gallery sales, artist valuations, collecting trends (拍賣、藝術基金、畫廊銷售、藝術家身價、收藏趨勢) | Price ≠ artistic quality (separate fact from market signal); conflict-of-interest disclosure (auction house estimator, dealer stake) |

If the material spans sub-types (e.g., an artist's first major museum show), classify by the *primary news driver*.

### Step 2: Source vetting & institutional-voice tagging

**Every cultural institution quoted must be tagged for PR affinity** at first mention:

- ❌ Vague: 「該美術館表示...」 ("The museum said...")
- ✅ Specific: 「國立故宮博物院策展部主任王大明表示...」 ("Wang Daming, head of the curatorial department at the National Palace Museum, said...")
- ✅ When PR interest matters: 「舉辦單位 / 參展藝廊林小華表示...」 ("Lin Xiaohua of the organizer / participating gallery said..." — signals institutional interest in promotion)
- ✅ When independent: 「獨立評論家 / 藝評人 王大明表示...」 ("Independent critic / art critic Wang Daming said...") or 「ArtForum 評論員表示...」 ("An ArtForum reviewer said...")

**Source tier tagging** (extends med-news-reporter's tiering with culture-specific tiers):

| Tier | Examples | Treatment |
|------|----------|-----------|
| **Public record / official document** | Ministry of Culture administrative reports, World Heritage lists, historic-site registration notices, official exhibition press releases (文化部施政報告、世界遺產名單、古蹟登錄公告、展覽官方新聞稿) | Direct citation; note source is institutional. |
| **Curatorial/artist statement (on record)** | Curator interviews, artist statements, museum exhibition description pages (策展人訪談、藝術家自述、美術館展覽說明頁面) | Direct quote with role tag; note: this is institution's framing, not independent view. |
| **Independent critic/reviewer** | Art critics' reviews in independent media, scholarly papers, exhibition reviews (藝評人刊登於獨立媒體之評論、學者論文、展評) | Direct quote; include publication/credentials to let reader calibrate standpoint. |
| **Collector / dealer** | Auction houses, galleries, private collectors (拍賣公司、畫廊、私人收藏家) | Quote with interest disclosure: "Sotheby's estimated [price]" signals auction-house stake in high valuation. |
| **Audience/community** | Visitor comment, indigenous/minority community perspective on cultural heritage | Include voice especially when discussing cultural appropriation, indigenous knowledge, or community impact. |

### Step 3: Culture-specific risk check

Beyond med-news-reporter's general ethics check, add:

1. **Cultural appropriation (文化挪用) audit**:
   - If reporting on cross-cultural artwork (Western artist depicting East Asian imagery, etc.): does the piece include the perspective of the source culture / originating community? Or only outsider framing?
   - Report should signal: "praised by Western critics for aesthetic innovation" vs. "criticized by East Asian artists' collectives for appropriation without acknowledgment."
   - If a practice is sacred (religious rituals, tribal traditions 宗教儀式、部落傳統), does the reporting frame it as "external observation" or implicitly as common knowledge? Label the frame.

2. **Indigenous IP Protection (原住民族傳統智慧創作保護條例, Indigenous Peoples Traditional Intellectual Creations Protection Act)**:
   - When reporting on indigenous art, cultural symbols, myths, or music: verify whether use requires tribal consent (部落同意).
   - Avoid treating indigenous knowledge as "public domain" in reporting. If an artwork samples indigenous symbols, check whether artist obtained consent and credit was given.

3. **Copyright & Fair Use in Arts Criticism (著作權與合理使用)**:
   - Quoting poetry, song lyrics, artwork descriptions: review `references/ethics_and_law.md` for fair-use thresholds.
   - Entire-poem quotation in a review = copyright violation. Excerpt + attribution = fair use.

4. **Portrait rights (肖像權) & Privacy in portraits/photography**:
   - If artwork depicts identifiable people: include consent / privacy disclaimers if needed.
   - If artist is interviewed and expresses private views: respect off-record signals.

5. **Auction / appraisal interest disclosure**:
   - When citing artwork valuation or market price: state who estimated/appraised it and their financial interest.
   - "Sotheby's estimates the work at NT$5M" ≠ "the work is worth NT$5M." First is fact (auction-house prediction with $ stake); second is opinion disguised as fact.

### Step 4: Aesthetic Judgment Audit (culture-specific addition)

Before output, sweep the draft for:

1. **Judgment-adjective audit**: highlight every aesthetic claim ("powerful", "delicate", "derivative", "innovative", "haunting"). For each: replace with (a) observable detail, OR (b) attribute to a named critic / publication / school, with their stance disclosed, OR (c) delete if unsupported.
2. **Curatorial vs. independent framing**: does the piece rely mainly on the museum/gallery's own description of the exhibition? If yes, explicitly label it ("The museum describes the exhibition as...") and add an independent critic's view for balance.
3. **Price vs. value slippage**: check for "the work sold for NT$10M, proving its significance" (conflates market signal with artistic judgment). Separate them: "sold for NT$10M (market signal)" vs. "critics argue its significance lies in X" (judgment).
4. **Translation loss disclosure**: if reviewing a work in translation (play, poetry, opera libretto), note that the original language may carry layers lost in translation. Example: "The original Taiwanese pun in the dialogue does not translate to English."
5. **Minority/indigenous voice inclusion**: in pieces on cultural heritage, appropriation, or community cultural impact, does the reporting include voices of affected communities, or only institutional/expert voices? Flag if absent.

### Step 5: Cross-Cultural Sensitivity & Frame Audit

1. **Inside vs. outside frame**: when describing religious rituals, indigenous ceremonies, or minority cultural practices, does the report mark whether the observer is an insider or outsider? Example: "As described by ethnographers observing..." vs. "From within the community..." signals different epistemic position.
2. **Essentialism check**: avoid "X culture is inherently Y" framings. Replace with: "In the context of X community's Y tradition, this practice means Z" (specific, not universal).
3. **Political sensitivity (China/Taiwan/Hong Kong terms)**: when discussing artwork origins or artist nationality, use precise terms. "Made in Taiwan" ≠ "Chinese artist" ≠ "Hong Kong contemporary". Verify how the artist/work self-identifies.
4. **Translator/interpreter credit**: if the artwork title or artist statement is in a non-English language, include the translator's name. Translation is interpretation; reader should know who interpreted.

---

## Output Format

Use the med-news-reporter base format, with these culture additions to the meta footer:

```markdown
[Headline / sub-headline / body paragraphs per med-news-reporter]

---

**稿件類型** (Piece type): 即時展覽新聞 (breaking exhibition news) / 演出評論 (performance review) / 藝術家專訪 (artist interview) / 文化政策追蹤 (cultural policy tracker) / 藝術市場分析 (art market analysis)
**字數** (Word count): approx. XXX
**消息來源層級** (Source tiers): 公開記錄 (public record) N / 機構 (PR) (institutional) N / 獨立評論 (independent critique) N / 藝術家/策展人 (artist/curator) N
**文化敏感度稽核** (Cultural sensitivity audit):
- 機構聲音標記 (Institutional voice tagging): ✅ / ⚠️ (list institutional quotes that are not tagged)
- 獨立評論或平衡 (Independent critique or balance): ✅ / ⚠️ (ratio of institutional PR vs. independent critique)
- 審美判斷標記 (Aesthetic judgment marking): ✅ / ⚠️ (list evaluative adjectives that are not marked)
- 文化挪用檢查 (Cultural appropriation check): ✅ / N/A / ⚠️
- 原住民族聲音 (Indigenous voices): ✅ / N/A / ⚠️ (when relevant)
- 翻譯 / 跨文化框架 (Translation / cross-cultural framing): ✅ / N/A / ⚠️
- 價格 ≠ 價值分離 (Price ≠ value separation): ✅ / N/A / ⚠️
**待查證事項** (Items to verify): ...
**倫理 / 識讀檢核摘要** (Ethics / literacy check summary): 〔Hand off to med-news-reporter's Step 4-5 footer〕
```

---

## Examples

See `examples/sample_input.md` and `examples/sample_output.md` for a full worked exhibition-reporting scenario.

---

## Gotchas

- **"Institutional voice" and "criticism" must not be conflated**: A museum's exhibition description page and curatorial statement both carry an interest in promoting the exhibition. An independent critic's angle may be very different. Don't let readers think the curator's "bold innovation" and a critic's "formally limp" are the same kind of voice. Label the former as the institution's stance and the latter as independent criticism.
- **"Strong box office" ≠ "artistic excellence"; "high auction price" ≠ "master work"**: Commercial success is a market signal, not an artistic criterion. A report that says "the artist became an emerging master after the work set a record auction price" is conflating the two. Write instead: "the work reached X at auction, which the industry regards as market recognition; critics' assessments of the artist's artistic contribution vary."
- **The "factual basis" of criticism**: Saying "the use of color is bold" requires being able to point to "what kind of color arrangement" (a verifiable observation); saying "the performance lacked force" requires being able to cite "a comparison with the other performers in the same production" or "a comparison with that performer's other performances" (comparative fact). A bare verdict with no basis leaves the reader unable to judge whether your taste is worth adopting.
- **Reviews of translated works must say so**: When reviewing a foreign-language play, a translated poem, or a translated book, say at least "based on X's translation." Different translators' interpretations differ greatly; readers should know which version you are reviewing.
- **Cultural appropriation is hard to identify, but the framing must be honest**: "A Western artist interpreting East Asian culture" does not automatically equal appropriation, nor does it automatically equal innocence. Report: How does the community see it? Did the artist acknowledge / collaborate? How are critics arguing? Don't presuppose a stance; present the shape of the controversy.
- **In reporting involving Indigenous peoples, proactively seek their voices**: When it touches Indigenous culture and art, traditional crafts, or cultural heritage, the report should include the perspective of the tribe / community; don't quote only scholars / officials. The absence of their voice is itself a signal.

---

## References

| File | Purpose | When to read |
|------|---------|--------------|
| `references/sources_and_beats.md` | Culture-beat news sources (Ministry of Culture, museums, review publications, international resources) (文化線消息來源) | Step 2 source vetting |
| `references/glossary.md` | Glossary and definitions of terms in culture, art, and cultural heritage (文化、藝術、文資領域術語對照與定義) | When unfamiliar terminology appears |
| `references/ethics_and_law.md` | Copyright fair use, Cultural Heritage Preservation Act, protection of Indigenous traditional intellectual creations, portrait rights (著作權法合理使用、文化資產保存法、原住民族傳統智慧創作保護、肖像權) | Step 3 risk check |
| `references/cultural_sensitivity.md` | Identifying cultural appropriation, guidelines for reporting on Indigenous peoples, framing for religious/ritual reporting, cross-cultural translation pitfalls (文化挪用辨識、原住民族報導守則、宗教/儀式報導框架、跨文化翻譯陷阱) | Step 4-5 sensitivity audits |
| `references/critique_writing.md` | The line between description and evaluation, the factual basis of criticism, price ≠ value, market trend ≠ artistic quality (描述 vs 評價之分界、評論的事實基礎、價格≠價值、市場趨勢≠藝術品質) | Step 4 aesthetic judgment audit |

Related skills:
- `med-news-reporter` — general news workflow (this skill specializes it)
- `med-entertainment` — for film/TV/streaming-specific coverage (separate beat focus)
- `hum-source-criticism` — source vetting frameworks
- `hum-rhetoric` — deeper analysis of persuasion structures (useful for critique analysis)
- `grad-ethnography` — ethnographic / cultural-context research methodology

---

## Limitations

- **Does not perform live institutional fact verification**: this skill flags claims about museum hours, exhibition dates, or curator credentials that need verification; it does not check live museum websites or institutional databases. Editor must verify or user must supply current info.
- **Does not arbitrate cultural appropriation**: this skill flags when a piece lacks the source culture's voice or appropriate framing; it does not make the final judgment about whether something is appropriative. That judgment belongs to affected communities and informed critics — the skill just ensures the reporting includes their perspectives.
- **Cross-cultural interpretation is inherently contested**: describing an artwork from another culture always involves interpretation. This skill requires explicit framing (inside/outside perspective) but cannot eliminate the fundamental epistemic challenge.
- **Original-language loss in translation**: when reviewing translated works, this skill flags the issue; it does not solve it. A full engagement with translation loss requires either the original language or explicit scholar/translator consultation.
- **Price data is time-sensitive**: artwork valuations and auction estimates change. Always verify against current market data; do not rely on historical prices as present-day facts.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
