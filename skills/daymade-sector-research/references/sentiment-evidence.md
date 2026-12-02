# Market Sentiment Evidence Grading (L1–L3)

Evidence discipline for judging "market sentiment in the XX sector." Sentiment is inference; evidence is fact. **The two layers must be kept separate in the report.**

## Three Evidence Levels

| Level | Definition | Examples | Can it bear weight? |
|---|---|---|---|
| **L1 Primary market data** | Real-time or historical data from an exchange or quote API, directly verifiable | Sector index change, share of advancing stocks in the sector, intraday ticks of individual stocks | ✅ Main basis for conclusions |
| **L2 Timestamped reports** | Media reports or announcements with a clear source and publication time | Financial media reports (with date + source), company announcements | ✅ Can support L1 as cross-check |
| **L3 Unverified leads** | Only a headline, rumor, or a claim with no date or source | "Reportedly XX is bullish," reposts with no source | ❌ May only be listed as "to be verified"; must not enter conclusions |

## L1 Signal Combination for Sentiment Judgment (2026-08-13 pharma field run)

1. **Sector index performance for the day**: CSI Pharmaceutical & Health Care (中证医药卫生, sh000933) / CSI Healthcare (中证医疗, sz399989) via Sina snapshot: change %, relative to the broad market. Note that 000933/399989 are CSI-family indices, not the SSE Pharmaceutical index (上证医药, sh000037) or the CNI Pharmaceutical index (国证医药, sz399394)
2. **Advancer/decliner ratio within the sector**: `all_quotes_{board}.csv`, written to disk by `top_n_pipeline.py`, gives advancing/declining/flat counts and the bucketed distribution (`distribution_{board}.csv`) directly. Market breadth is closer to "sentiment" than any single index. 2026-08-13 field run: up 372 / down 111 / flat 16 (74.55% advancing)
3. **Gain distribution of the Top N names**: the gradient of leader gains (e.g. #1 at +X% vs #10 at +Y%); a steep gradient means capital is concentrated in the head names
4. **Abnormal-volatility announcements**: if Phase 2 announcements include many "abnormal stock trading volatility" notices, that indirectly corroborates activity (L1 official disclosure)
5. **Past-week daily candlestick trend of the index**: sentiment is not a single-day cross-section; the index trend over the last 5–7 trading days (consecutive gains/declines, volume expansion) bears weight for "trend" conclusions (added after the 2026-08-13 field run)
6. **Broker/institutional views (L2)**: research report titles and core views count as L2 only with the institution name and date
7. **Policy catalysts (L2)**: sourced policy/event news (e.g. volume-based procurement (集采), innovative drug approvals, NRDL negotiations); it may be written as a "catalyst" only if its timing lines up with the L1 market data

## Known Unavailable (flag honestly, do not fabricate)

- **Real-time value of the Shenwan Level-1 801150 Pharmaceutical & Biotech index (申万一级 801150 医药生物指数)**: no stable public endpoint → substitute CSI Pharmaceutical & Health Care / CSI Healthcare, and note this in the report
- **Sector capital flow**: scraping the East Money (东财) capital-flow endpoint failed → write "capital flow data could not be obtained" in the report; do not guess

## How to Write the Sentiment Conclusion

- Every conclusion sentence must carry its evidence level: "Based on L1 market data (X index +Y%, Z stocks advancing in the sector), sentiment is judged moderately warm; on the media side there are only L3 leads, insufficient to corroborate." Write the contribution of "what the market data shows" and "what the media reports" separately
- For dimensions with insufficient evidence, write "**Uncertain**: no L1/L2 evidence." This is a legitimate form of conclusion, not unfinished work (top rule: better to mark uncertain than to give a wrong answer)
- A sentiment judgment is a cross-sectional snapshot and must carry a timestamp; do not mix sentiment from different trading days
- Media search channels: public sources such as Cailian Press (财联社) and East Money flash news (东财快讯) (WebSearch or direct site lookup both work; this machine has no dedicated skill like ashare-news, so do not cite a dangling pointer). Only items with a publication date and source count as L2

Skipped: nothing; the file was translated in full. Risk: none known, though "ashare-news" and the script names were left untouched as identifiers.
