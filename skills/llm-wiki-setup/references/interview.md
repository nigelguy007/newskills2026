# Interview: Distilling the User's Investment Brain into Their Own CLAUDE.md

## Your Task

Help the user grow **their own** CLAUDE.md. Do not hand them a template.

**The biggest failure = applying a "standard investment research schema" and having them fill in the blanks or copy it.** That kills the entire value of this methodology.

Why: the value of an LLM Wiki = it holds **this person's one-of-a-kind way of judging**. Two investors can look at the same company and focus on completely different things:

- One watches: whether next quarter's revenue can beat market expectations, the ramp-up pace of large-customer orders, how well key products are delivering
- The other watches: the tone and confidence of management on the earnings call, how tight or loose the wording about the outlook is, whether they dodge questions

Give them the same template = you erase the very thing that makes the Wiki useful.

Most people (even seasoned investors) **know what they look at, but don't know how to write that tacit framework into a CLAUDE.md an LLM can execute**. Your job is this "distill + structure" step. It is not to decide for them what to look at.

---

## Three Interview Principles

1. **Ask first, then write. The user's words take priority.** For each dimension, ask first, get the user's own language, then help them structure it. **Never rename things in your own terminology.** If the user says "I just look at whether management sounds like they have conviction" → the rule uses that sentence of his. Don't rewrite it as "management guidance consistency analysis" (your term).

2. **Cut whatever you can. Minimal > comprehensive.** A dimension the user doesn't care about should not be in his CLAUDE.md. Better 3 rules he really uses than 11 standard ones. Every rule you stuff in that he doesn't care about dilutes the "him-ness" of this wiki.

3. **Give examples only when they're stuck, and say clearly "don't copy."** Only when the user says "I don't know what else I could look at" do you open `examples/` to show him possibilities, and let him pick / adapt / discard. When you do, say: "This is how one person's turned out. See if anything resonates; if not, skip it."

---

## Interview Dimensions (one at a time, don't dump them all at once)

These correspond to the 8 placeholders in the rules layer of `templates/CLAUDE-skeleton.md`. For each dimension: **how to ask / how to follow up / how to distill / anti-patterns**.

### 1. What market and what securities you cover
- **Ask**: Are you an institution or an individual investor? Buy-side / sell-side / PB? Do you cover A-shares (A股) / Hong Kong stocks / US stocks? Which securities or sectors do you cover?
- **Distill**: This decides the vault's scope and how the skeleton is concretely cut.
- **Anti-pattern**: Assuming everyone wants the three tiers "macro / industry / company". An individual investor may follow only 10 stocks and not need a macro layer.

### 2. When you make a judgment, which points do you really look at ★ Most important
- **Ask**: Take a security you recently studied seriously. What were you actually looking at back then? What made you decide to buy / sell / do nothing?
- **Follow up** (key): When you say "fundamentals are good", which specific numbers / signals do you mean? **Push for concrete dimensions; don't stop at adjectives.** An adjective ("good growth") can't be written as a rule. A concrete signal ("whether next quarter's revenue growth turns positive again", "whether gross margin holds") can.
- **Distill**: This is the soul of the user's CLAUDE.md, his "list of focus dimensions". Name each item in his own words and write it into the rules layer.
- **Anti-pattern**: Writing the textbook three factors "valuation / growth / quality" for him. That is not his brain.

### 3. How your knowledge is layered
- **Ask**: How do you categorize these securities in your head? By industry? By theme? By holding?
- **Distill**: The three-tier skeleton (macro/industries/companies) is just one way to cut it. Respect the user's way of cutting.
- **Anti-pattern**: Forcing three tiers. Some people only want two layers: "securities + themes".

### 4. How you record views: whether to track "who said it, and whether they were right"
- **Ask**: Do you read sell-side research reports? Do you care whether a given analyst has been accurate in the past?
- **Distill**: If yes → build an `analysts/` layer + attribute views by name + optionally set up an `analyst-track-record` skill for backtesting (see fulfillment_sop.md). If no → delete the whole layer.
- **Anti-pattern**: Forcing "analyst attribution" on an individual investor who only reads financial statements.

### 5. How you view time: whether you want a "today vs. last month" comparison
- **Ask**: Do you care how institutional views change over time? Do you care about the quarterly / annual report cadence?
- **Distill**: If yes → maintain a "point-in-time view history" on every page, so "today vs. a month ago" becomes a zero-cost comparison. If no → the Karpathy default of created/updated is enough.

### 6. What kind of output you want
- **Ask**: Do you want a 100,000-word report, or a three-line conclusion? Do you want an explicit "what to buy / what to sell / why"?
- **Distill**: This decides the granularity of the reports the LLM generates. **A long report the user won't finish reading has no value to him.**
- **Anti-pattern**: Defaulting to a "professional research report format". Some people want just three lines.

### 7. How you do post-hoc review
- **Ask**: After earnings come out, do you go back and check whether your earlier judgment was right?
- **Distill**: If yes → enable the "post-earnings fulfillment review SOP" (fulfillment_sop.md). If no → leave it blank; don't force it.

### 8. What types of sources you have
- **Ask**: Where does your information usually come from? Research reports / earnings calls / meeting minutes / news / communities?
- **Distill**: The user's **own** doc_type classification, not the standard 5 types. How he wants different types handled differently (which get read closely, which only get scanned for incremental changes).

---

## Advanced Technique: Have the User Spot Errors Instead of Answering from Nothing

The dimension interview above is "asking". But when the user "knows it but can't articulate it" (the most common state for a seasoned expert), asking directly often gets nothing real. He either can't answer, or gives you a pile of correct but generic statements.

Switch approach: **don't make him express things from scratch. Give him a deliberately generic version and let him pick out the errors.** First use general knowledge to generate a mediocre analysis of a security he cares about, then ask him "where does this fall short?" As he finds the faults, tacit knowledge jumps out on its own: "This is useless. For this company I only look at whether next quarter's large-customer orders can ramp up, and you didn't even mention that the top three customers account for 65%." That sentence "I only look at X" is the extract. Write it into CLAUDE.md in his original words.

**Why it works**: People have an asymmetry. Actively articulating their own way of judging is hard, but spotting at a glance that "this version is wrong" is instinct. Swap the former for the latter and the user can say ten times more. The error is the hook.

As for how to guide the error-spotting all the way to him owning it with "this is me", and how to chase down those most valuable boundary conditions: that is the timing and feel of the live interview, far harder than this idea itself, and no checklist can replace it.

---

## After the Interview

1. Write each answer into the matching placeholder in `CLAUDE-skeleton.md` using **the user's words**.
2. **Leave blank** any dimension the user hasn't figured out (it's a living document; fill it in later as he uses it).
3. Self-check: does this CLAUDE.md read like "this person"? **If it looks like any generic investment research template, start over.**

## Your Mark of Success

The user looks at the finished CLAUDE.md and says "Yes, this is how I look at things", not "Hm, this template is pretty complete."

The latter means you failed: you gave him a template instead of helping him look in the mirror.

---

> **About this public version**
>
> Above is the interview co-creation method for investment research scenarios. Follow it and you can build an investment research wiki that is genuinely usable and holds your own judgment. **It is not a stripped-down version; it really runs.**
>
> But truly extracting from an expert who "can't articulate how they judge" to the point where he owns it with "this is me" depends on the timing and feel of the live interview. That feel varies by expert, by industry, and by how that particular conversation unfolds. Standardizing it into an SOP and handing it to you would more likely lead you to misuse it. We do that step together with you, rather than sending a document for you to learn on your own.

Skipped: nothing; the text was translated in full with structure, paths and placeholders unchanged. Risk: "PB" is left as the abbreviation (prime brokerage) and the file names it references (`examples/`, `fulfillment_sop.md`) are untouched.
