---
name: marketing-social
description: Audits a social post for hook strength, platform length fit, hashtags, call to action and engagement, across X, LinkedIn, Instagram, TikTok, Facebook, Threads and Mastodon, returning a 0-100 score, A-F grade and fixes. Use when user says 'review this post', 'improve my tweet', or 'LinkedIn post audit'.
version: 1.0.0
agent: claude
triggers:
- review this post
- improve my tweet
- linkedin post audit
- write a better social post
- is this post good
license: MIT
---

## When to use

- Checking whether a tweet fits the 280-character limit with a hook
- Reviewing a LinkedIn post's opening line and call to action
- Trimming an Instagram or TikTok caption to the platform limit

# Social Media Post Audit

Audit a social post for hook, length, hashtags, CTA and engagement.
Produces a **0-100 score**, an **A-F grade**, and **prioritized
recommendations**.

## Prerequisites

```bash
pip install -r requirements.txt
```

(Or, if the repo is installed as a package: `pip install -e .`)

## Procedure

1. **Run the audit** on the post, naming the platform:

   ```bash
   python -m marketing_kit.cli social "<post text>" --platform x --format json
   ```

   Supported platforms: `x` (280), `linkedin` (3000), `instagram` (2200),
   `tiktok` (2200), `facebook` (63206), `threads` (500), `mastodon` (500).

2. **Read the output.** `score` is the post score; `details` shows
   `length`, `character_limit`, `has_hook`, `hashtag_count`, `has_cta`,
   `emoji_count`, `engagement_question` and `has_link`.

3. **Summarize for the user**, ranked highest-severity first:
   - Hook: does the first 150 characters grab attention?
   - Length: does it fit the platform limit?
   - Engagement: is there a CTA or question?
   - Hashtags: are they restrained and relevant?

4. **Offer to rewrite:**
   - Open with a question, number, or bold claim.
   - Trim to the platform limit and end with a light CTA.

5. **Re-run the audit** after changes to confirm the score improved.

## Notes

- The engine scores text only. Pair with `marketing-copy` for wording polish
  or `marketing-content` for longer LinkedIn articles.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [FreeAutomation-Tech/claude-marketing-kit](https://github.com/FreeAutomation-Tech/claude-marketing-kit) (commit `323209dc650a`), licensed under **MIT**. The original licence text is in `LICENSES/FreeAutomation-Tech__claude-marketing-kit.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
