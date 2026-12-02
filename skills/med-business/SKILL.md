---
name: med-business
description: Guides news writing on finance stories (earnings, IPO and M&A, regulation, trends) from filings, transcripts, and investor material, requiring each figure to carry its period, scope, source, and confidence. Use when the user says "write an earnings story from this transcript", "turn this SEC filing into news", or "compile IPO news".
metadata:
  category: WP-50 Mass Communication (大眾傳播)
  tags:
  - news
  - journalism
  - business-news
  - finance-news
  - earnings
  - financial-reporting
license: MIT
---

## When to use

- Earnings results, guidance, or an investor-conference transcript needs a news piece.
- An IPO, merger, or acquisition announcement needs coverage with every figure sourced and labeled.
- Press releases go to pr-press-release, and investment advice goes to fin-investment-thesis.

# Business & Finance News Reporting

> **This skill specializes med-news-reporter for the business beat.** Read med-news-reporter first for the general 6-step workflow (type selection, material audit, fact-check, balance, ethics, literacy). This file adds **business-beat-specific** discipline on top.

## Overview

Distilled from financial-journalism curricula at the Department of Journalism at National Chengchi University (NCCU, 政大新聞系), the Graduate Institute of Journalism at National Taiwan University (NTU, 台大新聞研究所), Columbia Journalism Review (Business Desk), Medill (Business Journalism), CUNY Newmark, Reuters Institute. Covers the four main business-news sub-types: **earnings / IPO-M&A / regulatory-policy / industry-trend** reporting. Core mandate: every financial figure must trace to base period, scope (consolidated vs standalone; domestic vs group), source (CFO statement / Market Observation Post System, MOPS (公開資訊觀測站) / analyst estimate), and confidence level (audited vs preliminary vs forecast). The non-obvious failure is when the literal number is correct but the missing context lets readers compare apples-to-oranges.

```
IRON LAW: Numbers Need Stewardship

Every financial figure in the piece — revenue, EPS, growth rate, margin,
valuation multiple — must explicitly carry FOUR metadata tags: (a) BASE
PERIOD / FISCAL YEAR (e.g., "ROC Year 113 consolidated statements"), (b) SCOPE (consolidated
vs individual; domestic vs group; operating vs including-financial gains),
(c) SOURCE (CFO statement / MOPS / analyst consensus / research
report), and (d) CONFIDENCE (audited / preliminary / forward-looking).
Without all four, the figure is marked [to be verified] or omitted. Default LLM
behavior is to drop context for "cleaner prose" or assume implied scope
— this suppresses that default by requiring explicit stewardship. The
reader cannot infer scope from a number alone; ambiguity is not efficiency.
```

Why this is non-obvious: a headline "Company posts record 5B EPS" is technically true (audited, consolidated, 2025 FY) but sounds miraculous without the context that it's 50% higher than last year due to a one-time merger gain, not operating performance. When readers hear "record EPS", they assume baseline comparable operating earnings — a fundamental mismatch. Stewardship audit catches this by forcing every number to carry its scope flags.

**Rationalization Table — these justifications DO NOT override the Iron Law:**

| Claude might think... | Why it's still a violation |
|---|---|
| "EPS growth was 30%, that's the key number, we don't need to explain consolidated vs individual" | Scope ambiguity is the #1 source of misleading financial journalism. The reported-to-media EPS (often consolidated, including one-time items) differs from operating EPS. Both numbers are "true"; omitting the qualifier lets readers confuse them. |
| "The press release says revenue grew 15%, I'll use that without checking if it's year-over-year or 2-year stack" | Base-period ambiguity is a gotcha. Always verify: Is 15% versus prior-year Q2 or full year? Is the comparison to the same period in ROC Year 113 or year-to-date? Mismatched bases are the #2 error. |
| "Analyst estimates are just opinions, not facts, so I can soften them as 'expected' instead of marking them as forecasts" | Analyst consensus is market material — forecast signals must be clearly marked as such. When you write 'expected to grow', readers hear 'will grow'. Use 'X firm projects' / 'consensus estimate' to signal uncertainty. |
| "The company's price-to-earnings ratio (本益比) of 12 is reasonable, so I can describe it as 'fairly valued' " | P/E is a metric, not a judgment. "Fairly valued" requires comparison to peer multiple, historical average, or growth rate context. The bare number 12× is incomplete. Omit judgment or add comparison. |
| "I'll round the margin from 24.3% to 'about 24%' for readability" | Rounding financial figures obscures precision. Use the reported number or mark as [estimated]. Readers trust journalists with numbers; small rounding is still fabrication. |
| "Market cap of 2.5T NT$ is big, readers don't need to know the share price and shares outstanding" | Implied scope: are we talking market cap at close? Intra-day? Converted at what exchange rate if international? Stating the date and share price (+count) lets readers verify and understand concentration risk. |

---

## When to Use

**Trigger conditions:**
- User supplies financial material — earnings reports, investor-conference (法說會) transcripts, prospectuses, investor presentations, SEC EDGAR filings, IPO prospectuses, material information announcements (重大訊息), M&A announcements — and asks for a news piece.
- User asks for an "earnings-season story" / "IPO news" / "M&A analysis" / "regulatory interpretation" / "industry trend report" / "earnings story" / "M&A coverage" / "regulatory impact piece".
- User paraphrases: "turn this earnings report into a news story", "how do I write up an investor conference", "what are the highlights of this SEC filing", "organize this into a market analysis", "write a piece on industry developments".

**Input signals:**
- Named companies, financial metrics (revenue, EPS, margin, P/E, ROA, EBITDA), fiscal periods, accounting bases.
- Earnings transcripts, investor presentations, regulatory filings, MOPS announcements, analyst reports.
- Direct quotes from CFO, investor-relations staff, analysts, regulators.

**When NOT to use:**
- Company press release in the company's own voice → use `pr-press-release`.
- Investment thesis or buy/sell recommendation → use `fin-investment-thesis`.
- Marketing copy promoting a stock / fund / investment product → use `mkt-*`.
- General economic news without company-specific angle → use `med-news-reporter` (not this beat).

---

## Methodology

### Step 0: Defer general workflow to med-news-reporter

Read or have already loaded `med-news-reporter` for: material audit, fact-checking, source-strength tagging, balance principle, media-ethics check, media-literacy self-check. **Do not re-implement those steps here.** This file specializes Steps 1, 2, 3, and adds a business-specific Step 4 (Number Provenance Audit).

### Step 1: Classify the business-story sub-type

| Sub-type | Signals | Sub-template focus |
|----------|---------|--------------------|
| **Earnings / quarterly results** | Fiscal quarter/year, earnings season, revenue/EPS/margin metrics, guidance, CFO commentary | Revenue scope (consolidated?); one-time items segregation; YoY/QoQ base-period clarity; FX impact disclosure |
| **IPO / M&A** | Initial public offering, merger, acquisition, spin-off, share buyback, capital raise | Valuation methodology; deal structure (all-stock / cash / mixed); regulatory approval status; pro-forma scope |
| **Regulatory / policy** | Financial Supervisory Commission (FSC, 金管會) announcements, central bank decisions, Securities and Exchange Act (證券交易法) amendments, accounting-standard changes, regulatory fines | Regulatory text source; impact on multiple companies or industry-wide; timeline for enforcement |
| **Industry trend** | Market shifts, competitor moves, supply-chain changes, sector rotation, technology disruption | Competitive positioning; addressable-market context; historical parallel (if claimed cyclical) |

If material spans sub-types (e.g., an earnings call with M&A announcement), classify by the **primary news driver**.

### Step 2: Source vetting & financial credibility

**Every number must carry four metadata flags:**

1. **Base period** — "ROC Year 113" / "ROC Year 113 Q2" / "cumulative Jan–Jun" / "FY2026" (date ambiguity kills credibility)
2. **Scope** — consolidated (合併報表) vs individual/standalone (個體/個別); domestic vs international; continuing operations vs including discontinued operations; recurring (operating income) vs including non-operating items (non-operating/financial gains)
3. **Source** — CFO statement (audited) / MOPS preliminary / analyst consensus / research firm estimate / internal forecast
4. **Confidence** — audited / unaudited / preliminary / projected or forward-looking (include risk disclaimer)

**Source tier tagging** (extends med-news-reporter's tiering with financial-specific tiers):

| Tier | Examples | Treatment |
|------|----------|-----------|
| **Official disclosure** | MOPS, SEC EDGAR, company-filed annual/quarterly reports, CFO statement | Direct citation; audited flag clearly marked |
| **Investor-facing material** | Earnings transcript, investor presentation, guidance, earnings call Q&A | Label as "company guidance" / "CFO stated"; distinguish from audit attestation |
| **Research / analyst** | Sell-side reports, consensus estimates, analyst downgrades | Always disclose analyst's firm name, rating (buy/hold/sell), if stock held. State "consensus estimates" if multiple firms |
| **Market data** | Price, trading volume, index levels, analyst-consensus tickers | Timestamp (close vs intra-day), exchange-rate basis if international |
| **Second-hand media** | News relay, competitor claims about the target | Requires cross-check with primary source before using |

### Step 3: Business-specific risk check

Beyond med-news-reporter's general ethics check, add:

1. **Insider trading / market manipulation** (Securities and Exchange Act, 證交法 §155, §157-1):
   - Material-information publication timing: use the MOPS timestamp, not the press-release timing. If material info is disclosed before MOPS publication, it is non-public — reporting it may expose risk.
   - Embargo rules: some companies embargo financial information until official release time; publishing early can expose the reporter to liability.

2. **Accounting-fraud red flags** — watch for:
   - Revenue recognition shifting (e.g., quarter-end channel-stuffing, sales to related parties, side agreements)
   - Margin compression with no explanation (could signal pricing power loss or cost hiding)
   - Huge accounts-receivable growth without revenue growth (cash-flow risk)
   - One-time items that repeat (no longer "one-time"; operating deterioration masked)
   - Related-party transaction spike (transfer pricing risk)

3. **Avoid valuation assertions** — never write:
   - ❌ "The stock is fairly/overvalued at 12× P/E" (requires multiple-comparison context)
   - ❌ "Company is worth 100B" (absent valuation method disclosure)
   - ✅ "Stock trades at 12× P/E vs peer median 18×, suggesting discount or slower growth"

4. **FX impact disclosure** — when international revenue/EPS is cited:
   - Always state currency basis. If reporting "EPS $2.50 USD", note if converted at spot or fixed rate.
   - When Y-o-Y comparisons span periods with different FX rates, disclose FX headwind/tailwind separately from operating impact.

5. **Material-information disclosure compliance**:
   - A MOPS announcement = official release — use as primary source.
   - A company press release ≠ a MOPS announcement — they can have different timestamps and scopes.
   - Report based on the MOPS timestamp + regulatory-filing scope, not company PR spin.

### Step 4: Number Provenance Audit (business-specific addition)

For **every** financial figure in the draft:

1. **Trace to source material** — find the exact line in the earnings transcript, filing, or MOPS announcement.
2. **Tag base period** — write the fiscal year/quarter in parentheses: "revenue NT$10 billion (ROC Year 113)", not just "revenue NT$10 billion".
3. **Declare scope** — if the figure is consolidated, write it; if it's guidance, mark "outlook". If unusual (e.g., pro-forma), say so.
4. **Check for one-time items** — if EPS or margin is boosted by a gain, segregate: "Operating EPS $1.20, including $0.30 one-time merger gain".
5. **Validate comparisons** — if claiming "grew 15%", verify: versus what base year/quarter? Same period last year or trailing-twelve-months? Same scope?

---

## Output Format

Use the med-news-reporter base format, with these business-beat additions to the meta footer:

```markdown
[Headline / sub-headline / body paragraphs per med-news-reporter]

---

**Story type**: Earnings-season report / IPO news / M&A analysis / Regulatory interpretation / Industry trend
**Word count**: approx. XXX
**Source tiers**: MOPS N / Financial reports & investor conferences N / Analysts N / Media relay N
**Financial figure audit**:
- Base period (fiscal year/quarter) completeness: ✅ / ⚠️ (list figures missing a base period)
- Scope (consolidated/individual, operating/including one-time) clarity: ✅ / ⚠️ (list figures with unspecified scope)
- Source and confidence (audited/preliminary/forecast) tagging: ✅ / ⚠️ (list unconfirmed figures)
- FX basis (if applicable): ✅ / N/A / ⚠️
- One-time item segregation: ✅ / N/A / ⚠️ (list impact magnitude if any)
**Analyst conflict-of-interest disclosure**: ✅ (list all analyst firms + ratings) / N/A / ⚠️
**Accounting-fraud red-flag check**: ✅ / ⚠️ (list suspicious items)
**Valuation assertions**: ✅ (no improper assertions) / ⚠️ (list those needing a comparison benchmark)
**Securities-law compliance check**:
- Material-information disclosure timing (MOPS vs press-release time gap): ✅ / ⚠️
- Insider-trading risk: ✅ / ⚠️ (list suspicious points)
**Items to verify**: ...
**Ethics / literacy check summary**: [hand off to the med-news-reporter Step 4-5 footer]
```

---

## Examples

### Good Example

**Scenario:** User supplies (a) 103 Tech Corp's ROC Year 113 annual report & investor-conference transcript (audited consolidated statement); (b) a MOPS material-information announcement (published 2026-04-15 12:30); (c) two sell-side analyst reports (one "buy" rated, one "neutral", both from top-3 brokers, with latest price targets); (d) peer comparison from Bloomberg (P/E multiples of 5 competitors). Request: ~1,000-word earnings story analyzing the year, growth drivers, and valuation context.

**Analysis:**

1. Step 1: classified as **earnings reporting** (annual results with guidance implications) → focus on revenue scope, margin one-time segregation, YoY base-period clarity.
2. Step 2: Source vetting — the annual report is audited (Tier 1, audited); the investor-conference transcript is investor-facing (Tier 1, from the company); analyst reports are Tier 2 (include firm name + rating); Bloomberg is market data (Tier 1, timestamp matters).
3. Step 3: Risk check — examine revenue for related-party sales spike; check if guidance has side agreements or channel-stuffing patterns; look for margin compression signals.
4. Step 4 (Number Audit):
   - "Revenue NT$50 billion" → write "ROC Year 113 consolidated revenue of NT$50 billion, versus NT$45 billion in ROC Year 112, up 11.1% year over year"
   - "EPS NT$2.50" → write "basic earnings per share of NT$2.50 (ROC Year 113, audited), which includes NT$0.30 of non-operating investment income"
   - "Expected to grow 8% this year" → write "the company's outlook for ROC Year 114 is revenue growth of 8% (a conservative estimate, subject to FX and raw-material cost variables)"
   - Peer comparison: "P/E of 15× vs peer average of 18× … reflecting the market's differing assessment of growth rates"
5. Output footer shows figure completeness ✅, analyst conflict-of-interest disclosure (names + ratings + firms of the two analysts), no accounting-fraud signals ✅, valuation benchmarking complete ✅.

**Result:** Readers can independently verify each figure's base period, scope, and source; can distinguish operating growth from one-time gains; and can understand the interests behind the analyst ratings.

### Bad Example

**Scenario:** Same input material. Writer produces a "rosy" story by (a) stating "103 Tech posts record 500B revenue" without mentioning it's consolidated and includes a one-time acquisition; (b) claiming "EPS 2.50 is strong growth" without checking it includes a 0.30 one-time item (actual operating EPS only 2.20); (c) citing one analyst's "buy" rating as justification that stock is "undervalued" without disclosing the analyst owns 5% of the firm and has conflicts; (d) stating "P/E of 15 is attractive" without peer comparison; (e) omitting the 4-day gap between MOPS publication and company press release.

**What went wrong:**

- (a) & (b): Scope ambiguity and one-time masking. Both the 500B and 2.50 EPS are literally true, but reader confuses operating performance with windfall gains. Iron Law violation: missing stewardship metadata.
- (c): Analyst conflict undisclosed. If the analyst's firm holds stock, that holding shapes the rating; reader needs to know. Same if the analyst is compensated by deal fees.
- (d): Valuation without context. "Attractive" requires comparison. 15× versus 18× peer average tells one story; versus 12× historical average tells another.
- (e): Timing gap ignored. If company disclosed on MOPS on day X and press release on day X+4, and the reporter relied on the press release without noting the official disclosure timestamp, readers misunderstand what counts as "material" information.

**Net effect:** Story reads fluent and "positive", but every number is decontextualized. Readers cannot independently assess the company's actual operating performance vs. one-time boosts, or evaluate analyst credibility. This is the failure mode the Stewardship Audit exists to catch.

---

## Gotchas

- **"Same period," "year-over-year," and "annual growth" base periods are easily confused** — "ROC Year 113 revenue grew 10% year over year" is versus the full year of ROC Year 112, while "ROC Year 113 Q2 grew year over year" is versus Q2 of ROC Year 112. Always state the comparison period clearly; do not assume readers can infer it. Confused base periods are the most common deception in financial news (deliberate or not).
- **Consolidated and individual (standalone) figures must not be mixed** — some companies have individual net income of NT$5 billion and consolidated net income of NT$8 billion (because of subsidiary contributions). If the piece cites both individual and consolidated figures without explanation, readers will be confused. Always declare which one you are using, especially when citing figures across paragraphs.
- **Analyst ratings "always involve conflicts of interest" and must be disclosed** — when writing "an investment bank raised its price target," always state (a) whether that bank is the company's financial advisor / lead underwriter / financing provider (which must be disclosed under securities law), and (b) whether that bank holds shares (a conflict of interest). "Independent research" does not mean no conflict; readers have a right to know the bank's economic interests.
- **"Expected," "projected," and "outlook" are legal concepts** — if you write "the company expects revenue of NT$10 billion this year," that expectation must come from official guidance (annual report, investor conference, public statement), not your own inference or an analyst's guess. "Outlook" and "announcement" carry different legal consequences (outlook has a safe harbor; an announcement does not).
- **The basis of FX conversion is easily misunderstood** — if you write "US subsidiary revenue of $100M USD" without saying whether it uses the month-end rate, the monthly average, or the historical-cost rate, international readers cannot check the math. In cross-currency reporting, always attach the exchange-rate date and rate so readers can trace the FX impact.
- **P/E and price-to-book ratios are meaningless without context** — 12× P/E is cheap in an industry full of growth stocks and expensive in a mature industry. Before writing a multiple, give a benchmark ("peer average of 18×" or "the company's 5-year average of 15×"); otherwise readers cannot judge it. Avoid baseless assertions such as "reasonable" or "on the high side."
- **Recurring "one-time" items signal concealed deterioration in normal operations** — if a financial report shows "one-time" gains/losses for 3 consecutive quarters, they are no longer "one-time" but routine. When you see repeated "one-time" flags, that is an accounting-fraud red flag and should be added to the story's items-to-verify list.

---

## References

| File | Purpose | When to read |
|------|---------|--------------|
| `references/sources_and_beats.md` | Financial-beat news sources, institutions, official databases (MOPS, TWSE, FSC, central bank, Directorate-General of Budget, Accounting and Statistics (DGBAS, 主計總處), SEC EDGAR, Bloomberg) | Step 2 source vetting |
| `references/glossary.md` | Glossary and definitions of financial, accounting, and market terminology (GAAP/IFRS, EPS/ROE/EBITDA, material information, M&A, quantitative easing) and common misuses | When unfamiliar terminology appears |
| `references/ethics_and_law.md` | Securities and Exchange Act §155 market manipulation, §157-1 insider trading, conflict-of-interest disclosure, time sensitivity of earnings news, analyst disclosure | Step 3 risk check |
| `references/financial_statements_reading.md` | Reading the three main statements: warning indicators in the balance sheet / income statement / cash-flow statement, accounting-fraud red flags, contextualizing P/E and price-to-book ratios | Step 4 Number Audit |
| `references/market_data_reading.md` | Index calculation conventions, annualization of returns, limits of technical indicators, single-day volatility vs trend, FX reporting basis | When citing market data / multi-period comparisons |

Related skills:
- `med-news-reporter` — general news workflow (this skill specializes it)
- `data-financial-analysis` — deeper analysis of financial metrics & ratio modeling
- `stat-hypothesis-testing` — for statistical rigor in trend claims
- `hum-source-criticism` — source vetting frameworks for analyst credibility

---

## Limitations

- **Does not detect accounting fraud algorithmically.** This skill flags red-flag patterns (revenue timing, margin compression, related-party spikes); it does not perform forensic accounting or access internal controls audit. Fraud detection requires specialist expertise.
- **Does not perform live fact verification.** This skill flags claims that need verification (e.g., "CEO says $2B revenue, check against filing"); it does not access SEC EDGAR, MOPS, or company databases in real time. Editor must verify or supply.
- **Valuation methods are not within scope.** DCF, comparable-company, precedent-transaction analyses are covered in `data-financial-analysis` and `fin-investment-thesis`. This skill assumes valuation inputs are supplied and checks only the metadata (source, assumptions disclosed).
- **Jurisdictional scope:** Legal references (Securities and Exchange Act, listed-company regulations, GAAP vs IFRS) reflect Taiwan. For US (SEC rules, Reg FD, Sarbanes-Oxley), EU (IFRS, MAR), HK, PRC, or other jurisdictions, principles still apply but specific statutes and thresholds differ.
- **Not an earnings-call transcription service.** If the user supplies an audio/video earnings call without a transcript, this skill does not transcribe it; user must provide transcript or use external transcription tool first.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
