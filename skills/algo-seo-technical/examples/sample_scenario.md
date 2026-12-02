# Example: E-commerce Homepage Core Web Vitals Rescue

## Scenario

**Company:** FreshCart online grocery (freshcart.tw)
**Problem:** Google Search Console shows the homepage failing the "Page Experience" assessment. CrUX data for the last 28 days:

- LCP: 4.1s (Poor)
- INP: 220ms (Needs Improvement)
- CLS: 0.38 (Poor)

The marketing team noticed organic search traffic is down 18% from last quarter and suspects the Core Web Vitals failure is the cause. The engineers ran Lighthouse and got LCP 2.8s and CLS 0.05. That looks like a pass, yet Search Console still reports a failure.

**Question:** "Lighthouse says we pass. Why does Google say we fail?"

---

## Analysis

### Phase 1: Input Validation

**Clarify the lab vs. field gap (IRON LAW)**

Lighthouse simulates a fast 4G device on the local machine, but CrUX collects 75th-percentile data from real users. 62% of FreshCart's users are on low- to mid-range Android devices (per the CrUX device distribution), which differs significantly from the Lighthouse simulation environment.

| Metric | Lighthouse (Lab) | CrUX P75 (Field) | Verdict |
|--------|-----------------|------------------|------|
| LCP    | 2.8s            | 4.1s             | Poor |
| INP    | 90ms            | 220ms            | Needs Improvement |
| CLS    | 0.05            | 0.38             | Poor |

**Conclusion:** The lab environment underestimates real-world load. There are three separate problems in the field, and each needs to be investigated in turn.

---

### Phase 2: Core Algorithm

#### CLS = 0.38 (fix first, biggest impact)

Recording the homepage load in the Chrome DevTools Performance panel, the WebPageTest filmstrip shows:
- At 1.2s: the page renders the hero banner
- At 1.8s: the header ad slot (300×250) is injected, pushing the product cards below it down
- At 2.4s: the promo bar slides in from the top, pushing the content down again

**CLS attribution:** The elements that shift are the product cards, but the **cause** is that the ad slot and the promo bar do not reserve space.

Fix:
```html
<!-- 廣告容器預留高度 -->
<div class="ad-slot" style="min-height: 250px; width: 300px;">
  <!-- 廣告動態注入此處 -->
</div>

<!-- 促銷條改為 position:sticky，不推擠文件流 -->
<div class="promo-bar" style="position: sticky; top: 0;">
```

Estimated CLS after the fix: 0.06 (Good).

#### LCP = 4.1s (second priority)

The LCP element is the homepage hero image `hero-banner-2026q2.jpg` (820KB, uncompressed).

**Analysis path:**
1. TTFB: 380ms (acceptable)
2. The image has no `fetchpriority="high"`, so the browser loads it after the third-party scripts
3. The image is JPEG, with no WebP/AVIF version provided

Fix:
```html
<!-- 加入 preload + fetchpriority -->
<link rel="preload" as="image" href="/images/hero-banner.avif"
      fetchpriority="high" type="image/avif">

<img src="/images/hero-banner.avif"
     fetchpriority="high"
     width="1200" height="500"
     alt="本週生鮮特惠">
```

Also compress to AVIF: 820KB → an estimated ~95KB (-88%).

Estimated LCP after the fix: 2.1s (Good).

#### INP = 220ms (third priority)

Profiling shows that when a user clicks "Add to cart", a 180ms long task runs. It consists of:
- Synchronous localStorage reads and writes (cart state): 40ms
- A full-page re-render (the React state update triggers a parent re-render): 130ms

Fix:
```javascript
// 1. 將 localStorage 操作移至 requestIdleCallback
const addToCart = (item) => {
  // 立即更新 UI state（快速回饋）
  setCart(prev => [...prev, item]);

  // 延遲非關鍵的持久化
  requestIdleCallback(() => {
    localStorage.setItem('cart', JSON.stringify(cartRef.current));
  });
};

// 2. 用 React.memo 避免商品列表因購物車狀態更新而重渲
export const ProductGrid = React.memo(({ products }) => { ... });
```

Estimated INP after the fix: ~85ms (Good).

---

### Phase 3: Verification

**Lab confirmation:**
After deploying to staging, run Lighthouse (Mobile, 3× throttling):

| Metric | Before | After (Lab) |
|--------|--------|-------------|
| LCP    | 2.8s   | 1.9s        |
| INP    | 90ms   | 65ms        |
| CLS    | 0.05   | 0.04        |

**Note:** Better lab scores do not mean the work is done. Deploy to production and wait for the 28-day rolling CrUX window to update.

We recommend setting up a "Page Experience" alert in Search Console, with CrUX P75 data to be confirmed after 2026-05-08.

---

## Result

```json
{
  "audit": {
    "lcp": {
      "value_ms": 4100,
      "status": "poor",
      "element": "hero-banner-2026q2.jpg",
      "fixes": ["convert-to-avif", "add-fetchpriority-high", "add-preload-hint"],
      "expected_after_ms": 2100
    },
    "inp": {
      "value_ms": 220,
      "status": "needs_improvement",
      "cause": "synchronous-localstorage + full-tree-rerender",
      "fixes": ["requestIdleCallback-for-persistence", "React.memo-on-ProductGrid"],
      "expected_after_ms": 85
    },
    "cls": {
      "value": 0.38,
      "status": "poor",
      "shifted_element": ".product-card",
      "root_cause": "ad-slot-no-reserved-space + promo-bar-in-document-flow",
      "fixes": ["min-height-on-ad-slot", "sticky-promo-bar"],
      "expected_after": 0.06
    }
  },
  "priority_order": ["cls", "lcp", "inp"],
  "metadata": {
    "url": "https://freshcart.tw/",
    "data_source": "crux",
    "device": "mobile",
    "crux_percentile": 75,
    "lab_tool": "lighthouse-12.x",
    "field_confirmation_date": "2026-05-08"
  }
}
```

**Key reminders:**
- Passing Lighthouse ≠ Google counting it as a pass; always go by CrUX P75
- Fix CLS before LCP, since it has the worst score and the lowest fix cost
- If CrUX still has not improved after 28 days, check whether the CDN cache failed to purge old resources
