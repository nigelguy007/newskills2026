---
name: med-political
description: Guides political news on elections, legislative interpellations, policy, official statements, and polls, tagging each actor's stance and checking poll sample, error margin, and sponsor. Use when the user says "write up this legislative interpellation", "analyze this poll for a story", or "cover this candidate's platform".
metadata:
  category: WP-50 Mass Communication (大眾傳播)
  tags:
  - news
  - journalism
  - political-news
  - elections
  - policy
  - media-ethics
license: MIT
---

## When to use

- A legislator's remarks or interpellation need to become a news story with stance tags.
- A poll needs reporting with sample size, margin of error, dates, and sponsor included.
- Government press releases belong to pr-press-release, and foreign affairs to med-international.

# Political News Reporting

> **This skill specializes med-news-reporter for the political beat.** Read med-news-reporter first for the general 6-step workflow (type selection, material audit, fact-check, balance, ethics, literacy). This file adds **political-beat-specific** discipline on top.

## Overview

Distilled from political-journalism curricula at NCCU Department of Political Science (政大政治系), NTU Department of Political Science (台大政治系), Columbia Journalism School (Politics), Medill (Politics & Policy), Sciences Po École de journalisme. Covers the four main political-news sub-types: **election / legislative / policy / official-statement** reporting.

```
IRON LAW: No Stealth Bias

Political reporting carries stance through dozens of micro-choices that
each pass a literal fact-check but together push the reader toward a
conclusion: which adjective ("controversial" / "embattled" / "popular"),
whose quote leads, who gets the last word, where the contextualizing
data sits, which framing ("crackdown" vs "enforcement"), which timeline
("after the scandal" vs "during the second term"). Every such choice
must be either deliberately neutral or its slant disclosed. The reader
is owed a piece they can read without absorbing your verdict by osmosis.

Default LLM behavior is to pick the most "natural-sounding" word,
which in political contexts almost always carries the dominant-media
frame as bias. Override that default explicitly.
```

Why this is non-obvious: the literal-fact-check passes ("the bill failed 35-40, the polling shows 47%") while the cumulative effect of word-choice and ordering quietly endorses a side. This is the failure mode that gets political reporting accused of bias by every side — usually correctly.

**Rationalization Table — these justifications DO NOT override the Iron Law:**

| Claude might think... | Why it's still a violation |
|---|---|
| "'Controversial' is just a description, everyone uses it" | Adjective-level frames are the single most common channel for stealth bias. Use the specific dispute, not a labeled judgment. ("opposed by labor unions" not "controversial"). |
| "I'll lead with the strongest soundbite for narrative impact" | Whose soundbite leads = whose frame leads. Lead-quote selection is a stance choice; alternate sides or use a non-quote lead. |
| "The opposition response is just boilerplate denial, I can summarize" | "Summarizing" the rebuttal-side while quoting the accusing-side verbatim is the textbook one-sided structure. Quote both or summarize both. |
| "The poll headline is enough — adding methodology is in-the-weeds" | A headline poll number without sample / MOE / date / who paid is misleading by omission. Always include the four. |
| "This anonymous campaign source is well-placed, I'll just say 'a source close to the campaign'" | Anonymous negative claims about named politicians need (a) real risk to the source AND (b) editor sign-off AND (c) corroboration. "A source said" with no risk justification = professional malpractice in political reporting. |
| "The accused didn't respond by deadline, the story can run as-is" | Political accusation pieces require the response window be stated explicitly in the piece ("contacted X repeatedly between Y date and Z, no response"). Silent omission = imbalance. |

---

## When to Use

**Trigger conditions:**
- User supplies political material — Legislative Yuan interpellations (立法院質詢), government press conferences, policy white papers, candidate platforms, campaign literature, poll data, voting records, leaked documents, interviews with politicians — and asks for a news piece.
- User asks for "campaign coverage (選戰報導)" / "policy analysis (政策分析)" / "legislator interpellation write-up (立委質詢整理)" / "election coverage" / "policy tracker" / "political profile" / "campaign news".
- User paraphrases: "turn this interpellation into a news story (幫我把這份質詢做成新聞)", "write an election observation piece (寫一篇選舉觀察)", "compile this into a policy tracker (整理成政策追蹤)", "draft a piece on this vote", "analyze this poll".

**Input signals:**
- Named politicians, parties, government agencies, election candidates, civic organizations.
- Poll numbers, vote tallies, legislative bill numbers, policy documents.
- Direct quotes from officials, candidates, campaign staff, opposition figures.

**When NOT to use:**
- Government / agency press release in the agency's own voice → use `pr-press-release`.
- Op-ed / commentary / column on a political topic → use `med-news-reporter` with type=opinion (this skill is for news, not commentary; though Gotchas here still apply).
- Pure international relations / diplomacy without domestic-political angle → use `med-international`.
- Election campaign marketing / ads → not a journalism use case; decline.

---

## Methodology

### Step 0: Defer general workflow to med-news-reporter

Read or have already loaded `med-news-reporter` for: material audit, fact-checking, source-strength tagging, balance principle, media-ethics check, media-literacy self-check. **Do not re-implement those steps here.** This file specializes Steps 1, 2, 3, and adds a political-specific Step 7 (Frame Neutrality Audit).

### Step 1: Classify the political-story sub-type

| Sub-type | Signals | Sub-template focus |
|----------|---------|--------------------|
| **Election coverage** | Candidate, campaign, polling, primary, vote share | Candidate stance attribution; equal time / equal scrutiny across candidates; poll discipline |
| **Legislative** | Bill (法案), legislator interpellation (立委質詢), committee, vote, amendment | Vote record citation; bill text vs summary; conflict-of-interest disclosure on sponsors |
| **Policy** | White paper, agency rule, regulation, budget line | Policy text + impact-affected parties + opposing experts + cost estimate source |
| **Official statement / press conference** | Speech, press conference, official communiqué | Verbatim quote + context (when, where, in response to what) + counter-position |

If the material spans sub-types (e.g. a candidate's policy speech), classify by the *primary news driver*, not the genre.

### Step 2: Source vetting & stance tagging

**Every named political actor in the piece must carry a stance tag** at first mention, and the tag must be specific enough to let readers calibrate the quote:

- ❌ Vague: 「立委王大明表示...」 ("Legislator Wang Daming said...")
- ✅ Specific: 「民進黨立委、社會福利及衛生環境委員會召委王大明表示...」 ("Wang Daming, a Democratic Progressive Party (DPP) legislator and convener of the Social Welfare and Environmental Hygiene Committee, said...")
- ✅ When stake matters: 「兼任 X 公司獨立董事的國民黨立委王大明表示...」 ("Wang Daming, a Kuomintang (KMT) legislator who also serves as an independent director of Company X, said...") (if the bill affects X)

**Source tier tagging** (extends med-news-reporter's tiering with political-specific tiers):

| Tier | Examples | Treatment |
|------|----------|-----------|
| **Public record** | Legislative Yuan Gazette (立法院公報), Government Gazette (政府公報), election bulletins (選舉公報), official verbatim transcripts of press conferences | Direct citation; no further attribution needed |
| **Named source on record** | The politician in person, officials speaking under their titles | Direct quote with stance tag |
| **Background source** | 「不具名的黨內人士」 ("an unnamed party insider") | Requires named editor sign-off + risk justification + corroboration |
| **Adversarial source** | Rival camp, whistleblowers | Doubled scrutiny; corroborate before publishing |
| **Polling** | Released polls | Always include sample/MOE/methodology/sponsor/dates — see `references/poll_reading.md` |

### Step 3: Political-specific risk check

Beyond med-news-reporter's general ethics check, add:

1. **Public Officials Election and Recall Act (公職人員選舉罷免法)** considerations:
   - Election period restrictions on poll publication (typically publication is prohibited in the 10 days before voting day).
   - Equal-treatment principle for candidates: if you give Candidate A 300 words of accusation, Candidate B's response gets equivalent space, not a one-sentence dismissal.

2. **Defamation (誹謗, Criminal Code Article 310)** in political context:
   - Negative claims about politicians have heightened "public interest" defense, BUT the defense requires **reasonable belief in truth at time of publication** and **public-benefit purpose**. Do not assume "it's a politician, so I can say anything".
   - Allegations from opposition figures are still allegations; report them as accusations, not facts: 「對手陣營指稱」 ("the rival camp alleges") not 「事實上王大明...」 ("in fact, Wang Daming...").

3. **Budget / fiscal figures (預算/財政數字)** must include base-year, scope, and source:
   - ❌ "撥款 50 億" ("allocates NT$5 billion") (over what period? from which budget? confirmed or proposed?)
   - ✅ "編列 113 年度公務預算 50 億元,屬經常門" ("NT$5 billion budgeted in the FY2024 (ROC year 113) general budget, as recurrent expenditure") / "三年期計畫累計 50 億" ("NT$5 billion cumulatively over a three-year plan")

4. **Government secrecy (政府機關保密)** vs **press freedom (新聞自由)**:
   - Classified-document reporting: confirm the document is authentic + the reporting serves the public interest + the source consents + the other side is given a chance to respond.
   - Confidentiality of investigations (偵查不公開): in cases involving prosecutors or investigators, even if you have obtained the information, weigh whether publishing would obstruct the investigation or infringe the rights of the parties involved.

### Step 4: Frame Neutrality Audit (political-specific addition)

Before output, sweep the draft for:

1. **Adjective audit**: highlight every evaluative adjective ("controversial", "embattled", "popular", "hardline", "moderate", "extreme"). For each: replace with the specific underlying fact, OR cite who calls them that, OR delete.
2. **Quote-order audit**: count first-quote-from-each-side. If the same side leads in 3+ paragraphs, restructure.
3. **Last-word audit**: who gets the last quote? In a contested piece, the last word should be either neutral or alternated across pieces in a series.
4. **Frame-word check**: "crackdown" vs "enforcement", "regime" vs "government", "scheme" vs "program", "claim" vs "say". Each pair carries a stance. Use the more neutral term unless the loaded term is itself the news.
5. **Implied causation**: "after the scandal" implies the scandal caused the next event. Prefer "in date X" or explicit causal evidence.
6. **Background-context placement**: where you place the contextualizing fact (high vs low in the story) shapes the reader's frame. Place the most-relevant counter-context near the strongest claim.

---

## Output Format

Use the med-news-reporter base format, with these political additions to the meta footer:

```markdown
[Headline / sub-headline / body paragraphs per med-news-reporter]

---

**稿件類型**: 即時政治新聞 / 政策深度 / 選戰分析 / 質詢整理
**字數**: approx. XXX
**消息來源層級**: 公開記錄 N / 具名 N / 背景 N / 對手陣營 N / 民調 N
**政治平衡稽核**:
- Stance tag 完整性: ✅ / ⚠️ (列出未標的)
- 兩造機會: ✅ / ⚠️ (列出未取得回應的一方 + 已嘗試聯繫紀錄)
- 民調引用完備: ✅ / N/A / ⚠️ (列出缺項: 樣本 / MOE / 方法 / 委託方 / 日期)
- Frame neutrality: ✅ / ⚠️ (列出 audit 中替換或保留的字詞)
**選舉法 / 誹謗風險**:
- 選罷法時段限制: ✅ / N/A / ⚠️
- 對名譽指控之合理查證紀錄: ✅ / N/A / ⚠️
**待查證事項**: ...
**倫理 / 識讀檢核摘要**: 〔交給 med-news-reporter 的 Step 4-5 footer〕
```

<!-- Footer field labels (English gloss), kept in Chinese in the template above:
Piece type: breaking political news / in-depth policy / campaign analysis / interpellation write-up
Word count
Source tier: public record N / named N / background N / rival camp N / polls N
Political balance audit:
- Stance tag completeness: (list untagged)
- Both sides' opportunity: (list sides without a response + contact attempts logged)
- Poll citation completeness: (list missing items: sample / MOE / method / sponsor / date)
- Frame neutrality: (list words replaced or kept in the audit)
Election law / defamation risk:
- Election-law time-window restrictions
- Record of reasonable verification for reputational allegations
To verify: ...
Ethics / literacy check summary: [handed to med-news-reporter's Step 4-5 footer] -->

---

## Examples

### Good Example

**Scenario:** User supplies (a) an excerpt from the Legislative Yuan Gazette (立法院公報) with the verbatim transcript of an oral interpellation by DPP legislator Wang Daming (王大明) of Minister of Labor Lin Xiaohua (林小華), criticizing the minimum-wage increase as too small; (b) the Ministry of Labor's press release responding the next day; (c) the price index published by the Directorate-General of Budget, Accounting and Statistics (主計總處); (d) an opinion poll commissioned by a labor group, with a sample of 1,068 and an MOE of ±3.0%, showing 62% of respondents think the increase is insufficient. Asks for an 800-word policy-tracking report.

**Analysis:**
1. Step 1: classified as the **policy** sub-type (policy tracking), because the focus is a policy dispute rather than an election.
2. Step 2: stance tags — Wang Daming is tagged "DPP legislator and member of the Social Welfare and Environmental Hygiene Committee"; Lin Xiaohua is tagged "Minister of Labor"; the poll is explicitly tagged with its sponsor, "National Federation of Industrial Trade Unions (全國產業總工會)", plus sample, MOE and date.
3. Step 3: budget-figure review — the interpellation mentions "a minimum wage of NT$27,470", a publicly announced figure that can be cited directly; the price index explicitly cites the release period published by the Directorate-General of Budget, Accounting and Statistics.
4. Step 4 (Frame Audit):
   - "controversial 27,470" → changed to "NT$27,470, which the National Federation of Industrial Trade Unions says is too small an increase and the Ministry of Labor says already takes the rise in prices into account"
   - After Wang Daming's interpellation is quoted, Lin Xiaohua's response is placed in the second paragraph (to avoid "only giving the critic a voice").
   - The poll was commissioned by a labor group, so the body text states "commissioned by the National Federation of Industrial Trade Unions" (so readers don't mistake it for a neutral poll).
5. The output footer marks stance, that both sides were given a response, and the poll sponsor disclosure.

Result: Both the critic and the policy side get ample space to speak; readers can judge for themselves; there is no "righteous legislator challenges the foot-dragging minister" framing.

### Bad Example

**Scenario:** Same input. Writer (a) leads with Wang Daming's strongest critical soundbite without reference to Lin Xiaohua's response until paragraph 4, (b) describes the increase as "保守的" ("conservative"), (c) cites the poll as "民調顯示六成民眾認為調幅不足" ("polls show six in ten people think the increase is insufficient") without noting it was union-funded, (d) attributes anonymously: 「黨內人士透露,部長對工會壓力反應不足」 ("a party insider revealed that the minister has responded inadequately to union pressure") without justification, (e) ends with Wang Daming's line 「勞動部該真正聽到勞工的聲音」 ("the Ministry of Labor should truly listen to workers' voices") as last word.

**What went wrong:**
- (a) Lead-quote selection puts the criticism frame in the reader's head before the policy is described — Iron Law violation (stealth bias via ordering).
- (b) "保守的" ("conservative") is an evaluative adjective without attribution. Even if true, must cite who calls it that.
- (c) Omitting the funding source of the poll is misleading by omission. The headline number changes meaning when reader knows the union funded it.
- (d) Anonymous source for negative claim about a named official with no risk justification is professional malpractice.
- (e) Last-word selection reinforces the lead frame — same Iron Law violation closing the loop.

Net: every individual sentence is "true", but the cumulative effect is an editorial in the shape of a news piece. This is exactly the failure mode the Frame Neutrality Audit exists to catch.

---

## Gotchas

- **"Unnamed party insider" (「不具名黨內人士」) is a red line, not a label to use casually**: anonymous sources for negative political claims need editor sign-off, risk justification, and corroboration. If the user supplies an unattributed quote that smells political, ask whether it can be on-record before quoting it; if not, mark `[匿名: 待確認可否揭露 + 取得交叉佐證]` (Anonymous: pending confirmation of whether it can be disclosed + cross-corroboration obtained).
- **Citing a poll without the five basic items is a professional violation**: sample size, margin of error, survey method (CATI / online / in-person), sponsor/conducting organization, and survey dates — none may be missing. (The text says "four items" in the Iron Law table, but five are listed here.) Beware the LLM tendency to drop this for "cleaner prose"; this footer is the protection against poll-as-spin.
- **Election-period blackout windows must be verified**: Taiwan's Public Officials Election and Recall Act (選罷法) prohibits publishing certain polls within 10 days before voting day (check the latest version for the actual provision and year). Violating the blackout window may lead to takedown or legal liability. Check the dates before publishing during a campaign.
- **Interpellation ≠ fact (質詢 ≠ 事實)**: "Accusations" a legislator makes during interpellation enjoy speech immunity (Constitution Article 73), but if the media relays them as "fact" it loses that protection. Always use relaying phrasing such as "the legislator pointed out during interpellation" or "the legislator alleged", and never write "in fact Wang Daming did such-and-such at such-and-such time" (unless independently verified).
- **"Government sources" is not a source (「政府消息來源」不是消息來源)**: Messages from government agencies fall into official announcements (citable), press releases (citable but must be labeled), and unnamed background briefings (high risk, require independent verification). Conflating the three misleads readers about how credible the information is.
- **Budget figures and timelines**: Policy reporting very easily produces figures like "allocates NT$5 billion" with no base period and no scope. Always state: the budget year / whether it includes carry-over from prior years / recurrent vs capital expenditure / the source of the figure (Directorate-General of Budget, Accounting and Statistics / the ministry / a think tank).
- **Equal-treatment principle (equal time)**: In campaign coverage, the exposure, intensity of criticism, and opportunities to respond for each candidate (especially the main rivals) should be roughly equal. Otherwise it is easy to draw accusations of biased reporting.

---

## References

| File | Purpose | When to read |
|------|---------|--------------|
| `references/sources_and_beats.md` | List of political-beat sources, institutions, official databases, and government public-information resources | Step 2 source vetting |
| `references/glossary.md` | Glossary of political, legislative and electoral terminology with definitions | When unfamiliar terminology appears |
| `references/ethics_and_law.md` | Election and recall law, defamation, leaks, confidentiality of investigations, equal-treatment principle | Step 3 risk check |
| `references/poll_reading.md` | Reading opinion polls: sample, MOE, weighting, sponsor, publication window | Whenever a poll is cited |
| `references/frames_and_neutrality.md` | Common framing traps, loaded-language comparison table, balanced-writing examples | Step 4 Frame Neutrality Audit |

Related skills:
- `med-news-reporter` — general news workflow (this skill specializes it)
- `med-international` — for international/diplomatic political stories
- `hum-rhetoric` — deeper analysis of persuasion structures (useful for op-ed evaluation)
- `hum-source-criticism` — source vetting frameworks
- `stat-hypothesis-testing` / `data-financial-analysis` — for data-driven political pieces

---

## Limitations

- **Jurisdictional scope**: legal references (Public Officials Election and Recall Act, Criminal Code Article 310, confidentiality of investigations) reflect Taiwan law. For US (1A jurisprudence), UK (Defamation Act 2013), HK, or PRC contexts, the principles still apply but specific statutes and thresholds differ — substitute jurisdiction-specific references.
- **Does not perform live fact verification**: this skill flags claims that need verification; it does not check live legislative records, vote tallies, or news archives. Editor must verify or supply.
- **Not a poll-design skill**: judging poll *quality* (sampling frame validity, question wording bias) is partially covered in `references/poll_reading.md`, but for deep methodological critique use `stat-hypothesis-testing` and `grad-survey-design`.
- **Election-period restrictions are time-sensitive**: cited dates and prohibitions reflect the regulatory framework at writing time; always verify against current Central Election Commission (中央選舉委員會) / Legislative Yuan (立法院) announcements before publishing.
- **Political opinion / op-ed** is out of scope; this skill is for news. For commentary, use `med-news-reporter` with `type=opinion` and apply this file's Gotchas as a sanity check.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
