# Announcement Retrieval Interfaces (cninfo + Eastmoney, observed shapes as of 2026-08-13)

## cninfo (巨潮资讯网) — the single primary source for Shanghai, Shenzhen and Beijing exchanges

```
POST http://www.cninfo.com.cn/new/hisAnnouncement/query
body (form-encoded):
  pageNum=1&pageSize=30&column=szse|sse&tabName=fulltext
  &stock=<code>,<orgId>&searchkey=&seDate=<start>~<end>
```

- Returns JSON: `totalAnnouncement` is the total count; `announcements` is an array (`announcementTitle` / `announcementTime` as a millisecond timestamp / `adjunctUrl` / `announcementTypeName`)
- **announcementTime is a millisecond timestamp; convert it to `YYYY-MM-DD` in Beijing time (UTC+8)**, not UTC
- Announcement URL = `http://static.cninfo.com.cn/` + `adjunctUrl`
- Shenzhen: column=szse; Shanghai: column=sse

### ⚠️ The orgId trap (corrected by same-day testing on 2026-08-13: always take orgId from topSearch, never build it yourself)

**Always use the orgId returned by the topSearch endpoint. Never construct it by market rules.** The orgId format differs across markets and boards, and there are several ways to get it wrong. Building it yourself reliably produces the "0 results" false negative:

| Market | Observed sample | orgId returned by topSearch | Why building it yourself fails |
|---|---|---|---|
| Shenzhen main board | 000001 Ping An Bank | `gssz0000001` | Shenzhen has **two formats**: gssz + zero padding, and `9900xxxxxx` (002219 → `9900004301`). It varies by stock and there is no pattern you can build from |
| Shanghai main board | 600613 Shenqi Pharmaceutical | `gssh0600613` | The position of the zero padding in the 7-digit code is easy to get wrong: the self-built `gssh6000613` returned 0 results in testing (the leading zero belongs in "0600613") |
| Shanghai STAR Market | 688265 Southern Model Organisms | `gfbj0839728` | The numeric part (0839728) has **no relation** to the stock code. The self-built `gssh0688265` returned 0 results in testing |
| Beijing Stock Exchange | 920946 Senxuan Pharmaceutical | `gfbj0830946` | Same as above: gfbj prefix + zero-padded code |

**Looking up the real orgId across all markets** (one endpoint covers Shanghai/Shenzhen main boards, STAR Market and Beijing Stock Exchange):

```
POST http://www.cninfo.com.cn/new/information/topSearch/query
body: keyWord=<6-digit code>&maxNum=10
```

It returns a JSON array. Take the `orgId` field of the item whose `code` starts with the target code.

- Calibration test: if 000001 returns announcements normally, the endpoint itself is working. If a stock returns 0 results for a monthly window, suspect a wrong orgId parameter first, not "no announcements"
- **Beijing Stock Exchange (codes starting 43/83/87/92) coverage on cninfo**: topSearch returns a `gfbj`-prefixed orgId (observed: 920946 → `gfbj0830946`), using the same query channel as Shanghai/Shenzhen. The bse.cn official site endpoint was found unusable in testing (see below). Do not try it again
- The `hasMore` field in the response tells you whether to paginate (pageSize=30). If there are more than 30 announcements you must paginate to get them all; do not take only the first page

### ⚠️ B-share announcements are filed under the corresponding A-share code (observed 2026-08-13)

Neither cninfo nor Eastmoney accepts a **B-share code** in the stock parameter (900904/200028 consistently returned 0 results even with the correct orgId). A B-share company's announcements are published under its A-share code, so you must search with the corresponding A-share code:

- For a B-share code, topSearch returns the orgId of its A-share company. For Shanghai/Shenzhen B shares the orgId is the `gssh`/`gssz` prefix + the **A-share code** zero-padded to 7 digits, so you can work backwards to the A-share code:
  - 900904 (Shenqi B-share) → orgId `gssh0600613` → A-share **600613** (Shenqi Pharmaceutical); 2 results each from cninfo and Eastmoney for the monthly window ✓
  - 200028 (Yizhi B-share) → orgId `gssz0000028` → A-share **000028** (Sinopharm Accord); 12 results each for the monthly window ✓
- The script `ann_query.py` already converts automatically (`b_share_a_code`) and prints a note to stderr: "announcements retrieved via A-share XXXX". If the orgId cannot be reversed (the prefix is not gssh/gssz), it reports this explicitly for manual confirmation and does not fail silently

## Eastmoney announcements (cross-checking + announcement type backfill)

```
GET https://np-anotice-stock.eastmoney.com/api/security/ann
  ?sr=-1&page_size=50&page_index=1&ann_type=A&client_source=web&stock_list=<code>
```

- Returns `data.list[]`: `title` / `notice_date` (YYYY-MM-DD HH:mm:ss) / `art_code` / `columns[]` (array of announcement types)
- **⚠️ The type is in `columns[0].column_name`. The top-level `column_name` field is always null** (observed 2026-08-13). When there are several types, multiple `columns` elements are joined with "、" (for example "Shareholders' meeting resolution announcement、Senior management change")
- Announcement URL = `https://data.eastmoney.com/notices/detail/<code>/<art_code>.html`
- **cninfo's `announcementTypeName` is often null**, so backfill it from Eastmoney's `columns[].column_name`, matching on "date + title". Normalize titles before comparing (unify full-width/half-width brackets, strip spaces, and **strip Eastmoney's "company name:" prefix**). Allow a ±1 day tolerance on dates (in the observed samples most were the same day; the tolerance only guards against occasional differences in how the two sources define the date)
- **Investor relations activity records: the two sources do not cover exactly the same items** (observed 2026-08-13). For 002437, the investor relations management information of 07-23 appears only on Eastmoney. For 920946, the 05-14 "Investor Relations Activity Record" is on cninfo (outside the 90-day wide window, but available at about 135 days; cninfo also covers some investor relations records). Add Eastmoney-only entries to form the union. To tell the source apart, look at the URL domain (cninfo.com.cn vs data.eastmoney.com); no separate source column is needed
- `data.total_hits` in the response is the total count, with `page_size=50`. If there are more than 50 announcements you must paginate with `page_index` to get them all (the script already does this, with a 20-page cap as protection)
- Observed 2026-08-13: the Eastmoney announcement endpoint works without a Referer (it also works with `https://data.eastmoney.com/`)

## Beijing Stock Exchange bse.cn official site endpoint (known to be unusable; do not try again)

Observed 2026-08-13 to fail in three ways, so it has been abandoned (Beijing Stock Exchange now uses the cninfo gfbj channel plus Eastmoney cross-checking):

1. **WAF**: a direct POST returns 403. You would need to GET a cookie first, and this is unreliable
2. **Outdated structure**: the documentation says `data[0].listInfo.content[]`, but the returned structure has changed
3. **Parameter ignored**: the server ignores `companyCd` and returns the announcement stream for the whole market, so it cannot be filtered by company

```
POST https://www.bse.cn/disclosureInfoController/initDisclosureList.do
...
```

The other endpoint, `companyAnnouncement.do`, returned empty results under several parameter combinations. All of the above is a record of "tried and unusable", not a working path.

## Reading a 0-result in both directions (0 results in the monthly window ≠ truly no announcements)

When the monthly window returns 0 results, do both of the following before drawing a conclusion:

1. **Widen the window**: run the same query over a 90-day window. **The criterion is the latest announcement date in the wide window versus the start of the monthly window**: if the latest announcement in the wide window falls inside the monthly window, the 0 result is a parameter/orgId problem, not "truly none". If the latest announcement in the wide window is earlier than the start of the monthly window (or the wide window also returns 0), there truly are no announcements; continue to step 2
2. **Check against the second source**: query Eastmoney for the latest announcement date. Only if both sources say "no recent announcements" may you write "this stock had no announcements in the past month"

Real cases: 002172 returned 0 results for the monthly window; the wide window (90 days) had only 1 (the 07-09 pledge announcement), and Eastmoney confirmed the latest announcement was 07-09 → truly no announcements, parameters were correct. 920946 returned 0 results for the monthly window; the wide window had 8, but the latest was 05-21 (earlier than the start of the monthly window) → also truly none, not a parameter error. **"The wide window has announcements" is not, by itself, evidence of a parameter error. You must look at the latest date in the wide window.**

## Script

`scripts/ann_query.py` already contains all of the logic above (orgId always resolved through topSearch, automatic B-share to A-share code conversion, two-source cross-checking, type backfill, two-source pagination, the 0-result wide-window criterion, and URL spot checks). Before calling it you must clear the proxy environment variables (these are domestic Chinese sites). Output header: `stock code,stock name,announcement title,announcement date,announcement type (if any),announcement URL,time window (1 week|1 month)`, encoded as utf-8-sig (Excel compatible).

**Bucketing rule**: announcements within the weekly window (last 7 days) are tagged `1周` (1 week); the rest of the monthly window (last 31 days) are tagged `1月` (1 month). The two are mutually exclusive, with no duplicates. Note: some manual or semi-automated outputs have contained duplicate rows where the same announcement carried both window tags (an incorrect example); bucketing must be mutually exclusive.
