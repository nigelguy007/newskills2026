---
name: marketing-cro
description: Audits a landing page or offer against AIDA, objection handling, social proof, scarcity and trust signals, returning a 0-100 score, A-F grade and prioritized fixes for conversion. Use when user says 'improve my conversion rate', 'audit my landing page', or 'why is my page not converting'.
version: 1.0.0
agent: claude
triggers:
- improve my conversion rate
- audit my landing page
- why is my page not converting
- optimize my offer page
- cro audit
license: MIT
---

## When to use

- A landing page gets traffic but few sign-ups or purchases
- Checking whether a sales page handles objections and shows proof
- Deciding where to add a guarantee, testimonial or deadline near the CTA

# Conversion Rate Optimization Audit

Audit a landing page or offer for conversion elements: attention, interest,
desire, action, objection handling, social proof, scarcity and trust.
Produces a **0-100 score**, an **A-F grade**, and **prioritized recommendations**.

## Prerequisites

```bash
pip install -r requirements.txt
```

(Or, if the repo is installed as a package: `pip install -e .`)

## Procedure

1. **Run the audit** on the page copy:

   ```bash
   python -m marketing_kit.cli cro "<page copy>" --format json
   ```

   For full pages, save the text and use `--file page.txt`.

2. **Read the output.** `score` is the CRO score; `details` shows which of the
   AIDA stages and persuasion signals are present (`attention_hook`,
   `interest_bullets`, `desire`, `cta_signals`, `objection_handlers`,
   `social_proof`, `scarcity`, `trust_signals`).

3. **Summarize for the user**, ranked highest-severity first:
   - Which AIDA stages are missing or weak.
   - Which persuasion signals (guarantee, proof, urgency, trust) are absent.
   - The concrete fix for each gap.

4. **Offer to apply fixes:**
   - Rewrite the headline/hook (attention).
   - Add 3-5 benefit bullets (interest).
   - Add a guarantee, testimonial, deadline, and security note near the CTA.

5. **Re-run the audit** after changes to confirm the score improved.

## Notes

- The engine scores text, not layout. Mention button placement and page speed
  as layout-level advice alongside the text findings.
- For the wording itself use `marketing-copy`; for analytics use
  `marketing-analytics`.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [FreeAutomation-Tech/claude-marketing-kit](https://github.com/FreeAutomation-Tech/claude-marketing-kit) (commit `323209dc650a`), licensed under **MIT**. The original licence text is in `LICENSES/FreeAutomation-Tech__claude-marketing-kit.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
