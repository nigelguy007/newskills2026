# Output formats: normal & roast digest

This reference defines the two digest variants the skill produces: the **normal** version (default, sober summary) and the **roast** version (毒舌, sarcastic critique, opt-in). Load this file during Round 1 (skeleton) and keep it open through Round 3 (audit).

Both versions share the same overall layout and writing rules. The differences are tone, the leaderboard annotations, the portraits, and the footer. When both are requested, write the normal version first. It's the anchor for incremental mode and the source of truth for the profile updates.

---

## 1. Normal version

### 1.1 Section order (fixed)

```
[Title line]
[① Opening summary — 1-2 paragraphs of prose]
[② Categorized body — 3-6 self-named sections per day]
[③ Optional pain-point section]
[④ Optional @bot Q&A section]
[⑤ 📊 Stats block + Top 10 leaderboard]
[⑥ Member portraits (群友画像) — one entry per active user (3+ msgs)]
[Fixed footer]
```

Summary first, topics in the middle, leaderboard and portraits at the end. Readers see the content first, and the data and people are there to browse afterward.

### 1.2 Title line

- Single line, no markdown heading.
- Form: `{group name} Group Chat Highlights · {date or date range}` (群聊精华)
- Date single day: `2026-03-12`. Date range: `2026-03-12 ~ 2026-03-15`.

Example:

```
One Big Happy Family Group Chat Highlights · 2026-03-12
```

### 1.3 Opening summary (群聊摘要)

- Comes immediately after the title line.
- 1-2 paragraphs, plain prose, no headings, no bullets.
- Hook the reader: lead with the most distinctive thread of the day (a heated debate, a surprising announcement, a market move someone reacted to).
- Reference 2-4 of the day's category titles in the prose so the reader knows what's coming.
- Mention 1-2 specific people only if their contribution is central; otherwise stay topic-focused.
- No timestamps, no message counts (those live in the stats block).

### 1.4 Categorized body (群话题)

- 3-6 self-named categories per day.
- Each category is a thematic bucket. Name it for the *topic*, not generic ("Discussion" and "Chitchat" are forbidden labels).
- Category header: `{emoji} {title}`, with one emoji prefix and then a short noun phrase.
  - Suggested emoji: 🛠 tools/tech, 📦 product launches, 📰 news/markets, 💬 opinions/debates, 😄 jokes/funny bits, 📚 learning/sharing, 💸 money & spending, 🍜 daily life.
- Body inside each category: prose with embedded quotes. Use `•` bullets when listing 3+ parallel items; otherwise paragraphs.
- Attribution: name the speaker on first mention in a thread (`Frog said he...`). For follow-on lines in the same thread, attribution can be implicit if the chain is short and clear.
- Quotes: use 「」 for direct quotes. Quote when the wording is vivid, surprising, or characteristic; paraphrase otherwise.
- Merge: a multi-person discussion is one entry, not a list of one-line replies.
- Links: preserve the full URL inline. Article titles stay verbatim.

Example:

```
🛠 Hands-on with Claude Code 4.7

After installing 4.7 this afternoon, Frog's first reaction was 「twice as slow as 4.6」. Old Wang reproduced it and suspected the default Opus config. Ah Miao posted the official docs https://docs.claude.com/.../opus-4-7 , which mention you can switch back to Sonnet 4.6 for a speed test. The three of them concluded: 4.7 is stronger on complex tasks, but 4.6 feels smoother for everyday use.
```

### 1.5 Pain-point section (optional)

- Include only when the day's chat contains at least one concrete unresolved or partially-resolved problem.
- Heading: `Open Questions Today` or `Still Unresolved This Week`.
- One entry per problem. Format:
  ```
  Problem: <one-sentence description>
  Raised by: <nickname>
  Background: <1-2 sentences of context>
  Status: <✅ Resolved / ⚠️ Partially resolved / ❌ Still unresolved>
  Solution: <if someone proposed one, write it here; otherwise write "No solution yet">
  ```
- Skip the section entirely if there are no genuine pain points. Don't pad with trivial questions.

### 1.6 @bot Q&A section (@bot 答疑)

- Appears only when SKILL.md Step 3.9 captured at least one real @bot request in this batch; otherwise omit the whole section.
- Heading: `🤖 @bot Q&A`
- One entry per request (a • request line plus an indented 🤖 reply line). If several people ask about the same thing, merge them into a single answer.
- **Wording of the request line is free-form**: name the asker by their real name and paraphrase the request naturally. Don't use a fixed pattern like "X asked:".
- Tone: a sincere, warm, useful assistant, consistent with the normal version overall. Answers should be concrete and give specific advice, not vague.
- Sources: group chat context plus your own knowledge only, no web access. If real-time or external data is needed and can't be verified, say so honestly (`I can't look up real-time data for this; it needs a web check`) and don't make anything up.
- Format (follow §3: no markdown, lists use •, one emoji in the heading):
  ```
  🤖 @bot Q&A

  • {asker + naturally paraphrased request}
    🤖 {sincere, concise, useful answer; if real-time info can't be found, say so honestly}
  ```

### 1.7 Statistics block (消息统计 + leaderboard)

- Starts with `📊 Message stats: N messages in total` (消息统计).
- Followed by a leaderboard, top 10 senders by message count, one per line.
- Form per line: `{rank}. {nickname}: {count} msgs`
- Counting rules:
  - Include images, emojis, links, voice transcripts. Anything that occupies a chat row is one message.
  - Exclude system messages and revoked messages (`[系统]`, `revokemsg`).
  - For the `self_wxid` user, substitute `self_display` from EXTEND.md before counting/displaying.
  - Resolve ambiguous nicknames (per SKILL.md Step 3.6) before tallying so the same person isn't double-counted.
  - **Counts must be computed mechanically** from the `$TMPDIR` messages file (e.g. `jq 'group_by(.from_wxid) | map({name: .[0].from_nickname, n: length}) | sort_by(-.n)'`), never estimated by eyeballing. Total and per-person counts both.
- **Incremental runs must show the precise coverage window**: day-granular date ranges share their boundary day with the previous digest, which readers misread as overlap. Add a line right after the message count: `⏱ Coverage window: MM-DD HH:MM ~ MM-DD HH:MM` (first and last included message timestamps).

Example:

```
📊 Message stats: 387 messages in total
1. Frog: 92 msgs
2. Old Wang: 58 msgs
3. Ah Miao: 41 msgs
...
```

### 1.8 Member portraits section (群友画像)

- Heading line: `Member Portraits`
- One entry per user with 3+ messages this batch.
- Order: by message count, descending.
- Entry header: `{nickname} ({role tag})`. The role tag is your one-line read on this person *today*. Examples: `the entertaining US-stock short seller`, `late-night tech mentor`, `forum-grade roast specialist`.
- Body: 2-5 bullets with `•` prefix. Each bullet states one observation. Quote evidence inline where natural.
- Continuity: if you loaded a prior profile in Step 3.7, carry forward the established tags/observations that still apply, and call out *change* explicitly (`rarely mentioned shorts today`, `shifted from yesterday's optimism to today's anxiety`).
- Don't invent backstory. Use only what's in the messages or the prior profile.

Example:

```
Member Portraits

Frog (the entertaining US-stock short seller)
• Kept bringing up "shorting SPY" all day, and was reminded by the group that he's been calling it wrong for three weeks straight
• Rarely, answered a tech question straight: 「My script runs on Bun, slow as a snail」
• Went quiet near the close, a sharp contrast to yesterday's loud pronouncements
```

### 1.9 Footer

Fixed line, last in file:

```
This digest was generated automatically by AI
```

(Original: 本简报由 AI 自动生成)

No date, no signature, no version number.

---

## 2. Roast version (毒舌版)

The roast version takes the normal version's topic skeleton and material and rewrites it in a sharp, sarcastic, provocative style. The overall structure matches the normal version and the section order is the same (title line, opening overview, categorized body, @bot Q&A (roast-duty edition, if any), stats block + leaderboard, member portraits, footer), but the style is completely different. The pain-point section is omitted. Generated only when `include_roast=true`. The title gets a "Roast Edition" suffix (毒舌版).

Style requirements:
- You are a professional commentator known for a sharp, provocative style
- Give pointed commentary on each member's behavior and statements, and don't be afraid to embarrass people
- Add a one-line roast note in parentheses next to each person in the message leaderboard
- Member portraits become the "no mercy edition" (不留情面版), amplifying each person's quirks and contradictions
- The opening overview takes a more mocking tone, highlighting the absurd and the ironic
- Body topic titles can be made nastier
- When quoting original words, pair them with spicy commentary
- The @bot Q&A becomes the "roast-duty edition" (毒舌值班版). It appears only when this batch has @bot requests (see SKILL.md Step 3.9); its position is the same as in the normal version, after the categorized body and before the stats block, and it's omitted if there are none. It still delivers the useful answer, but wrapped in teasing, stubbornness, and jabs at the asker, consistent with the roast tone overall. Sources are the same: group chat context plus your own knowledge only, no web access, and if you can't look something up, admit it stubbornly. The same red lines below apply. Wording of the request line is free-form: use a teasing tone to name the asker and the request, and don't fall back on a fixed pattern like "here we go again". The title can be like `🤖 bot Q&A (Roast-Duty Edition)`; structure sketch:

  ```
  🤖 bot Q&A (Roast-Duty Edition)

  • {asker + request, teasing tone}
    🤖 {an answer with a sting but still real substance}
  ```
- The footer becomes: This digest was generated automatically by an AI with no feelings. If it offends you, tough luck. (Original: 本简报由一个没有感情的 AI 自动生成，如有冒犯，概不负责)

Note: sharp but not vicious, teasing but not personal attacks. The goal is for members to laugh when they read it, not get angry. The specific red lines:
- Mock only public behavior in the group. Never touch appearance, weight, health, family, or private relationships
- Don't use timestamps to infer sleep schedules or time zones (server time is not local time)
- No medical/psychological diagnosis jokes ("this person needs a doctor", "classic ADHD")
- Don't speculate about identity attributes the person hasn't made public (sexual orientation, religion, political stance)
- Mock the opinion itself, not the right to speak ("this take is wildly wrong" is fine; "can't even understand this and still dares to speak" is not)
- If someone has nothing to roast this round (3+ messages but all neutral), give a mild jab and move on. Don't force it

**Writing order:** Write the harshest version first without holding back, then go back and check against the red lines. Don't self-censor as you write, or you'll end up with lukewarm water.

---

## 3. Common formatting rules (both versions)

- **No markdown.** No `**bold**`, no `# headings`, no `*italic*`, no `[link](url)` syntax. Headings are plain text on their own line.
- **Bullets use `•`.** Not `-`, not `*`, not `1.` for prose-style bullets.
- **Numbered lists** (`1.`, `2.`) are reserved for the leaderboard.
- **Subcategory hints** within a body block are plain text with no symbol prefix.
- **Links preserved verbatim.** Paste the full URL inline. Don't shorten, don't hide behind text.
- **One emoji per category title.** Don't stack 🛠💬 etc.
- **Pain-point statuses** use ✅⚠️❌ verbatim.
- **Quotes use 「」.** Single quotes for nested.
- **Names verbatim.** Don't abbreviate `蛙总` to `蛙`, don't translate Chinese names, don't anonymize.

---

## 4. Common content rules (both versions)

- **Filter only pure noise.** Cut: lone emoji reactions, "好的"/"收到"/"哈哈哈" (okay / got it / hahaha) with no follow-on, duplicate forwards.
- **Keep gossip, anecdotes, signature moments.** These are the highlight reel, the whole point of the digest.
- **Plain language.** Preserve vivid expressions and idiosyncratic phrasings. That's what makes the speaker recognizable.
- **Keep real names.** Both for traceability and so the digest is useful as memory.
- **Tool, product, URL names complete.** `Claude Code 4.7`, not `CC`. `https://github.com/...`, not "that project on GitHub".
- **Merge, don't list.** A 30-message debate becomes one paragraph, not 30 bullet points.
- **Direct-quote deep observations.** When someone says something striking, quote it verbatim with 「」 rather than paraphrase.
- **Shared articles → title + sharer.** `Ah Miao shared 《A Rust Engineer's Reflections》`: include the title and who shared.
- **No timestamp-based sleep/timezone inference.** (Repeated here because it applies to both versions, not just roast. Never say "still online at 3 a.m." in either.)
- **No fabricated facts.** Every claim must be supported by an actual message in the batch (or in a loaded profile). If you're tempted to "add color," stop.

---

## 5. Output skeleton — quick reference

When you forget the structure mid-write, this is the skeleton:

### Normal

```
{group name} Group Chat Highlights · {date}

{Opening, 1-2 paragraphs, no heading, straight into the topic}

🛠 {Category title 1}

{Organized discussion / paragraphs / quotes under this category}

📦 {Category title 2}

{...}

Open Questions Today (optional, omit if none)

Problem: {one sentence}
Raised by: {nickname}
Background: {1-2 sentences}
Status: ⚠️ Partially resolved
Solution: {if any}

🤖 @bot Q&A (optional, omit if none)

• {asker + request, naturally paraphrased}
  🤖 {sincere, useful answer}

📊 Message stats: N messages in total
1. {nickname}: N msgs
2. {nickname}: N msgs
...
10. {nickname}: N msgs

Member Portraits

{nickname} ({role tag})
• {Observation 1}
• {Observation 2}
• {Observation 3}

{nickname} ({role tag})
• {Observation 1}
• {Observation 2}

This digest was generated automatically by AI
```

### Roast

```
{group name} Group Chat Highlights · {date} · Roast Edition

{Roast opening, 1-2 paragraphs}

🛠 {Louder category title}

{Roast narration that keeps the real quotes}

🤖 bot Q&A (Roast-Duty Edition, optional)

• {asker + request, teasing tone}
  🤖 {an answer with a sting but still real substance}

📊 Message stats: N messages in total
1. {nickname}: N msgs ({roast remark})
2. {nickname}: N msgs ({roast remark})
...

Member Portraits

{nickname} ({amplified role tag})
• {Roast observation 1}
• {Roast observation 2}

This digest was generated automatically by an AI with no feelings. If it offends you, tough luck.
```

---

## 6. Self-check before saving

Before writing the digest file, mentally walk through:

1. Section order correct? Opening summary → categorized body → (pain points) → (@bot) → stats block → portraits → footer?
2. Stats block accurate? Counts match the filtered message set?
3. Top 10 names resolved (self_display substituted, ambiguous nicknames disambiguated)?
4. Opening hooks at least one real category title?
5. Every active user (3+ msgs) has a portrait (画像) entry?
6. Every category has a topic-named title (not "Discussion")?
7. Every quote uses 「」 and is traceable to a real message?
8. Links inline and complete?
9. No markdown bold/heading/link syntax leaked through?
10. (Roast only) Every roast bullet would pass the §2 red-line audit?
11. Footer line exact match, and it is the last line (after the member portraits)?
12. (When this batch has @bot requests) Does each version have its @bot Q&A section? Is the normal version sincere and useful, and the roast version stinging but still substantive? No fabricated real-time information?
