---
name: med-sports
description: Guides sports news pieces (game recaps, athlete profiles, rule changes, injury reports, trades, doping coverage) from box scores, interviews, and official statements, checking stats for era and treating doping claims as allegations. Use when the user says "write up this game", "draft a piece on this injury", or "cover this athlete trade".
metadata:
  category: WP-50 Mass Communication (大眾傳播)
  tags:
  - news
  - journalism
  - sports-news
  - athletics
  - media-ethics
  - sports-governance
license: MIT
---

## When to use

- A box score, game transcript, or player interview needs a recap or feature.
- An injury, trade, or suspension needs coverage that separates team statements from verified facts.
- Betting lines and fantasy picks are outside this skill.

# Sports News Reporting

> **This skill specializes med-news-reporter for the sports beat.** Read med-news-reporter first for the general 6-step workflow (type selection, material audit, fact-check, balance, ethics, literacy). This file adds **sports-beat-specific** discipline on top.

## Overview

Distilled from sports-journalism curricula at Ohio University Scripps, Northwestern Medill, University of Missouri, Arizona State Cronkite, University of Florida, and curricula in athletic governance (CPBL, NBA, IOC, WADA CAS procedures). Covers five main sports-news sub-types: **game/event coverage / athlete profile / league governance / injury/discipline / trade/transaction**.

```
IRON LAW: On-Field Performance ≠ Off-Field Authority

A player's elite on-court statistics are news; the same player's political
opinions, business endorsements, or social claims receive the same source-
vetting and attribution standards as any quoted figure. Do not treat
athletic celebrity as a free pass for unverified off-field claims, and do
not smuggle off-field judgments via on-field framing ("the controversial
striker scored twice" conflates sports fact with off-field stance). Separate
the performance data (verifiable, time-stamped, era-adjusted) from the claim
about what they meant or who they are off the field (requires the same rigor
as any other quoted figure's statement). When stats are accurate but used
to make a character claim, flag it.

Default LLM behavior is to assume athletic fame carries credibility across
domains. Override that assumption explicitly per subject.
```

Why this is non-obvious: sports readers are accustomed to athlete-celebrity conflation in tabloid press. Professional sports journalism must separate statistical fact from interpretive claim — especially when an athlete's behavior (kneeling, endorsement, political statement) is described alongside their game performance. The framing "activist star backhands a critic and scores twice" treats on-field dominance as authority for off-field views. This is the failure mode the Iron Law exists to catch.

**Rationalization Table — these justifications DO NOT override the Iron Law:**

| Claude might think... | Why it's still a violation |
|---|---|
| "The player is famous, so their off-field opinion is newsworthy" | Fame in one domain (athletics) does not confer authority in another (politics, medicine, social policy). Quote them as an athlete-who-happens-to-comment, not as an expert. Verify claims independently. |
| "The coach said it, so it's coaching wisdom, not opinion" | Post-game soundbites are still attributed utterances, not facts. "Coach said X beats Y" ≠ "X beats Y". |
| "These stats prove the athlete is the 'best ever'" — followed by character praise | Stats without era-adjustment and comparable sample size can mislead. "Best ever" requires evidence, not just dominance in a single season or league. Always cite the era and sample. |
| "The injury report is from the team, so it's official" | Team injury reports are PR-filtered. Formal medical disclosures differ from "player is healthy and ready". Cross-check with league medical protocols if significant claim. |
| "The doping allegation is trending on social media / a prominent figure tweeted it" | Unsubstantiated doping allegations are defamatory. Use "allegation", "alleged", "claimed to have violated" (not "is a drug cheat"). Wait for WADA/CAS adjudication or corroboration. |
| "This player's controversial personal life is part of their public story" | Athletes have reasonable privacy expectation for family, mental health, medical info. Distinguish between public acts (on-field, on-camera, tournament) and private life (unless directly relevant to job performance or self-disclosed). |
| "The betting line shows this game is close, so I'll cite it as odds context" | Don't cite sports-betting lines as news sources or "neutral" metrics. Betting companies have financial interest in narrative and line movement. If the story is about betting, disclose the financial relationship. |

---

## When to Use

**Trigger conditions:**
- User supplies sports material — box scores, game transcripts, interview clips, injury updates, rule changes, trade announcements, athlete statements — and asks for a news piece.
- User asks for "game recap", "sports feature", "athlete profile", "league news", "injury report", "trade coverage", "Olympic coverage", or similar.
- User paraphrases: "write an MLB season report", "compile NBA trade news", "turn this game into a news article", "cover this Olympic moment", "draft a piece on this coach's hiring", "write a player interview".

**Input signals:**
- Named athletes, coaches, teams, leagues, games, events, statistics, medical/injury statements.
- Direct quotes from players, coaches, officials, or league representatives.
- Box scores, records, stats, rankings, era context.

**When NOT to use:**
- Gambling/fantasy sports tips (use fin-*; sports betting is a different regulatory domain).
- Team or league marketing material, official promotional content → use `pr-press-release` or `mkt-sports-content`.
- Player agent PR release → use `pr-press-release`.
- Athletic instruction / coaching how-to → use tech-* or domain-specific skill.
- Pure sports business / corporate strategy (M&A, sponsorship deals) → use `biz-*` or `fin-*` (unless the story is "league governing body did X").

---

## Methodology

### Step 0: Defer general workflow to med-news-reporter

Read or have already loaded `med-news-reporter` for: material audit, fact-checking, source-strength tagging, balance principle, media-ethics check, media-literacy self-check. **Do not re-implement those steps here.** This file specializes Steps 1, 2, 3, and adds sports-specific Step 7 (Stats Provenance & Performance-Authority Audit).

### Step 1: Classify the sports-story sub-type

| Sub-type | Signals | Sub-template focus |
|----------|---------|--------------------|
| **Game/event coverage** | Box score, play-by-play, result, player/team performance | Accuracy of stats; era context; avoiding "greatest ever" without qualification |
| **Athlete profile** | Life story, career arc, personality, off-field interests | Distinction between on-field fact and off-field opinion; privacy boundary; consent for personal details |
| **League governance** | Rule change, expansion, labor/CBA, discipline case, playoff format | Official decision source; stakeholder positions (players union, owners, athletes); implementation timeline |
| **Injury/medical** | Player health status, return timeline, surgery, mental health disclosure | Medical privacy law; team vs. public info; degree of disclosure propriety; player consent |
| **Trade/transaction** | Player signed, traded, released, drafted, retired | Contract/deal terms source; bidding competition (if reported); player statement; team official statement |

If the material spans sub-types (e.g. "star player traded due to injury"), classify by the **primary news driver**.

### Step 2: Source vetting & sports-data-specific discipline

**Every statistic or "first time since X" claim must carry provenance:**

- ❌ "The best shooting season in franchise history"
- ✅ "The best 3-point percentage (.485) in the franchise's 25-year history, according to Basketball-Reference and the team's official records, as of 2026"
- ✅ When era matters: "The 0.310 batting average is below his career .320 mark but above the league average of .268 in 2026" (explicit era context)

**Source tier tagging** (extends med-news-reporter's tiering with sports-specific tiers):

| Tier | Examples | Treatment |
|------|----------|-----------|
| **Official league record** | Box scores (NBA.com, MLB.com, CPBL, official league stats), rule book, official standings | Direct citation; note source entity |
| **Third-party verified database** | Baseball-Reference, Basketball-Reference, Sports-Reference, ESPN Stats, PFF (for NFL) | Cite source; note version/update date if material |
| **Team official statement** | Coach quote, team press release, official injury report | Quote directly; label as team-sourced; note any PR filtering |
| **Athlete on-record quote** | Post-game interview, press conference, official statement | Direct quote per med-news-reporter; distinguish from off-hand comment or social media |
| **Analyst / commentator opinion** | Ex-player analysis, sports journalist prediction, coach speculation | Label as analysis/opinion; do not treat as fact |
| **Social media / fan / rumor** | Athlete tweet, player agent leak, beat reporter speculation | Unusable until corroborated; or explicitly flagged as "unconfirmed report" if novel and newsworthy |

### Step 3: Sports-specific risk check

Beyond med-news-reporter's general ethics check, add:

1. **Doping and discipline allegations**:
   - Until WADA/CAS adjudication or formal league charge is filed, use "涉嫌違規" (alleged to have violated) / "藥檢呈陽性" (tested positive, if announced) — NOT "使用禁藥" (uses banned drugs / is a drug cheat). The first is fact; the second presumes guilt.
   - Include investigation timeline: "pending CAS review" / "awaiting formal hearing" / "under independent investigation".
   - Distinguish between player suspension (league imposed) and medical suspension (injury/testing recovery) in headlines.

2. **Injury information and medical disclosure**:
   - Official team statement vs. player-disclosed medical info have different legal weights. Team says "day-to-day" (PR-standard); player says "tore ACL" (medical info they volunteered).
   - Do not speculate on severity or recovery timeline beyond what is officially stated or player-disclosed.
   - Mental health / substance abuse disclosures: treated as medical information with high privacy expectation unless the athlete self-disclosed publicly.

3. **Boundaries of players' private lives**:
   - Athletes are public figures in on-field domain. Off-field: family details, medical conditions, relationship status, sexuality, religious beliefs — require newsworthiness threshold (public act, athlete's own disclosure, or legitimate performance impact).
   - Minors (family members under 18): special protection; do not identify or disclose information without explicit consent.

4. **Sensitivity around betting (Sports Betting Disclosure)**:
   - Do not cite sportsbook odds/lines as "neutral" context or data source. If the story is about betting, disclose the financial interest of betting companies.
   - Allegations of match-fixing / game-rigging: high burden of proof. Use "alleged" until adjudicated. Source must be law enforcement, formal investigation, or credible multi-party corroboration.
   - Player-betting-on-own-sport is a conflict; distinguish from coverage of legal sports betting market (which is news, but disclose its financial/reputational stake).

5. **International competitions & Olympic rules**:
   - Olympic eligibility, IOC sanction status, national federation approval — cite rule source and athlete's current eligibility status.
   - Host country / geopolitical tensions: report neutrally; do not conflate athlete's national identity with political conflict unless explicitly stated by athlete/federation.

### Step 4: Stats Provenance Audit (sports-specific addition)

Before output, sweep the draft for:

1. **"Greatest" / "first" / "only" / "unprecedented" superlatives**: every such claim must cite:
   - The database/source searched (e.g., "according to Baseball-Reference", "per official Olympic records")
   - The scope (e.g., "in franchise history", "since league's 1990 founding", "in this tournament")
   - The era (e.g., "in the shot-clock era" [NBA since 1985], "post-three-point-line adoption" [MLB/baseball comparisons across eras need rule context])
   - Sample size / context (e.g., "in 50+ games", "over a full season, not mid-season pace")

2. **Comparison audit**: 
   - Cross-era comparisons (1980s vs. 2026) require era-adjustment context: rule changes, league expansion, training medicine, analytics adoption, salary cap effects.
   - Cross-league comparisons (MLB vs. NPB, NBA vs. EuroLeague): note league size, competition level, sample differences.
   - ❌ "5 home runs in 10 games is unprecedented" (without era: in which league? which era? which level of play?)
   - ✅ "5 home runs in 10 games is the fastest-ever pace for a debut-season player in CPBL history (since 1990), though early-season pace often regresses over a full season".

3. **Injury-timeline realism**: medical claims should not exceed evidence:
   - ❌ "He'll return in 4 weeks" (without medical source; is this team speculation or team medical staff statement?)
   - ✅ "The team said the player would return in 4 weeks; he ruptured his ACL in the 2nd quarter" (distinguishes team timeline from confirmed injury fact).

4. **Performance-vs.-Context**: 
   - A .350 batting average is a fact; saying it "proves he's the best hitter" requires comparison and era context.
   - If the narrative suggests off-field conclusions (maturity, leadership, mental toughness) from on-field stats, flag it: these are interpretations, not facts.

---

## Output Format

Use the med-news-reporter base format, with these sports additions to the meta footer:

```markdown
[Headline / sub-headline / body paragraphs per med-news-reporter]

---

**Piece type**: Live game coverage / Athlete interview / Trade news / Injury update / League governance
**Word count**: approx. XXX
**Source tiers**: Official records N / Team N / Athlete on-record N / Analysis & commentary N / Rumor N
**Stats audit**:
- "Best / first / never" superlatives: ✅ / ⚠️ (list any with unqualified scope)
- Cross-era comparisons: ✅ / N/A / ⚠️ (list any missing era or rule context)
- Cross-league comparisons: ✅ / N/A / ⚠️ (list any missing league differences)
**Medical / discipline sensitivity items**:
- Doping allegations: ✅ (uses "alleged") / N/A / ⚠️ (list mislabeling)
- Injury information source: ✅ (official) / ⚠️ (team PR / speculation presented separately)
- Player private-life boundary: ✅ / ⚠️ (list details that may cross the line)
- Betting-related: N/A / ⚠️ (if mentioned, whether financial interests are disclosed)
**Items to verify**: ...
**Ethics / literacy check summary**: [Step 4-5 footer handed off to med-news-reporter]
```

---

## Gotchas

- **Writing a doping allegation as settled before WADA rules**: WADA/CAS proceedings can take 2-4 years. Until the case is decided, always use "alleged to have violated anti-doping rules" or "tested positive, pending further testing"; never write "used banned drugs" or "is a drug user". This is the defamation line.
- **"Best across eras" with no era context is misleading**: The NBA three-point line distance has changed, MLB ball elasticity has varied over the years, and batting averages go through inflation and deflation cycles. The same number can mean something 20-30% different in different eras. "Best batting average in history" must state explicitly: relative to that era's league average and contemporaries.
- **Distinguish team PR from a coach's heat-of-the-moment remarks**: A team statement that "the player is in excellent condition and ready to play" is PR. A coach's outburst within 5 minutes of the final whistle ("the opponent's foul was missed, that call was terrible") is usually cooled down the next day. Use "said in the heat of the moment after the game" rather than "strongly criticized", and note the timing.
- **A player's private life / family is not automatically public-figure material**: Even if the player is a star, minor family members, divorce details, and mental health conditions carry a reasonable expectation of privacy. Unless the player made them public or they directly affect on-field performance, they should not be reported.
- **Cross-league claims like "only X has ever done this for team Y" need verification across multiple databases**: Sometimes one database misses part of a team's history (especially minor leagues and overseas leagues). Cross-check against multiple databases.
- **Special protection when reporting on underage athletes**: High school and youth baseball players must be protected under the Children and Youth Welfare law; do not disclose identifying details or the name of their school (unless a parent or the athlete expressly consents).
- **"Game predictions" and "analysis" are different kinds of sources**: The former are betting-oriented guesses; the latter are expert assessments based on known data. Do not conflate them, and do not treat betting lines as a proxy for "market consensus".

---

## References

| File | Purpose | When to read |
|------|---------|--------------|
| `references/sources_and_beats.md` | Sources for sports news, international leagues and databases, Taiwan's sports governance bodies | Step 2 source vetting |
| `references/glossary.md` | Sports statistics terms, calculation formulas, cross-league terminology (ERA/WHIP, TS%/PER, batting average/on-base percentage) | When unfamiliar sports terminology appears |
| `references/ethics_and_law.md` | Player privacy / medical disclosure, doping procedures, Children and Youth Welfare law protections, betting sensitivity, underage athletes | Step 3 risk check |
| `references/sports_data_reading.md` | Advanced vs. traditional stats, sample size, era-adjusted comparisons, small-sample pitfalls | Step 4 Stats Provenance Audit |
| `references/sports_governance.md` | League governance structures (CPBL, MLB, NBA, IOC), collective bargaining agreements, draft rules, transfer rules | When covering league/governance stories |

Related skills:
- `med-news-reporter` — general news workflow (this skill specializes it)
- `med-business` — for sports business / corporate strategy stories (sponsorship, broadcasting rights, franchise valuation)
- `stat-hypothesis-testing` — for statistical claims and era-adjustment rigor
- `hum-source-criticism` — for deeper vetting of sports-data sources and databases

---

## Limitations

- **Does not verify live athletic performances**: this skill flags statistical claims and sources; it does not watch games or verify play-by-play accuracy. Rely on official league box scores and third-party databases.
- **Medical expertise scope**: this skill notes disclosure limits and privacy considerations; it does not make medical judgments. For injury prognosis or medical claims, consult sports-medicine sources or sports-medicine literature.
- **League-specific rules**: CPBL rules, MLB rules, NBA rules, IOC rules differ. This skill notes when to cite rule sources; it does not encode every league's rulebook. Always cite the governing body.
- **Doping adjudication**: WADA/CAS procedures are complex and multi-year. This skill teaches terminology discipline ("alleged" vs. "convicted"), but does not predict case outcomes or legal strategy. Cite case status only as formally announced.
- **Betting regulation**: sports betting is heavily regulated (Taiwan Sports Lottery (台灣運彩), MLB/NBA licensing, UK Gambling Commission, etc.). This skill notes conflict-of-interest and disclosure requirements; it does not provide betting-law advice. When reporting on betting-related stories, consult legal counsel on disclosure obligations.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
