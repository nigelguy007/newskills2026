---
name: daymade-sector-research
description: 'Runs an A-share sector research workflow: Top N gainers from Eastmoney and Sina quotes, weekly and monthly CNInfo and Eastmoney announcement searches, graded sentiment evidence and a verification pass. Use when user says ''top 10 stocks in the pharma sector'', ''sector sentiment'', ''recent announcements for these stocks''.'
license: MIT
---

## When to use

- Ranking the top gainers in an A-share industry or Eastmoney sector
- Collecting recent company announcements for those constituents
- Judging market sentiment for a Chinese sector with cited evidence

# A-Share Sector Research Skill

Run a complete research deliverable for a Shenwan (申万) industry or Eastmoney (东财) sector: **Top N gainers → announcement window search → market-sentiment judgment → Agent Team adversarial verification → consolidated report**.

## Iron rules (must be followed on every run; violating them is the costliest mistake)

1. **When in doubt, flag the uncertainty; never give a wrong answer** (the user's own words, the highest discipline). Write "uncertain / unverified" for any fact you are not fully sure of; do not invent, guess, or omit sources. Inference and observation must be stated separately.
2. **Be evidence-based and data-based.** Every conclusion must trace to a primary data source (API response / CSV written to disk / official announcement); when reporting numbers, copy them verbatim from the tool output and never transcribe from memory.
3. **Evidence grades L1–L3**: L1 is primary quote data (real-time values from the exchange / quote API); L2 is timestamped media or announcement coverage; L3 is unverified headlines or rumors. When judging sentiment, only L1/L2 may bear weight; L3 may only be listed as a "lead awaiting verification".
4. **Read zero results in both directions**: 0 announcements in the monthly window ≠ truly no announcements. You must widen the window (90 days) and cross-check against a second data source, to prove either "truly none" or a parameter error, before drawing a conclusion.
5. **Dual-source cross-check**: announcement search must compare CNInfo + Eastmoney; any "important announcement" found in one source must also be confirmed in the other, and any inconsistency must be honestly flagged.
6. **Flag drift in intraday snapshots**: quote values taken during the trading session are instantaneous snapshots and drift; every citation must carry the snapshot timestamp, and the report must state "intraday snapshot".
7. **Copy numbers from the CSV written to disk**: intermediate numbers must be written to disk (script output CSV / files written by agents); the report must copy the CSV values verbatim when citing them, not rely on conversation memory.
8. **Agent Team orchestration discipline**: see [references/agent-orchestration.md](references/agent-orchestration.md). Sub-agents explicitly use `model:'sonnet'`; SendMessage delivery protocol; every finding carries a falsifiable anchor; verification uses fresh-context adversarial agents; do not spawn duplicate agents.

## Workflow (five phases)

```
Phase 0  Data capability reconnaissance → pivot to public sources if necessary
Phase 1  Three parallel agents: Top N list / gain-loss bucket distribution / sentiment evidence list
Phase 2  Announcement search: all Top N stocks × weekly window + monthly window, dual-source cross-check
Phase 3  Adversarial verification: fresh-context agents re-check the hypotheses (the user's own words: "see which assumptions are wrong")
Phase 4  Consolidated report: list + announcements + graded sentiment + explicit uncertainty flags
```

### Phase 0 — Data capability reconnaissance (Gangtise pivot decision)

If the user names Gangtise (or its official skill), scout availability first and then decide on the data source:

1. **Use a controlled comparison to judge "quota"**: with the same credentials, some endpoints work (such as `quote.py`, `stockpool.py`, `get_industries.py`) while every content-search endpoint returns `POINT_NOT_ENOUGH` → this is a holistic explanation of insufficient credits; one credential working on some endpoints and failing on others already rules out a "network/configuration problem". If endpoints behave inconsistently, do not rush to conclude "quota exhausted"; run a controlled comparison (switch endpoint / switch parameters / minimal request).
2. **Pivot decision table**: content search unavailable → Top N switches to Eastmoney constituents + Sina snapshot; announcements switch to cninfo + Eastmoney; sentiment switches to public quotes + media. The reconnaissance conclusion and the pivot decision **must be communicated to the user**; do not silently switch data sources.
3. For the full reconnaissance matrix (measured form of each endpoint, credit errors, controlled comparisons) → [references/gangtise-scout.md](references/gangtise-scout.md)

### Phase 1 — Three parallel agents

Dispatch 3 parallel agents (explicitly sonnet); each prompt must include the requirement for falsifiable anchors:

| Agent | Deliverable | Data chain |
|---|---|---|
| Top N list | `top{N}_{board}_{date}.csv` | `scripts/top_n_pipeline.py` (Eastmoney constituents → Sina snapshot → ranked by gain) |
| Gain/loss bucket distribution | `distribution_{board}_{date}.csv` + market breadth conclusion | Full-sector snapshot split into 6 buckets (>5% / 2-5% / 0-2% / 0% / -2-0% / <-2%) plus an up/down/flat summary; the six bucket counts must sum to the total |
| Sentiment evidence list | Tiered evidence table (L1/L2/L3 columns) | Primary quotes + media search |

For quote and sector interface details → [references/market-data.md](references/market-data.md); for sentiment evidence methods and sources → [references/sentiment-evidence.md](references/sentiment-evidence.md).

### Phase 2 — Announcement search

Search announcements for all Top N stocks; the weekly window (last 7 days) and monthly window (last 31 days) are mutually exclusive buckets:

```bash
# Run the script from this skill's install directory (the scripts/ folder next to SKILL.md); the relative path in the example only refers to inside the skill package
cd <本 skill 安装目录>
env -u http_proxy -u https_proxy -u all_proxy -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY \
  python3 scripts/ann_query.py --codes 002219,600613,920946 \
  --end 2026-08-13 --out-dir /path/out \
  --universe-csv /path/top10_xxx.csv
```

Built into the script: CNInfo orgId is always resolved via topSearch (never hand-assemble it by market — the Shenzhen dual forms, Shanghai leading zeros and STAR Market (科创板) gfbj were all verified to produce false negatives when assembled wrongly); B shares (codes starting with 900/200) are automatically converted to the corresponding A-share code for the search; dual-source cross-checking and type backfill; pagination across both sources; an automatic widened-window criterion when the monthly window has 0 results (latest date in the wide window vs. start of the monthly window); URL spot checks. For orgId pitfalls and interface forms → [references/cninfo-announcements.md](references/cninfo-announcements.md).

**Bucketing rule**: if an announcement date falls within the weekly window, label it `1周` (1 week); otherwise (still within the monthly window) label it `1月` (1 month); the buckets are mutually exclusive with no duplicates. Output header: `股票代码,股票名称,公告标题,公告日期,公告类型(如有),公告URL,时间窗口(1周|1月)` (stock code, stock name, announcement title, announcement date, announcement type (if any), announcement URL, time window (1 week | 1 month)).

**Mandatory verification**: ① dual-source cross-check (CNInfo vs. Eastmoney) with consistent counts; ② for stocks with 0 results, widen the window to confirm "truly none"; ③ the two sources do not cover exactly the same announcements (some investor-relations announcements exist only in Eastmoney, while some are also included by CNInfo); for Eastmoney-only entries, take the union and label the source by URL domain.

### Phase 3 — Adversarial verification (the user's own words: "see which assumptions are wrong")

Dispatch 2 **fresh-context** adversarial agents (not forked, not sharing this session's context), each with its own verification axis:

- **Verification axis 1 · Methodology and numbers**: recompute the Top N list (independently rerun the data chain), recompute the bucket statistics (six bucket counts sum = total), and check the snapshot timestamp
- **Verification axis 2 · Announcement completeness and sentiment evidence strength**: spot-check whether the monthly announcement window missed anything, check each sentiment conclusion for whether L1/L2 evidence bears the weight, and look for unlabeled inference

Every agent's findings must carry a falsifiable anchor (a concrete number / URL / command output), and the prompt must state explicitly: "flagging uncertainty beats fabricating". The verification results get their own section in the consolidated report: **which assumptions were overturned, which were confirmed, and which could not be verified**. For orchestration details → [references/agent-orchestration.md](references/agent-orchestration.md).

### Phase 4 — Consolidated report

Delivery structure:

1. **Data sources and pivot disclosure**: which sources were used, which were unavailable, and why a pivot was made
2. **Top N list**: table (rank / code / name / gain / price / turnover) + snapshot timestamp
3. **Announcement list**: weekly/monthly buckets, aggregated by stock, with source and cross-check result noted
4. **Sentiment judgment**: presented in L1–L3 tiers, with each conclusion explicitly labeled with its evidence grade; for dimensions with insufficient evidence write "Uncertain: no L1/L2 evidence"
5. **Verification results**: adversarial verification findings and the list of overturned assumptions
6. **List of uncertain items**: explicitly list every entry that does not reach "full certainty"

All numbers in the report are copied verbatim from the CSV written to disk; transcribing from memory is forbidden.

## Environment constraints

- For domestic sites (Eastmoney / Sina / CNInfo), curl and scripts must bypass the proxy: `env -u http_proxy -u https_proxy -u all_proxy -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY`
- For Python, use `uv run --no-project` or the system python3 (scripts are stdlib only)
- The Sina snapshot returns GBK encoding and requires the Referer `https://finance.sina.com.cn`; the Eastmoney announcement endpoint works without a Referer (verified); Beijing Stock Exchange announcements do not go through bse.cn separately (the official site's interface fails in three ways); use the CNInfo gfbj channel
- If the push2 domain resolves into 198.18.0.0/15 (proxy TUN fake-IP), bypassing the proxy has no effect; you must fix the proxy routing or connect directly to the real IP with `curl --resolve` (see references/market-data.md)

Skipped: nothing; I left the `1周`/`1月` bucket labels, the CSV header in Chinese, and the `<本 skill 安装目录>` placeholder untranslated (output-format and path strings), and did not check the referenced files exist.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [daymade/claude-code-skills](https://github.com/daymade/claude-code-skills) (commit `af064841b5b2`), licensed under **MIT**. The original licence text is in `LICENSES/daymade__claude-code-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
