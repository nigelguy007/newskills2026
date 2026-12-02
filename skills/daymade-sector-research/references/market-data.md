# Market Data and Sector Interfaces (Observed Shapes, 2026-08-13)

## Eastmoney push2 Sector Constituents

```
GET https://push2.eastmoney.com/api/qt/clist/get
  ?pn=1&pz=100&po=1&np=1&fltt=2&invt=2&fid=f3&fs=b:BK1216&fields=f12,f14
```

- `f12` = stock code, `f14` = name; `fid=f3` sorts by percentage change (sorting is meaningless when paging through constituents; use `data.total` to decide when to stop paging)
- `data.diff` is an array, `data.total` is the total count (BK1216 = 508 stocks)
- **⚠️ When pz is requested above 100, the server still returns only 100 rows** (observed 2026-08-13: pz=500 returned a diff of length 100). You must use pz=100 and page until `len(fetched) >= total`; do not stop on "a single page is smaller than pz"
- Sector codes use Eastmoney's BK prefix: BK1216 = Pharmaceuticals & Biotech (医药生物). Get other sector codes from Eastmoney quote-page URLs or the sector list endpoint
- Requires Referer: `https://quote.eastmoney.com/`

## Sina Real-Time Snapshot

```
GET https://hq.sinajs.cn/list=sh600613,sz002219,bj920946
Referer: https://finance.sina.com.cn
```

- The response is **GBK-encoded**, one line per symbol: `var hq_str_<symbol>="<payload>";`
- Payload fields are comma-separated, in this order: `0 name, 1 open, 2 previous close, 3 last price, 4 high, 5 low, 6 bid 1 price, 7 ask 1 price, 8 volume (shares), 9 turnover (CNY)`
- Percentage change = (last price - previous close) / previous close × 100
- **Code → market prefix**: starts with 6 → `sh`; starts with 900 (Shanghai B-share) → `sh`; starts with 200 (Shenzhen B-share) → `sz`; starts with 43/83/87/92 (Beijing Stock Exchange) → `bj`; everything else → `sz`
- **B-shares (starting with 200/900) do have quotes on Sina and are included as normal** (observed 2026-08-13: all four pharma B-shares 900904/900917/900943/200028 returned quotes). It was previously wrongly asserted that "B-shares have no quotes"; the real cause was that codes starting with 9 were mis-mapped to the bj prefix. B-shares follow different price-limit rules from A-shares (10% cap); if they need to be excluded, the user should filter them explicitly
- When there is no data, the response is `var hq_str_sh600613="";`; detect it by the empty payload

## Index Quotes (for Sentiment Assessment)

```
GET https://hq.sinajs.cn/list=sh000933,sz399989,sh000037,sz399394
Referer: https://finance.sina.com.cn
```

- `sh000933` = CSI Pharmaceutical & Health Care Index (中证医药卫生指数), `sz399989` = CSI Medical Devices Index (中证医疗指数), `sh000037` = SSE Pharmaceutical Index (上证医药指数), `sz399394` = CNI Pharmaceutical Index (国证医药指数) (all confirmed working 2026-08-13). 000933 was previously mislabeled as the SSE Pharmaceutical Index and 399989 as the CNI Pharmaceutical Index. The two sets of indices are easy to confuse, so always rely on the code when citing
- Index snapshots are likewise GBK-encoded, with the same field order

## Publicly Unavailable Data (Recorded As-Is; Do Not Retry)

- **Real-time value of the Shenwan Level-1 industry index (801150 Pharmaceutical & Biotech)**: not available from public endpoints (tried 2026-08-13; no stable public endpoint found). Use the CSI Pharmaceutical & Health Care / CSI Medical Devices indices as an L1 substitute, and label it "Shenwan index unavailable, substitute index used"
- **Sector fund flows**: the Eastmoney fund-flow endpoint failed to scrape (observed 2026-08-13). State "fund-flow data could not be obtained" in the report; do not fabricate it

## Percentage-Change Bucket Distribution (Market Breadth)

After saving the full-sector snapshot, bucket it by percentage change as evidence of market breadth/sentiment (headers match the 2026-08-13 production output):

| bucket | definition |
|---|---|
| `>5%` | pct >= 5 |
| `2-5%` | 2 <= pct < 5 |
| `0-2%` | 0 < pct < 2 |
| `0%` | pct == 0 |
| `-2-0%` | -2 <= pct < 0 |
| `<-2%` | pct < -2 |

Add three summary rows, `up`/`down`/`flat` (counts of >0 / <0 / =0). CSV header: `bucket,count,total,pct_of_total`. The counts of the six buckets must sum to total, and pct_of_total uses total as the denominator.

## Output File Conventions (2026-08-13 Production Baseline)

A single run of `scripts/top_n_pipeline.py` writes four files:

1. **universe**: `universe_{board}_{date}.csv`, header `code,name,source,fetched_at`. Full constituent list + data source URL + fetch time, forming the evidence chain for the constituent list
2. **top N**: `top{N}_{board}_{date}.csv`, header `rank,code,name,pct_change,price,preclose,amount`
3. **all_quotes**: `all_quotes_{board}_{date}.csv`, same header as top N. Quotes for the whole sector; the data source for the advance/decline ratio and bucket statistics
4. **distribution**: `distribution_{board}_{date}.csv`, header as in the previous section

## Data Chain Notes (Original Gangtise Chain vs. Sina Replacement Chain)

The original chain in the 2026-08-13 pharma production run was the Gangtise skill's quote.py batch snapshot (forward-adjusted daily candles, saved to raw_quote/quote_NN.csv). The Sina chain in this skill's script is a public-source replacement, and was confirmed working on the day it was created (all 508 constituents, Top 10 saved, four B-shares covered). The two chains may compute percentage change differently (forward-adjusted daily candles vs. real-time snapshot), so any report citing them must state which chain was used and which point in time the data is from.

## Local Network Pitfall: push2 Domain Hijacked by Proxy TUN

If `push2.eastmoney.com` resolves into the 198.18.0.0/15 range (fake-IP; observed locally as 198.18.0.128), it is being hijacked by the Shadowrocket TUN. Removing proxy environment variables has no effect, and Python requests will fail with RemoteDisconnected. The endpoint itself is fine. Fixes (try in order):

1. Fix the local proxy routing rules (see the Shadowrocket section of CLAUDE.md for the SOP), or
2. Use `curl --resolve "push2.eastmoney.com:443:<real IP>"` to connect directly to the real IP and save the data. **The real IP changes, so run `dig +short push2.eastmoney.com` for the current value first** (observed 2026-08-13: 101.226.30.206 worked in the morning but had stopped working by the afternoon; a new IP returned by public DNS may also give an empty response, so do a quick curl check before bulk fetching)

## Intraday Snapshot Discipline

- Quotes are instantaneous values: print the snapshot timestamp to stdout, and put `YYYYMMDD-HHMMSS` in the CSV filename
- Any quote value cited in a report must carry its snapshot time and the note "intraday snapshot, values will drift"
- Re-running after the close gives stable values; do not mix intraday and closing data in comparisons
