---
name: hackernews-frontpage
description: Scrapes the Hacker News front page through a browser skill and returns the top 30 stories as JSON, with rank, title, URL, point count and comment count. Use when asked to 'scrape hacker news frontpage', 'get hn top stories' or 'latest hacker news stories'.
host: news.ycombinator.com
trusted: true
source: human
version: 1.0.0
args: []
triggers:
- scrape hacker news frontpage
- scrape hn frontpage
- get hn top stories
- latest hacker news stories
license: MIT
---

## When to use

- Pulling today's Hacker News front-page stories into structured data
- Checking current top HN posts by points and comment counts
- Testing the scraper against its captured HTML fixture

# Hacker News front-page scraper

Scrapes the Hacker News (`news.ycombinator.com`) front page and returns the
top 30 stories as JSON. Each story has its rank, title, link URL, point count,
and comment count.

## Usage

```
$ $B skill run hackernews-frontpage
{
  "stories": [
    { "rank": 1, "title": "...", "url": "...", "points": 412, "comments": 87 },
    ...
  ],
  "count": 30
}
```

## How it works

1. Navigates to `https://news.ycombinator.com` via the daemon.
2. Reads the page HTML.
3. Parses each story row (HN's stable `tr.athing` structure) into a typed
   `Story` record.
4. Emits a single JSON document on stdout.

## Why this is the reference skill

`hackernews-frontpage` is the smallest interesting browser-skill: no auth,
stable HTML, deterministic output, file-fixture-friendly. Every Phase 1
component (SDK, scoped tokens, three-tier lookup, spawn lifecycle) is
exercised by `$B skill run hackernews-frontpage` and the bundled
`script.test.ts`.

When the HN HTML rotates and our selectors break, the test fails against the
captured fixture before users notice. That's the point.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [garrytan/gstack](https://github.com/garrytan/gstack) (commit `d078622b7353`), licensed under **MIT**. The original licence text is in `LICENSES/garrytan__gstack.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
