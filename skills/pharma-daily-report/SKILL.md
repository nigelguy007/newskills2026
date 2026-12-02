---
name: pharma-daily-report
description: Pulls live quotes for 20 A-share pharma stocks from Sina Finance, ranks seven sub-sectors, lists the top gainers and losers with an estimated fund flow, and sends a Feishu rich-text report through lark-cli. Use when the user asks for a pharma sector daily report or wants today's pharma data sent to Feishu.
license: MIT
---

## When to use

- Daily A-share pharma sector report
- Send today's pharma stock data to Feishu
- How did the pharma sector do today

# Pharma Industry Daily Report

Pulls live quotes for the A-share pharmaceutical sector from Sina Finance's free public API, analyzes them, and sends the daily report via Feishu.

## What this skill does

1. Fetches live data for 20 core pharma stocks (Sina `hq.sinajs.cn`, GBK encoding, free, no authentication required)
2. Calculates sub-sector rankings, the top 3 gainers and losers, and an estimate of fund flows
3. Generates a Feishu rich-text daily report (with gain/loss colors and sector medals)
4. Sends it to the specified Feishu conversation via lark-cli
5. Saves the day's snapshot JSON in the raw data directory

## Capabilities and limits

**What it can do:**
- Live snapshot of 20 core A-share pharma stocks
- Comparison across 7 sub-sectors (innovative drugs / CXO / medical devices / traditional Chinese medicine / diversified pharma / medical services / biologics)
- Daily report output in Feishu-styled markdown

**What it cannot do:**
- It does not give investment advice (the report carries its own disclaimer)
- It does not scrape paid or paywalled content (it uses only Sina's free API)
- It does not guarantee the data is error-free (the source is labeled as Sina; please cross-check across multiple sources before making trading decisions)

## Prerequisites

- Python 3.8+ (uses only `urllib` from the stdlib; no pip packages to install)
- lark-cli installed and logged in to a Feishu account
- Network access to `hq.sinajs.cn`

If the user doesn't have lark-cli installed:
```bash
npm install -g @larksuite/cli
lark-cli auth login --recommend
```
Note: Feishu is a mainland-China service, so lark-cli commands must be prefixed with `LARK_CLI_NO_PROXY=1`.

## Usage flow

### Step 1: Confirm parameters

Ask the user to confirm:
- **Feishu profile**: Which Feishu account should send the message? If they don't know which profiles they have, run `lark-cli profile list` to check (see `references/feishu_profiles.md` for details)
- **Feishu conversation**: Which group or person should it go to? If the user doesn't know their chat_id, help them look it up:
  ```bash
  LARK_CLI_NO_PROXY=1 lark-cli im +chat-search --query " " --page-size 20
  ```
  To send it to themselves, use the Feishu Assistant conversation. To send it to a group, search by group name.
- **Stock pool**: Defaults to the 20 core pharma stocks (see `references/stock_pool.md`). The user can customize it by saying things like "only look at innovative drugs" or "add such-and-such stock".

### Step 2: Run the data pipeline

Run `scripts/daily_pipeline.py` directly:

```bash
python3 scripts/daily_pipeline.py \
  --feishu-profile <your Feishu profile name> \
  --feishu-chat-id <your Feishu chat_id>
```

The script does everything in one pass: fetch data → analyze → generate the report → send to Feishu → save the snapshot.

### Step 3: Report results to the user

Tell the user the key figures:
- How many stocks rose / fell, and the average change
- The strongest and weakest sub-sectors
- The top 3 gainers and top 3 losers
- Whether the Feishu message was sent successfully

## Data pipeline details

### Sina Finance live quote API

```
http://hq.sinajs.cn/list=sh600276,sz300122,...
```

Returns GBK-encoded text, one line per stock, in this format:
```
var hq_str_sh600276="stock name,open,previous close,current price,high,low,...,turnover,...,date,time"
```

32 comma-separated fields. Key fields (counting from 0):
| Position | Meaning | Example |
|------|------|------|
| 0 | Stock name | 恒瑞医药 (Hengrui Medicine) |
| 2 | Previous close | 45.60 |
| 3 | Current price | 46.10 |
| 4 | Day's high | 46.50 |
| 5 | Day's low | 45.30 |
| 9 | Turnover (CNY) | 850000000 |

**Stock code prefix rule**: codes starting with 6 = `sh`, all others = `sz`.

For a full field reference, see `references/sina_api.md`.

### Sub-sector classification

The 20 stocks are divided into 7 sub-sectors (see `references/stock_pool.md`). The analysis aggregates change and turnover by sub-sector.

### Fund flow estimation

Sina's free API does not provide buy/sell direction data. The script roughly estimates net flow as "turnover of rising stocks minus turnover of falling stocks", and the report labels it as an "estimate".

## FAQ

### Spaces in stock names

Sina returns a few names with spaces in them (e.g. "新 和 成"); the script has built-in normalization.

### Feishu message too long

Feishu markdown messages have a limit of about 4096 bytes. Overlong messages are truncated automatically and flagged as such.

### Outside trading hours

Outside trading hours (9:30-15:00), Sina returns the previous closing price, so changes are close to 0. The report is still shown, but you can tell whether the data is live from the data timestamp.

### Network problems

If Sina is unreachable, the script exits with an error and does not use a cache (with financial data, no data is better than stale data).


## Next Step: Scheduled sending

Once the daily report is working, the user may want it sent automatically every day. Suggest:

> The test daily report was sent successfully! Would you like to schedule it to go out to Feishu automatically every morning at 9:03?
> 
> A) Weekdays at 9:03: you receive it before the market opens on every trading day (recommended)
> B) Every day at 9:03: also on weekends (the data won't move, but you can still see it)
> C) Not for now, I'll just run it manually

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [daymade/claude-code-skills](https://github.com/daymade/claude-code-skills) (commit `af064841b5b2`), licensed under **MIT**. The original licence text is in `LICENSES/daymade__claude-code-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
