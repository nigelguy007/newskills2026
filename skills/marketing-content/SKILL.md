---
name: marketing-content
description: Audits a blog post or article for depth, title strength, headings, bullets, call to action and freshness, returning a 0-100 score, A-F grade and prioritized fixes. Use when user says 'review my blog post', 'improve this article', or 'optimize this post'.
version: 1.0.0
agent: claude
triggers:
- review my blog post
- improve this article
- is my content good
- content marketing audit
- optimize this post
license: MIT
---

## When to use

- Checking whether a blog post is long enough for its topic
- Adding headings, bullets and a closing call to action to an article
- Re-running the audit after edits to confirm the score improved

# Content Marketing Audit

Audit a blog post or article for depth, structure, focus, call-to-action and
freshness. Produces a **0-100 score**, an **A-F grade**, and **prioritized
recommendations**.

## Prerequisites

```bash
pip install -r requirements.txt
```

(Or, if the repo is installed as a package: `pip install -e .`)

## Procedure

1. **Run the audit** on the article:

   ```bash
   python -m marketing_kit.cli content --file article.md --format json
   ```

   The first line is treated as the title; headings are markdown `#` lines.

2. **Read the output.** `score` is the content score; `details` shows
   `word_count`, `title_length`, `heading_count`, `bullet_count`,
   `cta_signals`, `freshness_signals` and `top_keywords`.

3. **Summarize for the user**, ranked highest-severity first:
   - Depth: is it long enough for the topic (800+ words)?
   - Structure: headings and bullets for scannability.
   - Marketing: a clear CTA, freshness signals, related next steps.

4. **Offer to apply fixes:**
   - Expand thin sections with examples and data.
   - Add H2 sections and a closing CTA.
   - Add the year or "updated" date.

5. **Re-run the audit** after changes to confirm the score improved.

## Notes

- The engine scores marketing effectiveness, not SEO. For ranking-oriented
  checks pair this with the `claude-seo-kit` `seo-content` skill.
- Top keywords shown in `details` help you spot whether the post stays on one
  topic.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [FreeAutomation-Tech/claude-marketing-kit](https://github.com/FreeAutomation-Tech/claude-marketing-kit) (commit `323209dc650a`), licensed under **MIT**. The original licence text is in `LICENSES/FreeAutomation-Tech__claude-marketing-kit.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
