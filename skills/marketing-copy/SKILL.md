---
name: marketing-copy
description: Audits sales, ad and landing-page copy for clarity, benefit framing, reader address, specificity, call to action and jargon, returning a 0-100 score, A-F grade and prioritized rewrites. Use when user says 'review my copy', 'improve this ad copy', or 'rewrite this landing page copy'.
version: 1.0.0
agent: claude
triggers:
- review my copy
- improve this ad copy
- is my copy good
- rewrite this landing page copy
- make this copy convert better
license: MIT
---

## When to use

- Rewriting vague ad headlines into specific benefit statements
- Checking landing page copy for one clear call to action
- Scoring a draft sales email or pitch paragraph before publishing

# Copywriting Audit

Audit copy for persuasion and clarity. Produces a **0-100 score**, an **A-F grade**,
and **prioritized recommendations** you can hand straight to the user.

## Prerequisites

```bash
pip install -r requirements.txt
```

(Or, if the repo is installed as a package: `pip install -e .`)

## Procedure

1. **Run the audit** on the user's copy:

   ```bash
   python -m marketing_kit.cli copy "<copy text>" --format json
   ```

   For long copy, write it to a file and pass `--file copy.txt`.

2. **Read the output.** `score` is the copy score; `findings` are the issues;
   `details` shows word count, sentence length, benefit/CTA signals.

3. **Summarize for the user**, ranked highest-severity first:
   - What works (strong benefit framing, clear CTA, reader address).
   - What is weak (thin copy, no benefit, missing CTA, vague claims).
   - The concrete rewrite for each item.

4. **Offer to rewrite.** Apply the highest-impact fixes directly:
   - Add a specific benefit and a number.
   - Address the reader with "you".
   - Add one clear call to action.

5. **Re-run the audit** after rewriting to confirm the score improved.

## Notes

- If the copy is under 50 words, the engine flags it as thin — that is expected
  and the fix is expansion, not polish.
- For conversion elements (AIDA, objections, proof, scarcity) use the
  `marketing-cro` skill. For emails use `marketing-email`. For social posts use
  `marketing-social`.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [FreeAutomation-Tech/claude-marketing-kit](https://github.com/FreeAutomation-Tech/claude-marketing-kit) (commit `323209dc650a`), licensed under **MIT**. The original licence text is in `LICENSES/FreeAutomation-Tech__claude-marketing-kit.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
