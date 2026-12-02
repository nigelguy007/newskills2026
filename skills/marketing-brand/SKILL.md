---
name: marketing-brand
description: Audits brand messaging for audience clarity, differentiation, positioning, value framing and buzzword use, returning a 0-100 score, A-F grade and prioritized fixes, and offers positioning-line rewrites. Use when user says 'review my brand messaging', 'improve my positioning', or 'is my value proposition clear'.
version: 1.0.0
agent: claude
triggers:
- review my brand messaging
- improve my positioning
- is my value proposition clear
- brand voice audit
- write a positioning statement
license: MIT
---

## When to use

- Reviewing a homepage or about page for a clear audience and differentiator
- Drafting a positioning line in the form 'We help X do Y by Z'
- Replacing buzzwords with concrete claims in brand copy

# Brand Voice & Positioning Audit

Audit brand messaging for positioning clarity, differentiation, value framing
and tone. Produces a **0-100 score**, an **A-F grade**, and **prioritized
recommendations**.

## Prerequisites

```bash
pip install -r requirements.txt
```

(Or, if the repo is installed as a package: `pip install -e .`)

## Procedure

1. **Run the audit** on the brand copy (tagline, homepage, about page):

   ```bash
   python -m marketing_kit.cli brand --file about.txt --format json
   ```

2. **Read the output.** `details` shows `audience_signals`,
   `differentiation_signals`, `positioning_signals`, `value_signals`,
   `buzzword_count`, `you_count` and `we_count`.

3. **Summarize for the user**, ranked highest-severity first:
   - Is the audience named?
   - Is there a clear differentiator versus the alternative?
   - Is there a positioning statement (audience + outcome + proof)?
   - Is the tone audience-centric or company-centric?
   - Are buzzwords standing in for proof?

4. **Offer to rewrite:**
   - Draft a positioning line: "We help [audience] [outcome] by [differentiator]."
   - Replace buzzwords with concrete, verifiable claims.
   - Re-center copy on the reader ("you").

5. **Re-run the audit** after changes to confirm the score improved.

## Notes

- The engine scores the text you give it. Feed it your real homepage and about
  copy, not just a tagline, for a useful reading.
- Pair with `marketing-copy` to polish the wording once the positioning is set.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [FreeAutomation-Tech/claude-marketing-kit](https://github.com/FreeAutomation-Tech/claude-marketing-kit) (commit `323209dc650a`), licensed under **MIT**. The original licence text is in `LICENSES/FreeAutomation-Tech__claude-marketing-kit.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
