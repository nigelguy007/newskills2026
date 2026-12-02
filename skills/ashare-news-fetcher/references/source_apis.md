# Source API Reference

The skill calls only public interfaces that require no API key, and uses them purely for information aggregation.

## Chinese Financial Flash News (`cn`)

### Cailian Press (财联社, CLS) Telegraph
- URL: `https://www.cls.cn/api/cache`
- Method: GET
- Parameters: `app=CailianpressWeb`, `name=telegraph`, `os=web`, `sv=8.7.9`
- Headers: `Referer: https://www.cls.cn/telegraph`
- Parsing: `data.roll_data[]`; if absent, fall back in order to `data.telegraph[]`, `data.roll[]`, `data.depth_list[]`. Fields: `title`, `brief`, `content`, `ctime`, `id`, `level`, `subjects[].subject_name`
- Note: The original `v3/depth/home/assembled` endpoint now requires a signature and returns a loading placeholder, so the public cache endpoint is used instead. `ctime` is in Unix seconds.

### Wallstreetcn (华尔街见闻) Live Flash News
- URL: `https://api-one.wallstcn.com/apiv1/content/lives`
- Method: GET
- Parameters: `channel=global-channel`, `limit={limit}`
- Headers: `Referer: https://wallstreetcn.com/`, `Origin: https://wallstreetcn.com`
- Parsing: `data.items[]` → `content_text`, `display_time`, `uri`, `is_important`

### Jin10 Data (金十数据) Flash News
- URL: `https://flash-api.jin10.com/get_flash_list`
- Method: GET
- Parameters: `channel=-8200`, `max_time=`
- Headers: `Referer: https://www.jin10.com/`, `Origin: https://www.jin10.com`, `x-app-id: <JIN10_APP_ID>`, `x-version: 1.0.0`
- Parsing: `data[]` → `data.content`, `time`, `important`
- Note: The hardcoded fallback for `x-app-id` has been removed from the script; it must be configured in the environment variable `JIN10_APP_ID`. When it is not configured, the `jin10` source is skipped and the other `cn` sources are unaffected.

### Sina 7x24 Global Live Flash News (新浪 7x24)
- URL: `https://zhibo.sina.com.cn/api/zhibo/feed`
- Method: GET
- Parameters: `page=1`, `page_size={limit}`, `zhibo_id=152`, `tag_id=0`, `type=0`
- Headers: `Referer: https://finance.sina.com.cn/7x24/`
- Parsing: `result.data.feed.list[]` → `rich_text`, `create_time`, `is_top`, `tag[].name`

### Eastmoney (东方财富) Flash News
- URL: `https://np-listapi.eastmoney.com/comm/web/getNewsByColumns`
- Method: GET
- Parameters: `client=web`, `biz=web_home_channel`, `column=350,35,466,467`, `order=1`, `needInteractData=0`, `page_index=1`, `page_size={limit}`, plus a UUID generated dynamically for each request as `req_trace`
- Parsing: `data.list[]` → `title`, `summary`, `showTime`, `uniqueUrl`, `mediaName`

## Policy and Regulation (`policy`)

Requires `beautifulsoup4` (the CSRC source uses a JSON API and does not need bs4).

| Source | URL | Parsing method | Status |
|---|---|---|---|
| CSRC (China Securities Regulatory Commission, 证监会) | `https://www.csrc.gov.cn/searchList/<channelid>?_isAgg=true&_isJson=true&_pageSize=20&_template=index&page=1` | JSON: `data.results[]` → `title`, `url`, `publishedTimeStr` | **Enabled** (channelid `a1a078ee0bc54721ab6b148884c784a8` corresponds to "CSRC News" (证监会要闻), verified 2026-06-26) |
| PBOC (People's Bank of China, 央行) | `https://www.pbc.gov.cn/goutongjiaoliu/113456/113469/index.html` | HTML list: `td:has(font.newslist_style)` → `a`, `span.hui12` | Enabled |
| SSE (Shanghai Stock Exchange, 上交所) | `https://www.sse.com.cn/disclosure/announcement/general/` | HTML list: `.sse_list_1 dl` → `a`, `span` | Enabled |
| MOF (Ministry of Finance, 财政部) | `https://www.mof.gov.cn/zhengwuxinxi/caizhengxinwen/` | HTML list: `ul.xwfb_listbox li` → `a`, `span` | Enabled |

Notes on the CSRC JSON API:
- `channelid` is the WCM (web content management) column ID; `a1a078ee0bc54721ab6b148884c784a8` is the current column ID for "CSRC News" (证监会要闻).
- The returned `url` field is a protocol-relative link (such as `//www.csrc.gov.cn/...`); the script completes it to `https://...`.
- The old HTML list `c100746/common_list.shtml` now permanently redirects (302) to the homepage and is no longer used.

### How to Get the CSRC `channelid`

1. Open a browser, go to `https://www.csrc.gov.cn/`, and navigate to the target column (such as "CSRC News" (证监会要闻)).
2. Press `F12` to open DevTools and switch to the **Network** tab.
3. Type any keyword (such as "IPO") into the search box on the page and run the search.
4. In the Network panel, filter for `searchList` requests and find a URL like `searchList/<channelid>?_isAgg=true&_isJson=true...`.
5. Extract the `channelid` UUID from that URL (such as `a1a078ee0bc54721ab6b148884c784a8`) and enter it in the script configuration.

> Note: The `channelid` may change when the column is redesigned or migrated. If this source returns empty data, re-capture the current column's `channelid` using the steps above.

### Old HTML List Permanent Redirect

- The old address `https://www.csrc.gov.cn/csrc/c100746/common_list.shtml` now returns a **302** permanent redirect to the homepage and is no longer available.
- All CSRC data under the `policy` sources is fetched through the JSON API above (`searchList/<channelid>`).

## Stock Forum Sentiment (`guba`)

### Main API
- URL: `https://gbapi.eastmoney.com/stkpost/api/v1/post/listbystock`
- Method: GET
- Parameters: `stockcode={code}`, `pageindex=1`, `pagesize=30`, `sort=posttime`, `source=web`
- Parsing: `re[]` → `title`, `post_title`, `post_content`, `read_count`, `comment_count`, `user_type`

### HTML Fallback
- URL: `https://guba.eastmoney.com/list,{code}.html`
- Parsing: the `read` / `reply` / `title` fields on the list page

### Sentiment Algorithm
- Maintain a weight table of bullish/bearish keywords (scores of 1-3)
- Detect negation prefixes (不, 未, 没有, 非, 否认, 难以), and reverse the score when one is found
- Composite score = (bull - bear) / (bull + bear), in the range [-1, 1]
- > 0.15 is bullish, < -0.15 is bearish, otherwise neutral

## BSE (Beijing Stock Exchange, 北京证券交易所) Code Handling

### Code Prefix Rules
- BSE stock codes **start with 8**; common prefixes are 83, 87, 88, 89.
- In some data sources (such as Eastmoney), BSE codes carry a `BJ` prefix (for example `BJ430047`).
- **The script handles this uniformly:** before calling the Guba (股吧) API, it automatically strips the `BJ` prefix and keeps only the pure numeric code (such as `430047`).

### Guba API Parameter Notes
- The `stockcode` parameter of the main Guba API **accepts only pure numeric codes**, not prefixed formats.
- If a code with the `BJ` prefix is passed in, the API returns empty data or an error.
- Therefore, before building a `guba` request, the script first cleans the code with `code = code.replace("BJ", "")`.

Skipped: nothing; the whole file is translated. Risk: I did not check that the listed endpoints or the CSRC channelid still work.
