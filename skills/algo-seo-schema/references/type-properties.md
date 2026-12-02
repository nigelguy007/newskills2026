# Type Properties by Schema.org Type

Every Schema.org type has three tiers of properties: **Required**, **Recommended**, and **Optional**. Google ignores schema that is missing required properties; recommended properties affect how complete the rich result looks.

The fields below are the ones Google actually enforces, not the full Schema.org specification list.

---

## FAQPage

**Triggers rich result:** FAQ accordion (questions and answers expand directly in the SERP)

| Property | Tier | Type | Description |
|------|------|------|------|
| `@type` | Required | Text | `"FAQPage"` |
| `mainEntity` | Required | Array of `Question` | Array of all question-and-answer pairs |
| `mainEntity[].@type` | Required | Text | `"Question"` |
| `mainEntity[].name` | Required | Text | Question text; must match the visible text on the page exactly |
| `mainEntity[].acceptedAnswer` | Required | `Answer` | |
| `mainEntity[].acceptedAnswer.@type` | Required | Text | `"Answer"` |
| `mainEntity[].acceptedAnswer.text` | Required | Text | Answer text; supports an HTML subset |

**Minimal working template:**

```json
{
  "@context": "https://schema.org",
  "@type": "FAQPage",
  "mainEntity": [
    {
      "@type": "Question",
      "name": "退貨期限是幾天？",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "商品到貨後 7 天內可申請退貨，需保持原包裝完整。"
      }
    }
  ]
}
```

**Common mistake:** writing `mainEntity` as an object instead of an array (even a single question must use an array).

---

## Product

**Triggers rich result:** Product card (price, rating, stock status)

| Property | Tier | Type | Description |
|------|------|------|------|
| `@type` | Required | Text | `"Product"` |
| `name` | Required | Text | Product name |
| `offers` | Required | `Offer` or `AggregateOffer` | Pricing information |
| `offers.@type` | Required | Text | `"Offer"` |
| `offers.price` | Required | Number/Text | Numeric string, e.g. `"299"` |
| `offers.priceCurrency` | Required | Text | ISO 4217, e.g. `"TWD"` |
| `offers.availability` | Required | URL | `https://schema.org/InStock`, etc. |
| `image` | Recommended | URL or Array | Product image, at least a 1:1 aspect ratio |
| `description` | Recommended | Text | |
| `brand` | Recommended | `Brand` | `{"@type":"Brand","name":"..."}` |
| `aggregateRating` | Recommended | `AggregateRating` | Required for star ratings to display |
| `aggregateRating.ratingValue` | Recommended | Number | 1.0–5.0 |
| `aggregateRating.reviewCount` | Recommended | Integer | Must reflect an actual number of reviews |
| `sku` | Optional | Text | |
| `gtin` | Optional | Text | EAN / UPC |

**Valid values for `offers.availability`:**

```
https://schema.org/InStock
https://schema.org/OutOfStock
https://schema.org/PreOrder
https://schema.org/Discontinued
```

**Minimal working template (with rating):**

```json
{
  "@context": "https://schema.org",
  "@type": "Product",
  "name": "無線藍牙耳機 Pro X",
  "image": "https://example.com/images/headphone-pro-x.jpg",
  "description": "主動降噪，續航 30 小時。",
  "brand": {"@type": "Brand", "name": "SoundMax"},
  "offers": {
    "@type": "Offer",
    "price": "2990",
    "priceCurrency": "TWD",
    "availability": "https://schema.org/InStock"
  },
  "aggregateRating": {
    "@type": "AggregateRating",
    "ratingValue": "4.6",
    "reviewCount": "83"
  }
}
```

**IRON LAW reinforcement:** `aggregateRating.reviewCount` must match the number of reviews actually visible on the page. If the page shows 5 reviews and the schema says 83, that is a violation.

---

## Article / NewsArticle / BlogPosting

**Triggers rich result:** Top Stories carousel (NewsArticle only), article snippet

Type selection decision tree:

```
Is it a timely report from a news outlet?
├── Yes → NewsArticle
└── No
    ├── Is it a personal or brand blog post? → BlogPosting
    └── Other long-form content → Article
```

| Property | Tier | Type | Description |
|------|------|------|------|
| `@type` | Required | Text | See the decision tree above |
| `headline` | Required | Text | Title, ≤ 110 characters |
| `image` | Required | URL or Array | At least 1200px wide, 16:9 preferred |
| `datePublished` | Required | DateTime | ISO 8601, `"2025-03-15T09:00:00+08:00"` |
| `dateModified` | Recommended | DateTime | Last updated time |
| `author` | Required | `Person` or `Organization` | |
| `author.@type` | Required | Text | `"Person"` or `"Organization"` |
| `author.name` | Required | Text | |
| `publisher` | Recommended | `Organization` | |
| `publisher.name` | Recommended | Text | |
| `publisher.logo` | Recommended | `ImageObject` | Within 600×60px |

**`publisher.logo` specification:**

```json
"publisher": {
  "@type": "Organization",
  "name": "Asgard Tech",
  "logo": {
    "@type": "ImageObject",
    "url": "https://example.com/logo.png",
    "width": 300,
    "height": 60
  }
}
```

---

## BreadcrumbList

**Triggers rich result:** URL path display in the SERP (Home > Category > Product)

| Property | Tier | Type | Description |
|------|------|------|------|
| `@type` | Required | Text | `"BreadcrumbList"` |
| `itemListElement` | Required | Array of `ListItem` | Ordered by level |
| `itemListElement[].@type` | Required | Text | `"ListItem"` |
| `itemListElement[].position` | Required | Integer | Starts at 1 |
| `itemListElement[].name` | Required | Text | Level name |
| `itemListElement[].item` | Required (except last page) | URL | May be omitted on the last page |

```json
{
  "@context": "https://schema.org",
  "@type": "BreadcrumbList",
  "itemListElement": [
    {"@type": "ListItem", "position": 1, "name": "首頁", "item": "https://example.com"},
    {"@type": "ListItem", "position": 2, "name": "耳機", "item": "https://example.com/headphones"},
    {"@type": "ListItem", "position": 3, "name": "無線藍牙耳機 Pro X"}
  ]
}
```

---

## HowTo

**Triggers rich result:** Step-by-step instructions with images (desktop sometimes shows thumbnails)

| Property | Tier | Type | Description |
|------|------|------|------|
| `@type` | Required | Text | `"HowTo"` |
| `name` | Required | Text | Title of the instructions |
| `step` | Required | Array of `HowToStep` | |
| `step[].@type` | Required | Text | `"HowToStep"` |
| `step[].name` | Required | Text | Step title |
| `step[].text` | Required | Text | Step description |
| `step[].image` | Optional | URL | Step screenshot |
| `totalTime` | Recommended | Duration | ISO 8601, `"PT30M"` = 30 minutes |
| `estimatedCost` | Optional | `MonetaryAmount` | |

---

## Event

**Triggers rich result:** Event card (date, location, ticket price)

| Property | Tier | Type | Description |
|------|------|------|------|
| `@type` | Required | Text | `"Event"` |
| `name` | Required | Text | Event name |
| `startDate` | Required | DateTime | ISO 8601 with time zone |
| `endDate` | Recommended | DateTime | |
| `location` | Required | `Place` or `VirtualLocation` | |
| `location.@type` | Required | Text | |
| `location.name` | Required (Place) | Text | Venue name |
| `location.address` | Required (Place) | `PostalAddress` or Text | |
| `eventStatus` | Recommended | URL | `https://schema.org/EventScheduled`, etc. |
| `eventAttendanceMode` | Recommended | URL | Online / offline / mixed |
| `offers` | Optional | `Offer` | Ticket price information |

**Valid values for `eventAttendanceMode`:**

```
https://schema.org/OfflineEventAttendanceMode   # In person
https://schema.org/OnlineEventAttendanceMode    # Online
https://schema.org/MixedEventAttendanceMode     # Mixed
```

---

## Organization / LocalBusiness

**Triggers rich result:** Knowledge Graph side panel, local business information

`LocalBusiness` inherits from `Organization` and adds address and opening hours.

| Property | Tier | Type | Description |
|------|------|------|------|
| `@type` | Required | Text | `"LocalBusiness"` or a subtype such as `"Restaurant"` |
| `name` | Required | Text | |
| `address` | Required | `PostalAddress` | |
| `address.streetAddress` | Required | Text | |
| `address.addressLocality` | Required | Text | City |
| `address.addressRegion` | Optional | Text | County/city |
| `address.addressCountry` | Required | Text | ISO 3166-1, `"TW"` |
| `telephone` | Recommended | Text | `"+886-2-1234-5678"` |
| `openingHoursSpecification` | Recommended | Array | Daily opening hours |
| `geo` | Recommended | `GeoCoordinates` | Latitude/longitude |

**`openingHoursSpecification` template:**

```json
"openingHoursSpecification": [
  {
    "@type": "OpeningHoursSpecification",
    "dayOfWeek": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
    "opens": "09:00",
    "closes": "18:00"
  },
  {
    "@type": "OpeningHoursSpecification",
    "dayOfWeek": ["Saturday"],
    "opens": "10:00",
    "closes": "16:00"
  }
]
```

---

## Combining Multiple Types (Same Page)

When a page needs more than one schema (for example, a product page needs both Product and BreadcrumbList), use a JSON array:

```html
<script type="application/ld+json">
[
  {
    "@context": "https://schema.org",
    "@type": "BreadcrumbList",
    "itemListElement": [...]
  },
  {
    "@context": "https://schema.org",
    "@type": "Product",
    "name": "...",
    "offers": {...}
  }
]
</script>
```

You can also put several in a single `<script>` tag or split them across multiple `<script>` tags; Google accepts both.

---

## Required Properties Quick Reference

| Schema type | Absolutely required (ignored if missing) |
|------------|------------------------|
| FAQPage | `mainEntity[].name`, `mainEntity[].acceptedAnswer.text` |
| Product | `name`, `offers.price`, `offers.priceCurrency`, `offers.availability` |
| Article | `headline`, `image`, `datePublished`, `author.name` |
| NewsArticle | Same as Article (`publisher` is effectively required for Top Stories) |
| BreadcrumbList | `itemListElement[].position`, `itemListElement[].name` |
| HowTo | `name`, `step[].name`, `step[].text` |
| Event | `name`, `startDate`, `location` |
| LocalBusiness | `name`, `address.streetAddress`, `address.addressCountry` |

---

## Applying the Type Specificity Principle

Following the type chain from general to specific, choose the most specific valid type:

```
Thing
└── Organization
    └── LocalBusiness
        ├── FoodEstablishment
        │   ├── Restaurant
        │   ├── CafeOrCoffeeShop
        │   └── FastFoodRestaurant
        └── Store
            ├── ClothingStore
            └── ElectronicsStore

CreativeWork
└── Article
    ├── NewsArticle
    │   └── ReportageNewsArticle
    ├── BlogPosting
    │   └── LiveBlogPosting
    └── TechArticle
```

Choosing the wrong type does not produce an error, but it reduces rich result eligibility. `BlogPosting` is not eligible for Top Stories; `NewsArticle` is.
