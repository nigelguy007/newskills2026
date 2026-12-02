---
name: lynch-growth
description: 'Applies Peter Lynch-style growth-stock analysis: classifies the company as slow grower, stalwart, fast grower or turnaround, tests the simple story against revenue and balance sheet, checks PEG and returns a Buy, Watchlist or Pass verdict. Use when the user asks about PEG, tenbaggers or invest-in-what-you-know stock ideas.'
invest: ./invest.md
license: MIT
---

## When to use

- Judging a consumer or product-led stock the user already knows
- Checking whether a growth stock's PEG ratio is reasonable
- Writing down what would prove a stock's investment story wrong

# Lynch Growth

Use this skill to apply Peter Lynch-style common-sense growth investing: find understandable companies early, classify the stock type, connect product observation to financial evidence, and monitor whether the story keeps improving.

## When To Use

- Consumer/product-led stock discovery
- Growth stock classification
- PEG and growth runway analysis
- Small/mid-cap compounder review
- Whether a familiar product can become an investable stock

Trigger phrases include `Peter Lynch`, `invest in what you know`, `tenbagger`, `PEG`, `stalwart`, `fast grower`, and `story stock`.

## Process

1. Classify the company: slow grower, stalwart, fast grower, cyclical, turnaround, or asset play.
2. State the simple story in one paragraph.
3. Verify the story with revenue, earnings, unit economics, store/product expansion, and balance sheet.
4. Compare valuation to growth using PEG and conservative assumptions.
5. Define story deterioration signals.

## Output Format

```md
# Lynch View: [Company]

## Verdict
Buy / Watchlist / Story Not Proven / Too Expensive / Pass

## Stock Category
## Simple Story
## Growth Evidence
## Valuation / PEG
## Balance Sheet
## What Would Change The Story
```

## Guardrails

- Do not buy a product you like without checking financials.
- Do not overpay for a good story.
- Do not ignore debt in turnarounds or cyclicals.

## Questflow Use

In Questflow, this skill is best used as a consumer/growth discovery and watchlist module.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [questflowai/investorskills](https://github.com/questflowai/investorskills) (commit `806a5d76db58`), licensed under **MIT**. The original licence text is in `LICENSES/questflowai__investorskills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
