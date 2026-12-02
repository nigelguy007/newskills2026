---
name: marketing-email
description: Audits a marketing email for subject line strength, preview text, personalization, call to action, unsubscribe link and spam-trigger words, returning a 0-100 score, A-F grade and prioritized fixes. Use when user says 'review my email', 'improve this newsletter', or 'write a better subject line'.
version: 1.0.0
agent: claude
triggers:
- review my email
- improve this newsletter
- is my email good
- email marketing audit
- write a better subject line
license: MIT
---

## When to use

- Tightening a subject line into a specific, personal hook
- Checking a newsletter for a missing unsubscribe link
- Reviewing a drip email for spam-trigger phrasing or all-caps text

# Email Marketing Audit

Audit an email for subject line, preview, personalization, CTA, deliverability
and spam-risk. Produces a **0-100 score**, an **A-F grade**, and
**prioritized recommendations**.

## Prerequisites

```bash
pip install -r requirements.txt
```

(Or, if the repo is installed as a package: `pip install -e .`)

## Procedure

1. **Format the email** with a `Subject:` line on its own line, then the body:

   ```
   Subject: Save 30% on your next order today

   Hi there, your exclusive discount is waiting. Claim it now.
   Unsubscribe anytime.
   ```

2. **Run the audit:**

   ```bash
   python -m marketing_kit.cli email --file email.txt --format json
   ```

3. **Read the output.** `details` shows `subject`, `subject_length`,
   `subject_power_words`, `cta_signals`, `has_unsubscribe`,
   `body_personalization`, `spam_word_hits`, and `all_caps_ratio`.

4. **Summarize for the user**, ranked highest-severity first:
   - Subject length and hook strength (30-50 characters is ideal).
   - Whether the body has one clear CTA.
   - Whether an unsubscribe link is present (legally required).
   - Spam-trigger words or ALL CAPS that hurt deliverability.

5. **Offer to rewrite:**
   - Tighten the subject line to a specific, personal hook.
   - Add one primary CTA and remove spam-trigger phrasing.

6. **Re-run the audit** after changes to confirm the score improved.

## Notes

- A missing unsubscribe link is flagged as a legal/compliance warning
  (CAN-SPAM and GDPR).
- For the CTA wording itself, pair with `marketing-copy`.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [FreeAutomation-Tech/claude-marketing-kit](https://github.com/FreeAutomation-Tech/claude-marketing-kit) (commit `323209dc650a`), licensed under **MIT**. The original licence text is in `LICENSES/FreeAutomation-Tech__claude-marketing-kit.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
