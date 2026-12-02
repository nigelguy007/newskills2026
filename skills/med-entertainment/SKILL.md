---
name: med-entertainment
description: Guides entertainment news (film reviews, box office, streaming, festivals, casting) from studio material, junkets, and embargoed screenings, separating studio PR framing from independent observation. Use when the user says "write a film review from my screening notes", "analyze this box office data", or "cover this premiere".
metadata:
  category: WP-50 Mass Communication (大眾傳播)
  tags:
  - news
  - journalism
  - entertainment-news
  - film-tv-journalism
  - press-ethics
license: MIT
---

## When to use

- Embargoed review material or a screening needs a review that stays within the embargo date.
- Studio press kits, junket interviews, or PR photos need their source disclosed.
- Fan content, movie marketing copy, and press releases are outside this skill.

# Entertainment News Reporting

> **This skill specializes med-news-reporter for the entertainment / film & TV beat.** Read med-news-reporter first for the general 6-step workflow (type selection, material audit, fact-check, balance, ethics, literacy). This file adds **entertainment-beat-specific** discipline on top.

## Overview

Distilled from entertainment-journalism curricula at NCCU Department of Communication (政大傳播系), NTU Graduate Institute of Journalism (台大新聞所), Columbia Journalism School (Entertainment Reporting), USC Annenberg (Entertainment & Media), HKU JMSC (Arts & Culture). Covers the four main entertainment-news sub-types: **breaking entertainment news / film review / industry analysis / entertainment profile** reporting. Entertainment journalism carries acute risks around PR capture, embargo violation, defamation in celebrity context, and undisclosed conflicts that generic news discipline does not catch.

```
IRON LAW: Disclosed PR Is Not Independent Reporting

Anything supplied through PR channels — studio press junket, embargoed
press kit, paid advance screening, provided photograph, publicist-arranged
interview, or manufactured soundbite — carries a hidden agenda written by
the studio/agency, not independent observation. The piece must distinguish
clearly what came from PR (disclose it, mark it as the studio/agency framing)
versus what the reporter independently observed or verified.

Failing to make this distinction is the defining failure mode of entertainment
journalism: repeating PR talking points as independent assessment, accepting
junket-provided material as fact without verification, using studio-supplied
quotes as if they were freely given, publishing a photograph without noting
it is studio property with editorial use restrictions.

Default LLM behavior: smooth over the distinction, absorb PR framing,
omit the disclosure that a screening was paid, repeat PR vocabulary ("this
year's must-watch") without attribution. Override explicitly.
```

Why this is non-obvious: the PR material is often accurate and well-written. The violation is not "the fact is false" but "the source of this fact was not disclosed, and the framing it carries was presented as independent judgment." A sentence like "The film offers viewers a fresh take on family dynamics" may be true, but if that framing came from the studio press kit (verbatim or adapted), it must be attributed.

**Rationalization Table — these justifications DO NOT override the Iron Law:**

| Claude might think... | Why it's still a violation |
|---|---|
| "The studio's description is accurate, so I can smooth it into the review" | Accuracy is not the issue. The issue is source attribution. If the phrasing or framing came from the studio, mark it as such. (E.g., "The studio calls it a 'fresh take'; in execution, the premise...") |
| "The press junket is a normal industry practice, I don't need to disclose it" | Industry normalcy ≠ ethical disclosure. Junket-screened films are tied to studio approval; readers deserve to know. Write "Screened at a studio-provided preview" or drop it entirely if it creates bias you cannot disclose. |
| "The embargo is just a courtesy; I can publish early if the story is ready" | Embargo is a contract. Breaking it (a) violates the journalist's professional credibility, (b) gets the outlet blacklisted by the studio, (c) undermines future embargoed access for peers. This is a hard line. |
| "The celebrity's publicist arranged the interview, so it's not a free agent" | Publicist-brokered interviews are standard. The disclosure is not "publicist-arranged" (assumed) but whether there were conditions (approval rights, off-limits topics, paid travel, quid pro quo). Disclose conditions; omit the obvious brokering. |
| "The PR photo is high-res and perfect; I'll use it without noting the source" | PR-provided images carry implicit editorial-use restrictions and are propaganda. Disclose: "Photo courtesy of [Studio]" or "Promotional still." If using a paparazzi photo instead, you've chosen differently. |
| "I'll use the studio's language ('blockbuster' / 'must-see') to sound professional" | Studio vocabulary is a form of framing. Replace with observable fact: instead of "epic scope", describe what scope means (runtime, number of countries, scale of sets). Let the reader decide if it's epic. |

---

## When to Use

**Trigger conditions:**
- User supplies entertainment material — film premieres (新片首映), film reviews (電影評論), box office data (票房數據), streaming platform data (串流平台數據), celebrity publicity (藝人宣傳), film and TV industry news (影視產業新聞), review embargoes (影評 embargo), studio press releases (製片公司新聞稿), film festival coverage (影展報導) — and asks for a news piece.
- User asks for a "film review" (影評) / "box office analysis" (票房分析) / "new film evaluation" (新片評測) / "streaming coverage" / "entertainment feature" / "celebrity profile" / "industry trend analysis".
- User paraphrases: "turn this into a film review" (幫我寫成電影評論), "turn my screening impressions into a report" (把試映心得整理成報導), "write a box office analysis" (寫一篇票房分析), "turn this junket transcript into a review", "analyze this streaming data".

**Input signals:**
- Named films, studios, actors, streaming platforms, box office numbers, ratings (Rotten Tomatoes / IMDb / Metacritic), production details, release dates.
- Direct quotes from filmmakers, cast, critics, industry analysts.
- Embargo-marked material (often specified with "Do not publish before [date/time]").

**When NOT to use:**
- Studio / agency press release in the agency's own voice → use `pr-press-release`.
- Fan content, aggregation of social-media takes, or non-journalism commentary → not journalism; decline.
- Movie marketing / ad copy → use `mkt-*` skills.
- Pure entertainment industry analysis without news angle (e.g., "here's how the streaming wars work") → use `ops-*` or industry-analysis skills.

---

## Methodology

### Step 0: Defer general workflow to med-news-reporter

Read or have already loaded `med-news-reporter` for: material audit, fact-checking, source-strength tagging, balance principle, media-ethics check, media-literacy self-check. **Do not re-implement those steps here.** This file specializes Steps 1, 2, 3, and adds entertainment-specific Step 7 (PR Provenance Audit).

### Step 1: Classify the entertainment-story sub-type

| Sub-type | Signals | Sub-template focus |
|----------|---------|--------------------|
| **Breaking entertainment news** | Announcement, casting, signing, deal, film wrapped, festival selection, release-date shift | Who, what, when, industry impact; quote from studio / talent |
| **Film / entertainment review** | Embargo date provided, screening attended, pre-release material, evaluative judgment | Embargo compliance; independent viewing; distinction between supplied framing and observed detail |
| **Industry / trend analysis** | Box office patterns, streaming metrics, talent movement, franchise strategy, platform competition | Data sourcing and cross-verification; industry-data literacy red lines |
| **Entertainment profile** | Actor / director / producer profile, career retrospective, behind-the-scenes feature | Access (paid junket? free? negotiated?); disclosure of conditions |

If material spans sub-types (e.g., review + box office data), classify by primary news driver.

### Step 2: Entertainment-specific source vetting & PR-provenance tagging

**Every piece of information must be tagged by its provenance:**

- ❌ Vague: "The film's sweeping cinematography captures..." (where did this judgment come from? the studio press kit? your own viewing?)
- ✅ Specific: "The cinematographer used 140 locations across four countries (per production notes); in the film, the global scope..." (fact + source + observation)
- ✅ Disclosed PR: "The studio calls this 'emotionally intimate'; by contrast, the opening 30 minutes rely on voice-over rather than action..."

**Source tier tagging** (extends med-news-reporter's tiering with entertainment-specific tiers):

| Tier | Examples | Treatment |
|------|----------|-----------|
| **Public record** | Box Office Mojo (US), local grosses (Taiwan: film box office press releases, 電影票房新聞稿), IMDb/RT/Metacritic public scores | Direct citation; no further disclosure |
| **Studio official** | Press release, press junket, studio-provided stills, official production notes | **MUST disclose** ("per studio press materials", "at a studio-hosted screening", "Photo © [Studio]") |
| **Independent critic / analyst** | Freelance film critic, box-office analyst unaffiliated with studio, third-party streaming researcher | Direct quote with affiliation; no special disclosure needed |
| **Talent on record** | Actor interview, director statement, publicist-arranged press call | Must note: any conditions? (approval rights, off-limits topics, paid travel?) |
| **Embargo-marked material** | Press review, critic screening, embargoed press kit | **CRITICAL**: never publish before embargo lift. Note in piece: "review embargoed until [date]" if necessary. |
| **Streaming platform self-report** | Netflix "top 10 hours", Disney+ "accounts engaged", Apple TV+ data (if disclosed) | Always note: platform-reported, not independent verification. Cross-platform comparison invalid. |

### Step 3: Entertainment-specific risk check

Beyond med-news-reporter's general ethics check, add:

1. **Embargo violation**: 
   - Every piece marked with an embargo date is a contract. Breaking it results in blacklist. If material is embargoed until Friday 9am, do not publish Thursday 10pm.
   - If the user asks you to publish before embargo lifts, stop and flag: `[待查證: This material carries an embargo marker until X date/time; violating it gets the outlet blacklisted. Confirm it is cleared for publication?]`.

2. **Actor privacy vs. public figure** (演員隱私 vs 公眾人物):
   - Public figure (named actor, director) has lower privacy expectation BUT not zero. Avoid revealing: home address, family members' identities (esp. minor children), medical details, relationship status (unless already public), workplace schedules that enable stalking.
   - Minor actors (未成年演員): extra protection. The Children and Youth Welfare and Protection Act (兒少法) restricts disclosure. Do not reveal age, school, family details beyond what is necessary for the news.

3. **Portrait rights and publicity stills** (肖像權與宣傳劇照) (publicity images vs. paparazzi):
   - Publicity still (from studio): comes with usage restrictions. Disclose source. Some studios restrict use to "in context of film review" — respect that.
   - Paparazzi photo (of actor on the street): different legal status. Disclose source. Be alert to stalking / harassment overtones.

4. **Criticism vs. personal attack** (評論 vs 個人攻擊):
   - Criticizing a film ("the dialogue fell flat") is fair comment.
   - Criticizing an actor's professional choice ("casting choice felt stiff") is fair comment.
   - Criticizing an actor's appearance ("she looks tired", "he's aged badly") or personal life ("her romance with X is suspicious") crosses into personal attack. High defamation risk + harmful.

5. **Product placement / brand integration disclosure** (置入性行銷揭露):
   - If a character drinks a named brand prominently (and the brand paid for placement or the product was branded in post), disclose it: "Note: contains paid brand integration for [Brand]."
   - If the studio provided a promotional tie-in (e.g. "the film partners with [Fast Food Chain]"), you can cover it as a business story, but mark it clearly.

6. **Audience score vs. critic score** (粉絲評分 vs 評論家評分):
   - Rotten Tomatoes: cite both Tomatometer (critics) and Audience Score. Note: audience score is vulnerable to brigading / review-bombing. If a film is surrounded by controversy, mention that explicitly.
   - IMDb: cite the number and date polled. IMDb scores can shift 0.5 points in hours if a fandom organizes.

### Step 4: PR Provenance Audit (entertainment-specific addition)

Before output, sweep the draft for every non-trivial fact and ask: **"Where did I get this information?"**

For each fact, trace back:
- Is it from a studio press kit or press junket? → Disclose.
- Is it from an independent source (critic, analyst, public data)? → No special disclosure.
- Is it from a publicity photo? → Credit source.
- Is it from an interview? → Was it on-record or with conditions? Disclose conditions if any.
- Is it from streaming platform data? → Note it's self-reported and platform-specific.

If you cannot answer "where did I get this", it stays out of the piece or is marked `[待查證]`.

---

## Output Format

Use the med-news-reporter base format, with these entertainment additions to the meta footer:

```markdown
[Headline / sub-headline / body paragraphs per med-news-reporter]

---

**稿件類型**: 即時娛樂新聞 / 影評 / 產業分析 / 人物專訪
**字數**: approx. XXX
**消息來源層級**: 獨立評論 N / 製作方官方 N / 藝人親訪 N / 串流平台自報 N
**PR 來源揭露稽核**:
- 新聞稿 / 試映會 / 宣傳劇照: ✅ / ⚠️ (列出未揭露的項目)
- Embargo 合規: ✅ / ⚠️ (列出 embargo 日期 + 符合狀況)
- 獨立觀察 vs PR 框架: ✅ / ⚠️ (列出混淆的段落)
**串流平台數據**:
- 來源: ✅ / N/A / ⚠️ (平台自報 vs 獨立研究?)
- 跨平台比較警告: ⚠️ (如果有, 列出不可比之處)
**藝人隱私 / 肖像權**:
- 未成年演員保護: ✅ / N/A / ⚠️
- 隱私邊界: ✅ / ⚠️ (列出敏感揭露)
**名譽 / 評論邊界**:
- 評論 vs 個人攻擊: ✅ / ⚠️ (列出潛在攻擊性字眼)
**待查證事項**: ...
**倫理 / 識讀檢核摘要**: 〔交給 med-news-reporter 的 Step 4-5 footer〕
```

---

## Examples

### Good Example

**Scenario:** User supplies (a) official press materials from a fictional studio (「範例影業」Demo Pictures) announcing 「示範之夜」 Demo Night premiere, including 王大明 (director) and 林小華 (lead actress); (b) a studio-provided still from the film; (c) ticket sales data from 國家電影中心 (National Film and Audiovisual Culture Center); (d) an embargo-marked critic preview from a film-review outlet, embargoed until Friday 2pm; (e) a Rotten Tomatoes link showing 78% critics / 64% audience; (f) platform data from Netflix showing the film in "Top 10" for Taiwan. User asks for a 600-word release-day review piece.

**Analysis:**
1. Step 1: classified as **review** (embargo-marked material, evaluative content) → emphasize independent viewing + embargo compliance.
2. Step 2: source tagging —
   - Studio press materials → disclose in piece ("Per studio materials...") or omit if not independently verified.
   - Photo → disclose source ("Photo © Demo Pictures").
   - Ticket sales → cite 國家電影中心 as source; this is public record.
   - Embargo-marked preview → **CRITICAL**: count the embargo time. If it lifts Friday 2pm and the user wants to publish today (Thursday), flag this; if Friday 5pm, OK to proceed.
   - RT scores → cite both critics (78%) and audience (64%); note audience score can shift.
   - Netflix "Top 10" → note this is self-reported Netflix data; do not compare to other platforms' metrics.
3. Step 3: risk checks —
   - Embargo: confirmed it lifts before the user's desired publish time.
   - Privacy: director and actress are public figures; no undisclosed personal details.
   - Evaluation: review should criticize the film, not the actors' appearance or personal lives.
4. Step 4 (PR Provenance Audit):
   - Opening paragraph draws on independent viewing observation, not studio press kit → no disclosure.
   - If writer uses a description that mirrors studio materials verbatim ("a breathtaking meditation on memory"), mark it: disclose the framing came from studio, or replace with independent description.
   - Photo → include credit line "Photo courtesy of Demo Pictures".
   - RT scores → cite both tiers; note audience score reflects both genuine reviews and possible brigading (if any controversy exists).
5. Output footer: lists embargo status (✅ compliant), RT tiers cited, Netflix data noted as self-reported, studio-provided materials disclosed at article bottom.

Result: Review is publishable without ethics red flags. Reader understands which judgments came from independent viewing vs. studio framing. Embargo is observed. Data sources are disclosed.

### Bad Example

**Scenario:** Same input. Writer produces a piece by (a) opening with "「示範之夜」offers a breathtaking meditation on memory — a testament to 王大明's visionary direction" (verbatim from studio press kit, unmarked), (b) using the studio photo without credit line, (c) citing RT as "critics and audiences praise the film" without mentioning the 14-point gap (78% vs 64%) or the brigading potential, (d) stating the film is "the #1 most-watched film on Netflix globally" (actually it's top 10 in Taiwan; writer invented the "globally" part to match supply PR framing), (e) including intimate details about 林小華's childhood and family (sourced from an old paparazzi interview, not disclosed, borders on privacy breach), (f) publishing the piece Thursday 10am (embargo lifts Friday 2pm — violation).

**What went wrong:**
- (a) Verbatim studio framing unmarked = plagiarism + bias. Even if true, the framing choice (why "visionary" and not "ambitious"?) comes from PR. Must disclose or replace with independent language.
- (b) No photo credit = rights violation and failure to disclose studio origin.
- (c) Hiding the RT score gap is misleading. The gap suggests audience backlash or brigading; reader cannot make informed judgment without seeing it.
- (d) "Globally #1" is invented. Studio "Top 10 in Taiwan" got expanded into "#1 globally". Factual fabrication.
- (e) Undisclosed privacy invasion. 林小華's childhood is personal; including it without her consent and without news relevance crosses the line.
- (f) Embargo violation = blacklist from studio, damages journalist credibility, undermines peer access.

Net: every single item is an entertainment-journalism-specific gotcha that a generic news-reporter skill would not catch.

---

## Gotchas

- **Embargo is a contract, not a suggestion**: Review embargoes (影評 embargo) usually lift 24-48 hours before release; violating one gets you blacklisted by the studio, which affects later interviews and screening access. If the material is marked "Do not publish before 2026-05-02 14:00", observe the time strictly. Publishing even one hour early counts as a violation.
- **The line between "press release" and "independent commentary" lives in the wording**: If a description (e.g., "breathtaking meditation on memory") appears verbatim or near-verbatim in the studio's press release, it came from PR and must be disclosed or replaced. Merely reordering the words ("memory meditation, breathtaking") is still the same PR framing.
- **A publicity still without a rights credit is infringement**: Photos supplied by the studio carry implicit copyright. Always note "Photo © [Studio Name]" or "Promotional still courtesy of...". Omitting the credit is a double failure: infringement plus failure to disclose the PR source.
- **Streaming data cannot be compared across platforms**: Netflix uses watch hours, Disney+ uses accounts engaged, and Apple TV+ usually does not publish detailed figures. When claiming "the most popular film on Netflix", never pair it with "Disney+ also has one in its top 10" — the measurement bases are completely different, and the comparison misleads readers.
- **Rotten Tomatoes audience scores are easy to brigade**: Fans or detractors can vote en masse to move the audience score. When citing it, (a) clearly separate the Tomatometer (critics) from the Audience Score, (b) mention that highly controversial films may be subject to review-bombing, (c) check whether the score has swung noticeably since the publication date.
- **Minor actors are protected under the Children and Youth Welfare and Protection Act (兒少法)**: Taiwan's Children and Youth Welfare and Protection Act restricts disclosure of minors' privacy. Do not reveal a minor actor's real name, school, family members, residence, and the like unless absolutely necessary and with the legal guardian's consent. If studio-supplied material contains such information, proactively remove it.
- **The difference between reviewing the film and attacking the person**: "The script's dialogue feels stilted" is acceptable; "the lead actress's performance is stilted" is also acceptable; but "the lead actress looks exhausted" or "he has visibly aged" crosses into personal attack and carries defamation risk.
- **Product placement must be disclosed**: If a character drinks a name-brand beverage in the film and the brand paid for the placement, the text should carry the note "Note: contains paid brand integration". If the studio has a promotional partnership with a restaurant chain, you may report that business tie-up, but it must be clearly marked as business news rather than content criticism.

---

## References

| File | Purpose | When to read |
|------|---------|--------------|
| `references/sources_and_beats.md` | Entertainment-beat news sources, production companies, streaming platforms, independent critic database (娛樂線消息來源、製片機構、串流平台、獨立評論家資料庫) | Step 2 source vetting |
| `references/glossary.md` | Professional terminology for entertainment / film / box office / streaming (娛樂 / 電影 / 票房 / 串流專業術語) | When unfamiliar terminology appears |
| `references/ethics_and_law.md` | Legal framework for celebrity privacy, portrait rights, minor actor protection, defamation, and product placement (藝人隱私、肖像權、未成年演員保護、名譽侵害、置入性行銷法律框架) | Step 3 risk check |
| `references/pr_vs_news.md` | Handling of junkets / embargoes / studio public materials / conditions on celebrity interviews (Junket / embargo / 製片方公開資料 / 藝人受訪條件的處理) | Step 2-3 PR disclosure |
| `references/industry_data_reading.md` | Judging box office figure credibility, streaming self-report pitfalls, rating-site manipulation, red lines for data comparison (票房數字可信度判讀、串流自報數據陷阱、評分網站操縱、數據比較紅線) | Whenever industry metrics are cited |

Related skills:
- `med-news-reporter` — general news workflow (this skill specializes it)
- `med-culture` — for arts/culture journalism (overlaps on criticism craft, separate beat focus)
- `hum-rhetoric` — frame analysis (useful for detecting PR framing)
- `data-financial-analysis` — box office / revenue deep dives
- `pr-press-release` — for writing press releases (not journalism)

---

## Limitations

- **Jurisdictional scope**: legal references (Children and Youth Welfare and Protection Act (兒少法), Copyright Act (著作權法), portrait rights (肖像權)) reflect Taiwan law. For US (1A + Right of Privacy), UK (Defamation Act 2013), HK contexts, principles apply but statutes differ — substitute jurisdiction-specific references.
- **Does not verify external data**: this skill flags claims that need verification; it does not check live Box Office Mojo, verify streaming numbers, or cross-check RT scores in real-time. Editor must verify or supply.
- **Embargo timing is user's responsibility**: this skill reminds the user of embargo dates in the material; it cannot enforce embargo-aware scheduling at publish time. User (or CMS system) must ensure scheduled posts respect embargo.
- **Not a PR-extraction skill**: if the user wants to convert a press release into news language, use `med-news-reporter` + this skill's Gotchas; this skill does not automate the conversion.
- **Entertainment-news specific**: focuses on film, TV, streaming, and celebrity. Does not cover music journalism, gaming journalism, or broader arts/culture reporting (use `med-culture` for arts/culture).

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
