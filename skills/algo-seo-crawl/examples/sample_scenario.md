# Example: E-commerce Site Audit Before Replatforming

## Scenario

Maya, an engineer at Pinkoi (a Taiwanese designer e-commerce platform), is preparing to migrate the site from a legacy PHP architecture to Next.js. Before the migration she needs a thorough picture of the current site structure: which page types exist, how link depth is distributed, which pages are orphaned, and where the crawler traps are. She asks:

> "I need to crawl all of the product category pages and static content pages on pinkoi.com before the migration, so I know the total page count and link structure and can verify that every page has a matching new URL after the migration. Max depth 3 levels, and run a 500-page pilot first."

---

## Analysis

### Phase 1: Input Validation

**Seed URL:** `https://www.pinkoi.com`
**Scope:** Same domain only (`www.pinkoi.com`), excluding `blog.pinkoi.com`
**Limits:** max_depth=3, max_pages=500

**robots.txt check** — first GET `https://www.pinkoi.com/robots.txt`:

```
User-agent: *
Disallow: /cart
Disallow: /checkout
Disallow: /account
Disallow: /api/
Crawl-delay: 2
```

Gate ✅: the seed URL is valid, robots.txt has been parsed, the crawl delay is set to **2 seconds** (not the default 1 second), and the list of disallowed paths has been loaded.

---

### Phase 2: Core Algorithm

**Frontier initialization:**

```python
frontier = PriorityQueue()
frontier.put((0, "https://www.pinkoi.com"))  # (depth, url)
visited = set()
per_domain_semaphore = asyncio.Semaphore(3)  # max 3 concurrent requests per domain
crawl_delay = 2.0  # from robots.txt
```

**URL normalization rules (to avoid duplicate fetches):**

| Original URL | Normalized |
|---------|---------|
| `https://www.pinkoi.com/category/Home/` | `https://www.pinkoi.com/category/home` |
| `https://www.pinkoi.com/product/abc?ref=banner&sort=new` | `https://www.pinkoi.com/product/abc?ref=banner&sort=new` (query params sorted and kept) |
| `http://www.pinkoi.com/category/art` | `https://www.pinkoi.com/category/art` (HTTP→HTTPS normalization) |

**Trap detection (problem actually encountered):**

At depth 2, the following URL pattern appeared:
```
/search?q=ring&page=1
/search?q=ring&page=2
...
/search?q=ring&page=847
```

→ Set a URL pattern filter: add the `/search` path to the blacklist (paginated search results are a crawler trap, not structural pages).

**Redirect handling:**

`/category/Stationery` → 301 → `/category/stationery` → follow it, store the final URL, and record the original URL as a redirect. Stop and log an error after more than 5 hops.

---

### Phase 3: Crawl Results Summary (500-page pilot)

Depth distribution:

| Depth | Pages |
|-------|------|
| 0 | 1 (homepage) |
| 1 | 47 |
| 2 | 312 |
| 3 | 140 |

Page types found (inferred from URL patterns + `<title>`):

| Type | Count | Example |
|------|------|------|
| Category pages | 89 | `/category/jewelry` |
| Designer store pages | 203 | `/store/sunflower-studio` |
| Product pages | 157 | `/product/3b2k9o2` |
| Static content pages | 31 | `/about`, `/press`, `/sustainability` |
| Redirect (301) | 14 | `/category/Stationery` |
| Soft 404 | 6 | Status code 200 but `<title>` contains "Page not found" |
| Blocked by robots.txt | 0 | ✅ Correctly skipped |

---

### Phase 4: Verification

```
✅ robots.txt violations: 0 (/cart, /checkout, /account, /api/ never entered the frontier)
✅ Duplicate pages: 0 (URL normalization worked)
✅ Crawler traps: /search pagination successfully blocked, saving roughly 800+ useless URLs
⚠️  6 soft 404s detected; manual review needed to confirm whether they are retired pages
⚠️  14 source URLs with 301 redirects need matching rules in the migration plan
```

---

## Result

```json
{
  "pages": [
    {"url": "https://www.pinkoi.com", "status": 200, "title": "Pinkoi — Asia's Leading Design Shopping Platform", "links_out": 87, "depth": 0},
    {"url": "https://www.pinkoi.com/category/jewelry", "status": 200, "title": "Jewelry | Pinkoi", "links_out": 43, "depth": 1},
    {"url": "https://www.pinkoi.com/store/sunflower-studio", "status": 200, "title": "Sunflower Studio | Pinkoi", "links_out": 12, "depth": 2},
    {"url": "https://www.pinkoi.com/category/Stationery", "status": 301, "title": null, "links_out": 0, "depth": 1, "redirect_to": "https://www.pinkoi.com/category/stationery"}
  ],
  "metadata": {
    "pages_crawled": 500,
    "errors": 6,
    "redirects": 14,
    "soft_404s": 6,
    "traps_blocked": 847,
    "duration_seconds": 1040,
    "domain": "www.pinkoi.com",
    "crawl_delay_used": 2.0,
    "robots_violations": 0
  }
}
```

**Maya's follow-up actions:**

1. Add the 14 source URLs with 301 redirects to the redirects list in Next.js's `next.config.js`
2. Check whether to keep the 6 soft 404 pages; if they are retired, return a true 410 in the new architecture
3. Once the pilot passes, remove the max_pages limit and run a full crawl of the whole site at depth 4, expected to fetch roughly 8,000–12,000 pages
