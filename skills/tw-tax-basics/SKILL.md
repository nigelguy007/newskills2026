---
name: tw-tax-basics
description: 'Explains Taiwan''s core taxes: business tax (5% VAT, filed bimonthly), corporate income tax (20%, annual), withholding on payments to individuals and foreign vendors, filing calendar and startup incentives. Use when asking what tax a Taiwan company owes, filing deadlines, or whether startup tax breaks apply.'
metadata:
  category: WP-05 Taiwan Startups (台灣創業)
  tags:
  - taiwan
  - tax
  - corporate-tax
  - startup
license: MIT
---

## When to use

- Asking how much business tax or corporate income tax a Taiwan company owes
- Looking up bimonthly VAT or annual 營所稅 filing deadlines
- Checking withholding on payments to a foreign SaaS vendor or contractor

# Taiwan Tax Basics

## Framework

```
IRON LAW: Three Taxes Every Taiwan Business Must Know

1. 營業稅 (Business Tax / VAT): 5% on sales, filed bimonthly
2. 營利事業所得稅 (Corporate Income Tax): 20% on profit, filed annually
3. 扣繳 (Withholding Tax): Withheld at source on payments to individuals/foreigners

Missing any filing deadline triggers penalties. Set up calendar reminders
for ALL filing dates at company registration.
```

### Tax Calendar

| Tax | Rate | Filing Frequency | Deadline |
|-----|------|-----------------|----------|
| Business Tax (營業稅, VAT) | 5% | Bimonthly | 15th of following odd month (Jan 15, Mar 15, May 15...) |
| Corporate Income Tax (營所稅, CIT) | 20% | Annual | May 1-31 (for prior year) |
| Interim CIT Payment (暫繳) | 50% of prior year | Annual | September 1-30 |
| Withholding (扣繳) | Varies | Monthly + annual | 10th of following month; annual filing by Jan 31 |
| Individual Income Tax (個人綜所稅) | Progressive 5-40% | Annual | May 1-31 |

### Corporate Income Tax (營所稅)

```
Taxable Income = Revenue - Cost of Goods Sold - Operating Expenses - Non-operating Deductions
Tax = Taxable Income × 20%

Special cases:
- Taxable income ≤ NT$120,000: tax-free
- NT$120,001 ~ NT$500,000: half rate applied on amount exceeding $120K
- > NT$500,000: full 20% rate
```

**Common deductions**:
- Employee salaries and benefits
- Rent, utilities, office expenses
- Depreciation on fixed assets
- R&D expenses (additional 200% deduction under the Statute for Industrial Innovation (產創條例))
- Bad debt (with proper documentation)

### Business Tax (營業稅 / VAT)

| Transaction | VAT Treatment |
|------------|--------------|
| Domestic sales | Charge 5% → collect from buyer → remit to government |
| Domestic purchases | Pay 5% → claim as input tax credit |
| Export sales | Zero-rated (0%) — can still claim input credits |
| Import purchases | Pay 5% at customs → claim as input credit |

**Filing**: Net VAT = Output tax (collected) - Input tax (paid). If negative (more input than output), get a refund.

### Withholding Tax (扣繳)

| Payment Type | Resident Rate | Non-Resident Rate |
|-------------|-------------|------------------|
| Salary | 5% (if monthly > certain threshold) | 6-18% |
| Professional service fees | 10% | 20% |
| Rent | 10% | 20% |
| Dividends | Included in personal income | 21% |
| Royalties | 10% | 20% |
| Interest | 10% | 20% |

### Startup Tax Incentives

| Incentive | What It Does | Who Qualifies |
|-----------|-------------|--------------|
| R&D investment tax credit under the Statute for Industrial Innovation (產創條例 R&D 投資抵減) | 15% of R&D spend as tax credit (or 10% over 3 years) | Companies with qualifying R&D activities |
| Angel investor tax deduction (天使投資人減稅) | Individual investors can deduct up to NT$3M from income | Investment in startups < 2 years old, held 2+ years |
| Employee stock options (員工認股權, ESOP) | Deferred taxation on stock options until exercise | Companies issuing employee stock options |
| Small-scale CIT exemption (營所稅 小規模免稅) | Taxable income ≤ NT$120K exempt | Very small businesses |

## Output Format

```markdown
# Taiwan Tax Assessment: {Company}

## Tax Obligations
| Tax | Applicable? | Rate | Next Filing |
|-----|-----------|------|------------|
| Business Tax (營業稅) | Y/N | 5% | {date} |
| Corporate Income Tax (營所稅) | Y/N | 20% | {date} |
| Withholding (扣繳) | Y/N | varies | {date} |

## Estimated Tax Liability
| Tax | Estimated Amount | Notes |
|-----|-----------------|-------|
| Business Tax, net (營業稅) | NT${X}/bimonth | Output - Input |
| Corporate Income Tax (營所稅) | NT${X}/year | Revenue - Expenses × 20% |

## Available Incentives
| Incentive | Eligible? | Estimated Benefit |
|-----------|----------|------------------|
| {incentive} | Y/N | NT${X} |

## Action Items
1. {immediate tax action needed}
```

## Gotchas

- **Business Tax (營業稅) and Corporate Income Tax (營所稅) are different taxes**: Business Tax is VAT on transactions (5%). Corporate Income Tax is the tax on profit (20%). Both are required. Don't confuse them.
- **Input VAT requires a uniform invoice (統一發票)**: You can only claim input tax credits with a proper uniform invoice. Receipts (receipt, 收據) from non-registered vendors don't count.
- **Foreign service payments**: Paying a foreign SaaS provider (AWS, Google, etc.)? You must withhold 20% tax and report it, unless a tax treaty applies. Many startups miss this.
- **Transfer pricing for cross-border**: If you have related-party transactions with overseas entities, transfer pricing rules apply. Document arm's-length pricing.
- **This is educational guidance, not tax advice**: Taiwan tax law is amended frequently. Consult a licensed CPA (certified public accountant, 會計師) for specific tax situations and filings.

## References

- For e-invoice system, see the tw-einvoice-guide skill
- For detailed CIT deduction rules, see `references/cit-deductions.md`

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
