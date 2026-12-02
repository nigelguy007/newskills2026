Writing the example file directly:

```markdown
# Example: Diagnosing a Traffic Drop on a Taiwanese B2B SaaS Website

## Scenario

**Company**: Kernel Tech (果核科技), Taipei. It sells cloud accounting SaaS to small and mid-sized businesses. Website: kerneltech.com.tw  
**Situation**: Annie, the marketing lead, noticed that organic search traffic in Q1 2026 fell 34% from the previous quarter (GSC data: monthly clicks dropped from 18,200 to 12,000). The core keyword "cloud accounting software" (雲端會計軟體) fell from position 3 to position 9. The Q2 revenue target is 10 weeks away, and she needs to know the cause and which fixes to prioritize.

**User question**: "Why did our traffic suddenly drop so much? Can you run an SEO health check for us?"

---

## Analysis

### Step 1: Pin down the timing before checking the technical basics

GSC data shows the sharp decline began in the week of 2026-01-14. Cross-referencing history:
- 2025-12-28: The IT team deployed the new website (a Next.js rebuild) and took the old PHP site offline
- The timing matches closely → a technical problem introduced by the migration is highly likely

**IRON LAW check**: Investigate technical problems first; optimize content afterward.

---

### Step 2: Crawling and indexing (Crawlability)

**robots.txt check**  
`kerneltech.com.tw/robots.txt` contains:
```
User-agent: *
Disallow: /blog/
Disallow: /features/
```
This was a temporary setting from the migration that the engineers forgot to remove.  
→ **Google can no longer crawl /blog/ (52 articles) or /features/ (8 product pages)**. These two directories contributed 61% of the old site's organic traffic.

**Sitemap check**  
sitemap.xml exists, but it contains 134 old PHP URLs (such as `/features.php?id=3`). All of them return a 301 redirect to the new URL, so Google needs extra crawl rounds.

**Redirect chains**  
A Screaming Frog crawl found 23 pages with redirect chains of 3 or more hops (old PHP → temporary Next.js path → final URL).

**Canonical tags**  
The new site's homepage canonical points to `http://kerneltech.com.tw` (HTTP), while the live version is HTTPS. About 40 pages across the site have a canonical error for this reason.

---

### Step 3: Core Web Vitals (PageSpeed Insights, mobile)

| Metric | Current | Target | Status |
|------|------|------|------|
| LCP | 4.8s | < 2.5s | 🔴 |
| INP | 340ms | < 200ms | 🔴 |
| CLS | 0.09 | < 0.1 | 🟢 |

Main cause of LCP: the hero image (a 1.2MB WebP) does not use the `priority` attribute, so the Next.js Image component does not preload it.  
Main cause of INP: a third-party chat widget (Intercom) loads on the main thread and blocks interaction.

---

### Step 4: Mobile compatibility

Google's mobile-friendly test: passed (responsive design works).  
However, manual testing found that the comparison table on the pricing page needs horizontal scrolling at a 375px screen width → not severe, but it hurts UX.

---

### Step 5: On-page check of the core page (using the "cloud accounting software" target page as the example)

| Element | Current state | Problem |
|------|------|------|
| Title tag | "Kernel Tech - Cloud ERP Solutions" (34 chars) | Missing the primary keyword "cloud accounting software" |
| Meta description | Empty | Completely missing; Google auto-extracts body text |
| H1 | "Make bookkeeping easier" | No keyword; copy-driven but weak for SEO |
| URL | `/solutions/accounting-cloud` | Acceptable, but the old site used `/features/cloud-accounting`, which sits mid-chain in the 301 redirects |
| Image alt text | All 12 product screenshots are empty | Completely missing |
| Internal links | Homepage → this page: 0 links | Internal links broke after the migration |

---

### Step 6: Quick content quality assessment

- The 52 blog articles are blocked by robots.txt, so their rankings cannot be assessed at this stage
- Product pages average 380 words (820 on the old site) → content was cut heavily during the migration
- Core page "cloud accounting software": the top 3 competitors average 2,100 words, while Kernel Tech currently has 380 → thin content

---

## Result

```markdown
# SEO Audit: kerneltech.com.tw

## Summary
| Category | Score | Priority Issues |
|----------|-------|----------------|
| Crawlability | 🔴 | robots.txt blocks /blog/ and /features/ |
| Speed | 🔴 | LCP 4.8s (target 2.5s), INP 340ms |
| Mobile | 🟡 | Pricing page table overflows horizontally |
| On-Page | 🔴 | Core page title/H1/meta all lack the primary keyword |
| Content | 🔴 | Word count cut 54% after migration; /blog/ is completely unindexable |
| Backlinks | 🟢 | Domain authority stable (DA 38), no toxic link issues |

## Critical Issues (fix immediately, within this week)

1. **robots.txt blocking by mistake**  
   Remove `Disallow: /blog/` and `Disallow: /features/`  
   Impact: restores Google's crawling of 60 pages; indexed page count expected to recover in 4-6 weeks  
   Fix: edit `public/robots.txt`, then resubmit the sitemap in GSC

2. **Canonical HTTP → HTTPS error**  
   Change all site-wide canonical tags to start with `https://`  
   Impact: prevents Google from splitting traffic onto the HTTP version  
   Fix: in Next.js `<Head>`, set the canonical using an environment variable that injects the HTTPS origin

3. **Core product page Title + H1 + Meta**  
   Change `/solutions/accounting-cloud` to:  
   - Title: `Cloud Accounting Software | Kernel Tech — Top Choice for SMBs` (26 chars)  
   - H1: `Cloud Accounting Software for Taiwanese SMBs`  
   - Meta: `Kernel Tech cloud accounting software: automatic reconciliation, one-click tax filing, up and running in 3 minutes. Start your free trial today.` (54 chars)

## High Priority (within 30 days)

1. **Fix redirect chains**: change the 23 pages with 3+ hop chains to a single direct 301 (old PHP URL → final Next.js URL); expected to cut wasted crawl budget by 40%

2. **LCP optimization**: add the `priority` attribute to the hero image to enable preloading; lazy-load Intercom (`defer` strategy); target LCP < 2.5s

3. **Sitemap update**: remove the 134 old PHP URLs and keep only current HTTPS canonical URLs

4. **Restore content depth**: first expand the "cloud accounting software" page to 1,500+ words, adding feature descriptions, use cases and an FAQ

5. **Rebuild internal links**: add 2 anchor-text links each from the homepage and the pricing page to the core product page (anchor text: "cloud accounting software")

## Opportunities

1. **Submit quickly once the blog is unblocked**: right after fixing robots.txt, submit the sitemap in GSC; the 52 articles can re-enter the index within 2-4 weeks
2. **Long-tail keyword "accounting software recommendations"**: 1,900 monthly searches (Ahrefs) and competitor DR < 30, so existing blog articles can be used to break in
3. **Google Business Profile (local SEO in Taiwan)**: Kernel Tech has no GBP yet; creating one can bring extra visibility on local queries such as "Taipei accounting software"

## Action Plan
| Priority | Action | Impact | Effort | Timeline |
|----------|--------|--------|--------|----------|
| 1 | Fix robots.txt | H | L | This week |
| 2 | Fix site-wide canonicals | H | L | This week |
| 3 | On-page optimization for the core page | H | L | This week |
| 4 | Fix redirect chains | M | M | Week 2 |
| 5 | LCP/INP performance optimization | H | M | Weeks 2-3 |
| 6 | Update sitemap | M | L | Week 2 |
| 7 | Expand core page content to 1,500 words | H | M | Weeks 3-4 |
| 8 | Rebuild internal links | M | L | Week 3 |
| 9 | Create Google Business Profile | M | L | Week 4 |
```

> **Expected timeline**: After the robots.txt and canonical fixes, GSC indexed pages should recover to pre-migration levels within 4-6 weeks. Returning to position 3 is expected to take 8-12 weeks, depending on how quickly Google recrawls. SEO results are measured by the quarter, so a significant recovery should be visible before the end of Q2 (2026-06).
```
