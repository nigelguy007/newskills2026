# Example: Backlink Audit for a Taiwan E-Commerce Website

## Scenario

**User question:**

> We are "Mokuzai Home" (木質家居, mokuzai.tw), a mid-sized Taiwanese furniture e-commerce company. Our organic search traffic has dropped 22% over the past three months. Our SEO consultant suspects a Google penalty. Please evaluate our backlink quality, identify the toxic links that need to be disavowed, and assess the overall health of our link profile.

**Background:**
- The site has been live for 4 years. Main products: solid wood dining tables, sofas, and storage furniture
- In late 2024 we hired an outsourced agency for "SEO ranking boosts," and later discovered they had used bulk link building
- 487 backlinks exported from Ahrefs, covering 234 referring domains
- Export date: 2025-03-10

---

## Analysis

### Phase 1: Input Validation

The exported data was checked for completeness of required fields:

| Field | Status |
|------|------|
| Referring domain | ✅ |
| Domain Rating (DR) | ✅ |
| Anchor text | ✅ |
| Link type (do/nofollow) | ✅ |
| First seen date | ✅ |

**Gate passed** — 487 links across 234 referring domains; the data is suitable for analysis.

---

### Phase 2: Core Algorithm

**Step 1: Deduplicate by referring domain**

487 raw links → 234 unique referring domains (some sites contribute multiple links; after deduplication, each domain is represented by its highest-DR link).

**Step 2: DR distribution scoring**

| DR range | Number of domains | Share | Rating |
|---------|-----------|------|------|
| DR 60+ | 18 | 7.7% | High quality |
| DR 20–59 | 67 | 28.6% | Medium |
| DR 1–19 | 89 | 38.0% | Low quality |
| DR 0 (new/dead sites) | 60 | 25.6% | Suspicious |

Average DR: **21.3** (the typical Taiwanese e-commerce average is about 28–35, so this is low)

**Step 3: Flagging toxic links**

Filter criteria:

1. DR < 10 with more than 3 links (a signature of bulk link building)
2. Languages other than Chinese or English (Vietnamese and Russian junk link farms)
3. Domains containing known PBN (private blog network) name patterns such as `bestlinks`, `seolinkfarm`, `guestpost99`
4. Linking pages whose titles have nothing to do with furniture (e.g., gambling, pharmaceuticals, adult content)

Result: **41 referring domains flagged as toxic**

| Type | Count | Typical characteristics |
|------|------|---------|
| Link farm | 19 | DR 0–3; pages contain only lists of links, no substantive content |
| PBN domains | 12 | DR 8–15; multiple domains pointing to the same IP range |
| Irrelevant-language junk sites | 7 | .ru / .vn domains; pages in Russian/Vietnamese |
| Dead sites still counted | 3 | HTTP 500, but Ahrefs still shows their historical links |

**Step 4: Anchor text distribution analysis**

| Anchor text type | Share | Healthy benchmark | Status |
|-----------|------|---------|------|
| Brand name (木質家居, mokuzai) | 12% | 30–50% | ⚠️ Low |
| Naked URL (mokuzai.tw) | 8% | 15–25% | ⚠️ Low |
| Exact-match keyword (實木餐桌推薦, "recommended solid wood dining tables") | 41% | < 10% | 🔴 Severely too high |
| Partial-match keyword (餐桌, 家具, "dining table", "furniture") | 28% | 10–20% | ⚠️ High |
| Miscellaneous (點此, 更多, "click here", "more") | 11% | 10–20% | ✅ Normal |

**Diagnosis**: Exact-match keyword anchors account for 41%, far above the safe threshold (<10%). This is a classic sign of manual link building and closely matches the outsourced SEO agency's methods. It is the prime suspect for triggering the Google penalty.

---

### Phase 3: Verification

**Cross-validation**:

- The 41 toxic domains were checked against a blacklist of Moz Spam Score > 60; 37 overlapped
- The 4 low-DR domains not on the blacklist were reviewed manually:
  - 2 were confirmed to be small new blogs, not junk sites → removed from the disavow list
  - 2 were confirmed to be link farms → kept on the disavow list

**Final toxic list: 39 referring domains**

**Gate passed** — The anchor profile anomaly is confirmed, and the toxic link list has been verified.

---

### Phase 4: Link Profile Health Summary

**Time-series anomaly**:

Checking the first seen dates shows **78 new referring domains in a single month** between October and November 2024, far above the normal monthly average of 5–8. This spike coincides with the timing of the agency's work and is a typical signal of a Google algorithm update triggering a penalty.

---

## Result

```json
{
  "profile": {
    "referring_domains": 234,
    "avg_dr": 21.3,
    "toxic_count": 39,
    "anchor_diversity": 0.31,
    "dr_distribution": {
      "dr_60_plus": "7.7%",
      "dr_20_59": "28.6%",
      "dr_1_19": "38.0%",
      "dr_0": "25.6%"
    },
    "exact_match_anchor_ratio": "41%",
    "health_score": "Poor — Penalty Risk High"
  },
  "actions": [
    {
      "type": "disavow",
      "domains": [
        "bestlinks99.ru",
        "seofarm-tw.com",
        "guestpost-asia.vn",
        "... (39 domains in total)"
      ],
      "reason": "link farm pattern / PBN / irrelevant-language junk sites",
      "priority": "high",
      "deadline": "Submit to Google Disavow Tool before 2025-03-20"
    },
    {
      "type": "anchor_text_rebalancing",
      "target": "Reduce exact-match keyword anchors to below 10%",
      "method": "Stop all manual link building; earn natural branded-anchor links through PR and media exposure",
      "priority": "high"
    },
    {
      "type": "link_building",
      "focus": "DR 40+ Taiwanese home / design / lifestyle media",
      "targets": ["La Vie 行動家", "Shopping Design", "品味台灣生活"],
      "method": "Content partnerships, product reviews, expert columns",
      "priority": "medium"
    }
  ],
  "risk_flags": [
    "78 referring domains added in a single month in 2024-10 — risk of triggering Google's spam filter",
    "41% exact-match anchor ratio — far above the safe threshold, the main cause of the algorithmic penalty",
    "DR 0 dead sites make up 25.6% — dragging down overall profile quality"
  ],
  "metadata": {
    "tool": "ahrefs",
    "export_date": "2025-03-10",
    "analysis_date": "2025-03-12",
    "analyst": "algo-seo-backlink"
  }
}
```

**Action summary:**

1. **Immediately (this week)**: Submit the disavow file covering the 39 domains via Google Search Console
2. **Short term (1–3 months)**: Stop all manual link building and wait for Google to recrawl and apply the changes
3. **Medium term (3–6 months)**: Earn 5–10 high-quality DR 40+ links through genuine content partnerships to dilute the current unhealthy anchor text ratio
4. **Expected timeline**: The disavow typically takes about 2–3 months to take effect; traffic recovery takes 4–6 months, depending on when Google re-evaluates the site

> **Note**: DA/DR are third-party estimates from Ahrefs/Moz, not official Google metrics. The effect of a disavow file cannot be seen immediately after submission. Do not resubmit or take additional actions out of anxiety while waiting.
