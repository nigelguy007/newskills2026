---
name: tw-startup-legal
description: 'Guides Taiwan company setup: choosing among sole proprietorship, limited company and company limited by shares, the MOEA name check, capital verification, registration steps and the 統一編號 tax ID. Educational guidance only. Use when starting a business in Taiwan or comparing 行號 with 股份有限公司.'
metadata:
  category: WP-05 Taiwan Startups (台灣創業)
  tags:
  - taiwan
  - startup
  - legal
  - company-registration
license: MIT
---

## When to use

- Choosing between a sole proprietorship and a company limited by shares
- Walking through company registration, capital verification and the 統編
- Listing post-registration tasks such as bank account, tax registration and invoicing

# Taiwan Company Registration & Legal Setup

## Framework

```
IRON LAW: Entity Type Determines Everything Downstream

The choice between a sole proprietorship (行號), a limited company (有限公司), and a
company limited by shares (股份有限公司) determines: liability exposure, tax
treatment, fundraising ability, and exit options. This decision is hard to
reverse — choose based on your 3-5 year plan, not just today's simplicity.
```

### Entity Type Comparison

| Feature | Sole Proprietorship (行號) | Limited Company (有限公司) | Company Limited by Shares (股份有限公司) |
|---------|----------------|--------------|------------------|
| Liability | Unlimited personal | Limited to capital | Limited to capital |
| Min. capital | None (but need proof) | No minimum (since 2018) | No minimum (since 2018) |
| Shareholders | 1 person | 1+ (no maximum) | 2+ (or 1 for gov't/corp shareholder) |
| Fundraising | Cannot issue shares | Limited (no public offering) | Can issue shares, convertible notes, ESOP |
| Tax | Personal income tax | Corporate tax 20% | Corporate tax 20% |
| Best for | Freelancers, side projects | Small teams, lifestyle businesses | Growth startups, seeking investment |

### Registration Process (Company Limited by Shares)

**Phase 1: Pre-Registration (1-2 weeks)**
1. Choose company name → search on the Ministry of Economic Affairs (MOEA) Company Name Pre-Check System (經濟部公司名稱預查系統) (must be unique)
2. Prepare Articles of Incorporation (公司章程)
3. Open a bank escrow account (preparatory office account, 籌備處帳戶) and deposit capital
4. Obtain capital verification from a CPA (會計師資本額查核)

**Phase 2: Company Registration (1-2 weeks)**
5. Submit to the Ministry of Economic Affairs (經濟部, MOEA) for company registration → get Unified Business Number (統一編號, Tax ID)
6. Register with the local Commerce Department (商業處) for business registration
7. Register with the National Taxation Bureau (國稅局) for tax filing obligations
8. Register with the Bureau of Labor Insurance (勞保局) for labor insurance (if hiring)

**Phase 3: Post-Registration (ongoing)**
9. Open company bank account (with the Unified Business Number, 統編)
10. Set up accounting system (account books, 帳冊)
11. Register for e-invoice if B2C (see tw-einvoice-guide)
12. Apply for relevant permits (food, medical, financial services have additional requirements)

### Key Documents Needed

| Document | Purpose | Where to Get |
|----------|---------|-------------|
| Articles of Incorporation (公司章程) | Defines company structure, rules | Draft with lawyer or use template |
| Shareholder Consent Form (股東同意書) | Shareholder consent for formation | Signed by all shareholders |
| Director Acceptance Form (董事願任同意書) | Director acceptance | Signed by directors |
| CPA Capital Verification Report (會計師資本額查核報告) | Capital verification | CPA firm |
| Company Incorporation Registration Form (公司設立登記表) | Registration application | MOEA website |

### Common Startup Legal Tasks

| Task | When | Estimated Cost |
|------|------|---------------|
| Company registration | Day 1 | NT$5K-15K (DIY) or NT$15K-30K (via accountant) |
| Trademark registration (TIPO) | Within first 3 months | NT$3K filing fee + NT$10K-20K if using agent |
| Employment contract template | Before first hire | NT$5K-15K (lawyer draft) |
| Privacy policy (PDPA compliance) | Before collecting user data | NT$5K-10K (lawyer draft) |
| Shareholder agreement | Before accepting investment | NT$20K-50K (lawyer draft) |

## Output Format

```markdown
# Taiwan Startup Legal Checklist: {Company Name}

## Entity Selection
- Recommended type: {行號 / 有限公司 / 股份有限公司}
- Rationale: {why this fits the user's situation}

## Registration Checklist
- [ ] Company name pre-check (經濟部)
- [ ] Articles of Incorporation drafted
- [ ] Capital deposited + CPA verification
- [ ] Company registration (統編 obtained)
- [ ] Tax registration (國稅局)
- [ ] Labor insurance registration (if hiring)
- [ ] Business bank account opened

## Estimated Timeline & Cost
| Step | Timeline | Cost |
|------|----------|------|
| {step} | {days/weeks} | NT${X} |

## Next Steps
1. {immediate action}
```

## Gotchas

- **The Unified Business Number (統一編號) is your identity**: The 8-digit Unified Business Number (統編) is used for everything — tax filing, invoicing, contracts, bank accounts. Get it first, then set up everything else.
- **Capital verification is a one-time check**: A CPA verifies capital at registration. After that, the money can be used for business operations. You don't need to keep it sitting in the bank.
- **Foreign founders**: Non-ROC nationals can register companies but need an Alien Resident Certificate (居留證, ARC) or Alien Permanent Resident Certificate (APRC), and there are additional MOEA investment approval requirements.
- **Address matters**: The registered address determines which tax office you deal with. Using a virtual office is legal but may trigger more scrutiny.
- **This is educational guidance, not legal advice**: Taiwan company law is complex. Consult a licensed accountant (會計師) or lawyer (律師) for specific situations.

## References

- For tax obligations after registration, see the tw-tax-basics skill
- For e-invoice setup, see the tw-einvoice-guide skill

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
