# Testing Notes

The tests in this directory use pytest and **make no external network requests**.

## Running

```bash
# Enter the skill directory (replace /path/to with the actual path)
cd /path/to/ashare-news-fetcher

# Run pytest with uv
uv run --with pytest pytest tests/test_fetch_intel.py -v
```

## Coverage

| Module | Description |
|---|---|
| Symbol extraction | Regex extraction of Shanghai/Shenzhen/ChiNext/STAR Market/Beijing Stock Exchange codes; excludes index codes; sorts multiple codes; 13-digit timestamps are not mismatched; extra_names mapping |
| Sentiment scoring |  bullish / bearish / neutral classification; negation prefixes (不/未/没有/非/否认/难以) flip polarity; score boundaries |
| InfoItem serialization | Field completeness; item_id is generated from the first 16 characters of the SHA-256 of `source_id:title:url`, so it is deterministic and unique; JSON round trip |
| Policy high-impact | Fiscal/monetary/regulatory/exchange keywords trigger `is_high_impact=True`; neutral headlines do not |
| URL / constants | The `_CLS_HOME` constant is the bare token `home`, and the URL is correct after concatenation; no false positive for absolute paths |
| HTML strip | Tag removal, empty strings, nested tags |
| Markdown output | Title, code and link all appear in the output; an empty list does not raise an error |
| Network-mocked fetchers | `tests/test_fetch_intel_network.py`: uses a fake `requests.Session` to cover the request/parse paths for the CSRC (China Securities Regulatory Commission, 证监会) JSON API, the PBOC (People's Bank of China, 央行) HTML pages, and the Cailian Press (财联社) / Wallstreetcn (华尔街见闻) / Eastmoney (东财) flash-news APIs |

## Dependencies

Running the tests requires `pytest`, `requests` and `beautifulsoup4`:

```bash
uv run --with pytest --with beautifulsoup4 --with requests pytest tests/ -v
```
