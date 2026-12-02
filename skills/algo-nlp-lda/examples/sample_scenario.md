I'll create the file directly with the Write tool (this is a local working-directory operation and doesn't need QMD):

The file content to write to `algo-nlp-lda/examples/sample_scenario.md`:

```markdown
# Example: Discovering Topics in E-commerce Customer Reviews

## Scenario

**Company:** TrendMart (a mid-sized cross-border e-commerce company in Taiwan, 200,000 orders per month)  
**Date:** 2026-03-15  
**Asked by:** Lisa, Product Analyst

Over the past 18 months, TrendMart has accumulated **42,000 Traditional Chinese customer reviews** across four categories: beauty, consumer electronics (3C), home goods, and apparel. The customer service manager complains: "Every week I have to read 500 negative reviews by hand, and there's no way to get through them all." Lisa wants to automatically discover the recurring topics in the reviews so customer service can prioritize by topic instead of reading review by review.

Lisa's original question: "I have a pile of reviews. Can you help me pull out the main complaint topics?"

---

## Analysis

### Phase 1: Input Validation (Preprocessing)

**Raw corpus statistics:**
- Documents: 42,000 reviews
- Average length: 87 characters (shortest 5, longest 632)
- Date range: 2024-09-01 ~ 2026-03-01

**Cleaning steps:**
1. Remove short reviews (< 15 characters) → 38,200 reviews remain (LDA is unreliable on short texts)
2. Traditional Chinese word segmentation: jieba plus a custom dictionary (adding e-commerce terms such as "refund," "damaged packaging," and "color difference")
3. Stop-word removal: 280 words such as "of," "-ed," "is," "very," "really," and "feel"
4. Filter out low-frequency terms (appearing in < 5 documents) and high-frequency terms (appearing in > 40% of documents)

**Final DTM (document-term matrix):**
- Valid documents: 38,200 reviews
- Vocabulary size: 11,340 terms
- ✅ Gate passed: the DTM is clean and the vocabulary size is within a reasonable range (1K-50K)

---

### Phase 2: Core Algorithm (Running LDA)

**Choosing K:**
- Heuristic formula: √(38200/2) ≈ 138 → far too many; e-commerce reviews have a limited number of topics
- Actual sweep range: K = 5, 8, 10, 12, 15, 20
- Coherence (C_v) results:

| K  | Avg. C_v | Notes |
|----|---------|------|
| 5  | 0.41    | Topics too coarse; beauty and apparel mixed together |
| 8  | 0.51    | Clear improvement |
| **10** | **0.58** | **Best inflection point** |
| 12 | 0.56    | Slight drop; duplicate topics appear |
| 15 | 0.49    | Topics start to fragment |

**Decision: K = 10** (highest coherence, and 10 topics is a reasonable cognitive load for the customer service team)

**Hyperparameter settings:**
- α = 50/10 = 5.0 (allows each review to mix multiple topics)
- β = 0.01
- Gibbs sampling: 1,500 iterations, burn-in 500

**Multi-run stability check:**  
Ran 3 times with 3 different random seeds; top-5 word overlap > 85% → topics are stable.

---

### Phase 3: Verification (Topic Interpretation)

**Top words and manual labels for the 10 topics:**

| Topic ID | Top 10 Words | Manual Label | Coherence |
|----------|------------|---------|-----------|
| 0 | logistics, delivery, courier, arrival, delay, parcel, shipping, timeliness, dispatch, received | Logistics & Delivery | 0.68 |
| 1 | color difference, color, photo, actual item, discrepancy, picture, description, deviation, photographed, color cast | Color Mismatch / Not as Described | 0.62 |
| 2 | quality, workmanship, material, durable, texture, stitching, fabric, materials used, feel, tailoring | Product Quality | 0.61 |
| 3 | refund, return, customer service, handling, application, reply, attitude, communication, after-sales, resolve | After-Sales Service / Returns & Exchanges | 0.59 |
| 4 | packaging, outer box, carton, damaged, crushed, protection, received, appearance, dent, bubble wrap | Packaging Quality | 0.57 |
| 5 | size, sizing, fit, runs small, runs large, well-fitting, size chart, suggestion, size up, tried on | Size / Fit | 0.55 |
| 6 | fragrance, scent, ingredients, allergy, irritation, moisturizing, effect, skin type, sensitive, efficacy | Beauty / Skincare Effectiveness | 0.60 |
| 7 | screen, battery, charging, features, operation, system, connectivity, Bluetooth, settings, malfunction | 3C Product Functionality | 0.63 |
| 8 | price, cheap, good deal, worth it, value for money, comparison, promotion, offer, discount, cost-effectiveness | Price Perception | 0.53 |
| 9 | taste, ingredients, fresh, texture, expired, food, expiry date, storage, preservation, additives | Food / Shelf Life | 0.56 |

**Average coherence: 0.574** → acceptable (an industry rule of thumb is that 0.45-0.65 is passing)

✅ Gate passed: all 10 topics can be interpreted by a human, and there are no "junk topics" (top words made up entirely of meaningless terms)

---

### Phase 4: Document Assignment

Each review is assigned its dominant topic (the topic with the highest proportion) as its primary category:

| Topic | Documents | Share |
|------|--------|------|
| Logistics & Delivery | 7,840 | 20.5% |
| Color Mismatch / Not as Described | 5,920 | 15.5% |
| Product Quality | 5,350 | 14.0% |
| After-Sales Service / Returns & Exchanges | 4,580 | 12.0% |
| Packaging Quality | 3,820 | 10.0% |
| Size / Fit | 3,440 | 9.0% |
| Beauty / Skincare Effectiveness | 2,670 | 7.0% |
| 3C Product Functionality | 2,290 | 6.0% |
| Price Perception | 1,910 | 5.0% |
| Food / Shelf Life | 380 | 1.0% |

---

## Result

```json
{
  "topics": [
    {"id": 0, "label": "Logistics & Delivery", "top_words": ["logistics","delivery","courier","arrival","delay","parcel","shipping","timeliness","dispatch","received"], "coherence": 0.68},
    {"id": 1, "label": "Color Mismatch / Not as Described", "top_words": ["color difference","color","photo","actual item","discrepancy","picture","description","deviation","photographed","color cast"], "coherence": 0.62},
    {"id": 2, "label": "Product Quality", "top_words": ["quality","workmanship","material","durable","texture","stitching","fabric","materials used","feel","tailoring"], "coherence": 0.61},
    {"id": 3, "label": "After-Sales Service / Returns & Exchanges", "top_words": ["refund","return","customer service","handling","application","reply","attitude","communication","after-sales","resolve"], "coherence": 0.59},
    {"id": 4, "label": "Packaging Quality", "top_words": ["packaging","outer box","carton","damaged","crushed","protection","received","appearance","dent","bubble wrap"], "coherence": 0.57}
  ],
  "doc_topics": [
    {"doc_id": "r_00142", "dominant_topic": 0, "topic_distribution": [0.71, 0.08, 0.05, 0.09, 0.07]},
    {"doc_id": "r_00891", "dominant_topic": 1, "topic_distribution": [0.04, 0.65, 0.12, 0.10, 0.09]},
    {"doc_id": "r_02033", "dominant_topic": 3, "topic_distribution": [0.06, 0.07, 0.11, 0.68, 0.08]}
  ],
  "metadata": {
    "K": 10,
    "coherence_avg": 0.574,
    "documents": 38200,
    "vocabulary": 11340,
    "iterations": 1500,
    "random_seeds_tested": 3,
    "stability": "high (>85% top-5 overlap)"
  }
}
```

**Recommended actions for Lisa:**

1. **Prioritize "Logistics & Delivery" (20.5%, 7,840 reviews):** It has the largest share and consists mostly of timeliness complaints, so it can be taken straight to the logistics provider's SLA discussion.
2. **"Color Mismatch / Not as Described" (15.5%)** is a problem that can be solved systematically: requiring sellers to provide color-calibrated photos should reduce this type of complaint.
3. **Note: the LDA topic labels are named manually by the analyst based on the top words**, not generated automatically by the algorithm. If someone new takes over later, the label definitions need to be re-confirmed.
4. **Seasonal tracking:** Re-run LDA once per quarter. Promotional seasons (Double 11 (雙11), Lunar New Year (春節)) generate temporary topics (such as "free gift" and "limited edition"), and a static LDA model cannot capture dynamic topics.
```

That is the complete content of `sample_scenario.md`. Once you've confirmed it, I can write it directly to `algo-nlp-lda/examples/sample_scenario.md`.
