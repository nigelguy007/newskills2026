# Sina Finance Real-Time Quote API Quick Reference

## Endpoint

```
http://hq.sinajs.cn/list=<codes>
```

- **Protocol**: HTTP (not HTTPS)
- **Encoding**: GBK
- **Authentication**: None
- **Referer**: `https://finance.sina.com.cn` is required (basic anti-scraping check)

## Stock Code Format

| First character of code | Prefix | Example |
|-----------|------|------|
| 6 | sh | 600276 → sh600276 |
| 5 | sh | 512100 → sh512100 |
| 0, 2, 3 | sz | 300122 → sz300122 |
| 4, 8, 9 | sz | 400001 → sz400001 |

## Response Format

One line per stock:
```
var hq_str_<prefix><code>="<32 comma-separated fields>"
```

## Complete 32-Field Reference

| Index | Field name | Meaning |
|------|--------|------|
| 0 | Stock name | e.g. "恒瑞医药" (Hengrui Medicine) |
| 1 | Today's open | |
| 2 | Previous close | Used to calculate the percentage change |
| 3 | Current price | **The most commonly used field** |
| 4 | Today's high | |
| 5 | Today's low | |
| 6 | Bid price (competitive buy) | |
| 7 | Ask price (competitive sell) | |
| 8 | Shares traded | |
| 9 | Turnover | **Unit: CNY (yuan)** |
| 10 | Bid 1 volume | |
| 11 | Bid 1 price | |
| 12 | Bid 2 volume | |
| 13 | Bid 2 price | |
| 14 | Bid 3 volume | |
| 15 | Bid 3 price | |
| 16 | Bid 4 volume | |
| 17 | Bid 4 price | |
| 18 | Bid 5 volume | |
| 19 | Bid 5 price | |
| 20 | Ask 1 volume | |
| 21 | Ask 1 price | |
| 22 | Ask 2 volume | |
| 23 | Ask 2 price | |
| 24 | Ask 3 volume | |
| 25 | Ask 3 price | |
| 26 | Ask 4 volume | |
| 27 | Ask 4 price | |
| 28 | Ask 5 volume | |
| 29 | Ask 5 price | |
| 30 | Date | YYYY-MM-DD |
| 31 | Time | HH:MM:SS |

## Requesting Multiple Stocks at Once

Separate codes with commas, up to about 50 stocks:
```
http://hq.sinajs.cn/list=sh600276,sz300122,sh600436
```

## Percentage Change Calculation

```
Change % = (current price - previous close) / previous close × 100
```

Note: for suspended or unlisted stocks, the current price may be 0 or empty, so check that `prev_close > 0`.

## Behavior Outside Trading Hours

A-share (A股) trading hours are 9:30-15:00. Outside trading hours, the API returns the previous trading day's closing data, so the percentage change is close to 0.

## Known Pitfalls

1. **Spaces in names**: Some stock names (e.g. 新和成, NHU) are returned as "新 和 成" and need to be normalized
2. **Encoding must be GBK**: Decoding as UTF-8 produces garbled text
3. **HTTPS is not supported**: Use HTTP, otherwise the request fails in some network environments
4. **No CORS**: Scripts are unaffected, but it cannot be used from a browser
