---
name: ashare-news-fetcher
description: Collects A-share news, policy announcements, and East Money Guba sentiment from public Chinese financial sites, filters by keyword or stock code, and outputs JSON or Markdown. Output is news aggregation, not real-time market data. Use when the user says 'fetch A-share news for 000001' or 'what policy news came out this week'.
argument-hint: '[--sources <groups>] [--symbols <codes>] [--limit <n>]'
license: MIT
---

## When to use

- Pulling recent flash news and policy notices for A-share stocks
- Checking retail sentiment on a stock's Guba forum
- Exporting filtered news items as JSON for downstream analysis

# A-Share News Flow Fetcher

Fetch A-share-related intelligence from multiple public Chinese financial, policy, and social sources, and output structured items.

## What this skill does

1. Fetches Chinese financial flash news (Cailian Press, Wallstreetcn, Jin10, Sina 7x24, East Money flash news)
2. Fetches regulatory policy announcements (CSRC, PBOC, Shanghai Stock Exchange, Ministry of Finance)
3. Fetches per-stock sentiment indicators from East Money Guba
4. Extracts related A-share codes from titles/summaries
5. Outputs JSON or Markdown for downstream analysis, archiving, or feeding to an LLM

## Capabilities and limits

**What it can do:**
- Given stock codes (e.g. `000001,600519`), fetch Guba sentiment for those stocks
- Without codes, fetch market-wide financial/policy flash news
- Filter results by keyword
- Output JSON (structured) or Markdown (readable)

**What it cannot do:**
- It does not fetch paywalled or login-walled content
- It does not guarantee real-time data (the sources are public aggregators and may lag by minutes)
- It does not fetch exchange L1/L2 market data (this is a news/sentiment fetcher, not a market data interface)
- It does not replace compliant investment advisory research; output is for information aggregation reference only

## Prerequisites

- Python 3.10+
- `requests` (required)
- `beautifulsoup4` (optional, only needed when fetching policy sources)
- `akshare` (optional, used for name→code matching; without it, only regex-based code extraction is used)
- `jieba` (optional, when installed, name matching uses word segmentation to reduce false matches)
- Environment variable `JIN10_APP_ID` (required by the Jin10 data API; if unset, that source is skipped without affecting other `cn` sources)

Minimal install:

```bash
pip install requests
# For policy sources:
pip install beautifulsoup4
# For name matching:
pip install akshare
# For more precise name matching:
pip install jieba
```

## Usage

### Method 1: Invoke directly in conversation

```
/ashare-news-fetcher 000001,600519 cn,guba
```

Parameter notes (all optional):
- First parameter: stock codes, comma-separated, e.g. `000001,600519`
- Second parameter: source groups, comma-separated; options are `cn` (Chinese flash news), `policy` (policy), `guba` (Guba)
- With no parameters, defaults to `--sources cn --limit 30`

### Method 2: Run the script directly

```bash
python scripts/fetch_intel.py --sources cn,policy --limit 20
python scripts/fetch_intel.py --symbols 000001,600519 --sources guba
python scripts/fetch_intel.py --sources cn --keywords 降准,降息 --format markdown
```

Common options:
- `--sources`: source groups, default `cn`
- `--symbols`: stock codes, used for `guba`
- `--keywords`: keyword filter, comma-separated
- `--limit`: maximum number of items returned per group, default 30
- `--format`: `json` or `markdown`, default `json`
- `--output`: write output to a file; if omitted, prints to stdout
- `--verbose`: print debug logs

## Source notes

| Source group | Sources | Content type | Needs bs4 |
|---|---|---|---|
| `cn` | Cailian Press, Wallstreetcn, Jin10, Sina 7x24, East Money flash news | Market flash news | No |
| `policy` | CSRC, PBOC, Shanghai Stock Exchange, Ministry of Finance | Policy/regulatory announcements | Yes (except CSRC) |
| `guba` | East Money Guba | Retail investor sentiment on individual stocks | No |

For detailed API endpoints and parsing methods, see `references/source_apis.md`.

## Testing

For test instructions and how to run them, see `references/testing.md`.

## Output format

### JSON

For the structure of each item, see `references/output_schema.md`. Example:

```json
{
  "item_id": "4ffde7bc7b18b55e",
  "source_id": "cn_sina",
  "source_name": "sina",
  "title": "...",
  "summary": "...",
  "url": "...",
  "category": "market",
  "priority": "normal",
  "tags": ["公司", "市场"],
  "related_symbols": ["000001"],
  "published_at": "2026-06-25 17:50:41",
  "fetched_at": "2026-06-25 09:50:52",
  "extra": {}
}
```

### Markdown

Items are sorted newest first; each entry shows source, time, category, related codes, tags, link, and summary.

## Notes

- Public endpoints can change at any time; the script skips failing sources without affecting the others.
- If requests fail on a mainland China network, confirm that the system HTTP_PROXY/HTTPS_PROXY point to a working proxy.
- The `guba` source is sensitive to anti-scraping measures; avoid requesting too many stocks in a single run. There is already a 0.5s interval between requests for each code.
- Before using Jin10 data (`jin10`), configure `JIN10_APP_ID` in your environment variables; if it is not configured, that source is skipped automatically without affecting other `cn` sources such as Cailian Press, Wallstreetcn, Sina, and East Money.
  ```bash
  export JIN10_APP_ID="your-app-id"
  ```

## Next Step

Once you have the structured intelligence, the usual next step is to hand it to an analysis skill for summarization or to generate a daily report:

> Would you like me to summarize these items and generate an A-share news daily report?

- A) Generate a Markdown briefing (recommended)
- B) Only aggregate sentiment/keywords
- C) Not needed, the current output is sufficient

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [daymade/claude-code-skills](https://github.com/daymade/claude-code-skills) (commit `af064841b5b2`), licensed under **MIT**. The original licence text is in `LICENSES/daymade__claude-code-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
