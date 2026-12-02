# Output Data Structure

Every intelligence item that `scripts/fetch_intel.py` outputs is a dictionary serialized from `InfoItem`.

## InfoItem fields

| Field | Type | Description |
|---|---|---|
| `item_id` | `str` | Deterministic ID made from the first 16 characters of the SHA256 of `source_id:title:url` |
| `source_id` | `str` | Internal source ID, such as `cn_sina`, `policy_csrc`, `guba_000001` |
| `source_name` | `str` | Readable source name, such as `sina`, `证监会` (CSRC), `东方财富股吧` (Eastmoney Guba forum) |
| `title` | `str` | Title |
| `summary` | `str` | Summary / body excerpt |
| `url` | `str` | Link to the original article (may be empty) |
| `category` | `str` | Category: `market` / `policy` / `global` / `social` |
| `priority` | `str` | Priority: `breaking` / `high` / `normal` / `low` |
| `tags` | `list[str]` | Source tags, such as sector and topic |
| `related_symbols` | `list[str]` | 6-digit A-share (A股) stock codes extracted from the title/summary |
| `published_at` | `str` | Publication time. Chinese newsflashes use `YYYY-MM-DD HH:MM:SS`; policy sources use `YYYY-MM-DD` or `YYYY-MM-DD HH:MM:SS` (depending on the source); Guba (股吧) uses the fetch time (approximate) |
| `fetched_at` | `str` | Fetch time (UTC) |
| `extra` | `dict` | Additional fields, such as the policy `impact_category` and the Guba `sentiment_score` |

## category values

- `market`: Chinese financial newsflashes
- `policy`: regulatory / policy announcements
- `global`: Sina 7x24 global news
- `social`: Guba / social media sentiment

## priority values

- `breaking`: the Chinese newsflash source marked it as important / high priority
- `high`: the policy source matched high-impact keywords
- `normal`: ordinary item
- `low`: reserved, not currently used

## extra examples

### Policy source

```json
{
  "impact_category": "monetary"
}
```

### Guba source

```json
{
  "sentiment": "bullish",
  "sentiment_score": 0.35,
  "post_count_24h": 30
}
```
