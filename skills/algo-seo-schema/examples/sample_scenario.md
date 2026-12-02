# Example: E-commerce Product Page Schema for a Taiwanese Health Supplement Brand (台灣保健品牌)

## Scenario

**Company:** VitaPlus 健康生技 (VitaPlus Health Biotech, a Taiwanese e-commerce brand)
**Need:** On Google search results, its product pages show only a plain blue link, while competitors' pages have rich snippets with star ratings, price and stock status. The SEO lead wants to add structured data to the product page for the flagship product, "薑黃複方膠囊 60 粒裝" (Turmeric Complex Capsules, 60-count bottle).

Content visible on the page (what users can see):
- Product name: 薑黃複方膠囊 60 粒裝 (Turmeric Complex Capsules, 60-count bottle)
- Brand: VitaPlus
- Price: NT$890
- Stock: In stock
- Rating: 4.6 stars (312 reviews)
- Description: 含天然薑黃素 500mg + 黑胡椒萃取，增強吸收率。 (Contains 500mg natural curcumin + black pepper extract to enhance absorption.)
- SKU: VP-TURMERIC-60

---

## Analysis

### Phase 1: Input Validation

**Page type identified:** Product (e-commerce product page)

**Required property check (Google Product requirements):**

| Property | Visible content | Status |
|------|---------|------|
| `name` | 薑黃複方膠囊 60 粒裝 | ✅ |
| `offers.price` | NT$890 | ✅ |
| `offers.priceCurrency` | TWD | ✅ |
| `offers.availability` | In stock (有庫存) | ✅ |
| `aggregateRating.ratingValue` | 4.6 | ✅ |
| `aggregateRating.reviewCount` | 312 | ✅ |

Gate passed: all required fields are visible on the page.

### Phase 2: Core Algorithm

**Type selection:** `Product` (the most specific type, preferred over `Thing`)

**Property mapping:**
- `name` → the page's H1 heading
- `brand.@type` → `Brand`, `name` → "VitaPlus"
- `offers` → nested `Offer` object containing price, currency and availability
- `offers.availability` → `https://schema.org/InStock` (matches the "In stock" text on the page)
- `aggregateRating` → nested object, `ratingValue: 4.6`, `reviewCount: 312`
- `sku` → VP-TURMERIC-60

**Nesting check:** `Product > Offer` (one level), `Product > AggregateRating` (one level). The depth is manageable and carries no risk.

**IRON LAW check:**
> Is there no long text beyond `description` shown on the page? → There is. The description text is visible, so it is safe to include.
> Are the rating of 4.6 and the 312 reviews real numbers displayed on the page? → Yes. ✅

### Phase 3: Verification Plan

After generating the markup, paste it into the [Google Rich Results Test](https://search.google.com/test/rich-results) and confirm:
- A Product rich result is detected
- `errors: 0`
- `offers` and `aggregateRating` both expand with nothing missing

---

## Result

```json
{
  "schema": {
    "@context": "https://schema.org",
    "@type": "Product",
    "name": "薑黃複方膠囊 60 粒裝",
    "sku": "VP-TURMERIC-60",
    "description": "含天然薑黃素 500mg + 黑胡椒萃取，增強吸收率。",
    "brand": {
      "@type": "Brand",
      "name": "VitaPlus"
    },
    "offers": {
      "@type": "Offer",
      "price": "890",
      "priceCurrency": "TWD",
      "availability": "https://schema.org/InStock",
      "url": "https://www.vitaplus.com.tw/products/turmeric-60"
    },
    "aggregateRating": {
      "@type": "AggregateRating",
      "ratingValue": "4.6",
      "reviewCount": "312"
    }
  },
  "validation": {
    "errors": 0,
    "warnings": 1,
    "eligible_rich_results": ["Product snippet", "Review snippet"]
  }
}
```

**Notes:**
- `warnings: 1`: the `image` field is missing. Google recommends including it, but it is not required. Add the main product image URL (`"image": "https://www.vitaplus.com.tw/images/turmeric-60.jpg"`) to maximize the chance of a rich result being shown.
- `offers.url` should point to the canonical URL, to avoid duplicates caused by variant pages.

**Where to insert it:**

```html
<head>
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "Product",
    "name": "薑黃複方膠囊 60 粒裝",
    ...
  }
  </script>
</head>
```

**Expected effect:** Once the page passes the Google Rich Results Test, a Product entry will appear in the Search Console "Rich results" report. After roughly 2–4 weeks of indexing, the SERP should start showing the star rating and price card.
