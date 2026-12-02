# Example: Product Recommendation System for the Online Bookstore "Between Pages" (頁間)

## Scenario

"Between Pages" (頁間) is a mid-sized Taiwanese online bookstore with about 8,000 monthly active users and a catalog of 12,000 books. Right now the homepage only shows a bestseller list, and conversion is low. Product manager Vivian wants to add a "Readers who viewed this book also viewed…" feature to the book detail page. There is an existing purchase history database, but no explicit ratings.

**Existing data:**
- `user_purchases` table: 1.8 million purchase records (user_id, book_id, purchase_date)
- Active users (≥ 3 books purchased): about 6,200
- Popular books (purchased ≥ 10 times): about 4,800
- Matrix fill rate: 1.8 million / (6,200 × 4,800) ≈ 6.0%

---

## Analysis

### Phase 1: Input Validation

**Sparsity check:**
- Fill rate is 6.0%, above the 1% threshold ✓
- Average purchases per active user: 1.8 million / 6,200 ≈ 290 books (far above the minimum of 5) ✓
- Average purchases per popular book: 1.8 million / 4,800 ≈ 375 ✓

**Data type assessment:**  
Purchase records are **implicit feedback** (no explicit ratings). Encode "purchased" as 1 and "not purchased" as 0, and use the purchase count as a confidence weight (confidence = 1 + α × count, with α=40 as a common default).

**Algorithm choice: Item-based CF**  
Rationale: the catalog of 4,800 books is smaller than the 6,200 users, so the item-item similarity matrix (4,800²) is smaller and more stable than a user-user one (6,200²). Co-purchase relationships between books are also more stable over time than individual user tastes.

**Gate passed** — continue to Phase 2.

---

### Phase 2: Core Algorithm

**Build the co-occurrence matrix (sample subset, 5 books × 5 users):**

| | User A | User B | User C | User D | User E |
|---|---|---|---|---|---|
| Book 001 (The Girl with the Dragon Tattoo) | 1 | 1 | 0 | 1 | 0 |
| Book 002 (Millennium Trilogy II) | 1 | 1 | 0 | 0 | 0 |
| Book 003 (The Complete Sherlock Holmes) | 0 | 1 | 1 | 1 | 1 |
| Book 004 (Murder on the Orient Express) | 0 | 0 | 1 | 1 | 1 |
| Book 005 (Norwegian Wood) | 1 | 0 | 0 | 0 | 1 |

**Compute item-item cosine similarity (Book 001 against the other books):**

$$\text{sim}(i, j) = \frac{\sum_u r_{ui} \cdot r_{uj}}{\sqrt{\sum_u r_{ui}^2} \cdot \sqrt{\sum_u r_{uj}^2}}$$

- sim(001, 002) = (1·1 + 1·1) / (√3 × √2) = 2 / 2.449 = **0.816**
- sim(001, 003) = (1·1 + 1·1) / (√3 × √4) = 2 / 3.464 = **0.577**
- sim(001, 004) = (0 + 1·1) / (√3 × √3) = 1 / 3 = **0.333**
- sim(001, 005) = (1·1) / (√3 × √2) = 1 / 2.449 = **0.408**

**Top 3 most similar books to Book 001 (K=3):** Book 002 (0.816), Book 003 (0.577), Book 005 (0.408)

**Predict User E's interest score for Book 001:**  
User E has purchased: Book 003, Book 004, Book 005

$$\hat{r}_{E,001} = \frac{\sum_{j \in \text{rated}} \text{sim}(001, j) \cdot r_{Ej}}{\sum_{j \in \text{rated}} |\text{sim}(001, j)|}$$

$$= \frac{0.577 \times 1 + 0.333 \times 1 + 0.408 \times 1}{0.577 + 0.333 + 0.408} = \frac{1.318}{1.318} = 1.0$$

All of the books User E purchased are positively correlated with Book 001 → recommend.

---

### Phase 3: Verification

Randomly hold out 20% of the purchase records (360,000) as the test set, and train on the remaining 1.44 million.

**Evaluation metrics (Precision@K / Recall@K for implicit feedback):**

| K | Precision@K | Recall@K |
|---|---|---|
| 5 | 0.31 | 0.18 |
| 10 | 0.26 | 0.29 |
| 20 | 0.19 | 0.41 |

**Baseline (global bestseller list):** Precision@10 = 0.14

Item-based CF Precision@10 = 0.26, an **86% improvement over the bestseller baseline** ✓

**Gate passed** — continue to Phase 4.

---

### Phase 4: Output

Recommendations for the query book `book_id: "B001"` (The Girl with the Dragon Tattoo):

```json
{
  "recommendations": [
    {"item_id": "B002", "predicted_score": 0.816, "similar_items_used": 6},
    {"item_id": "B003", "predicted_score": 0.577, "similar_items_used": 4},
    {"item_id": "B089", "predicted_score": 0.541, "similar_items_used": 5},
    {"item_id": "B145", "predicted_score": 0.498, "similar_items_used": 3},
    {"item_id": "B005", "predicted_score": 0.408, "similar_items_used": 4}
  ],
  "metadata": {
    "method": "item-based",
    "similarity": "cosine",
    "k_neighbors": 20,
    "sparsity": 0.94,
    "feedback_type": "implicit",
    "confidence_alpha": 40
  }
}
```

---

## Result

**Deployment recommendations:**

1. **Book detail page**: show the top 5 recommendations under the heading "Readers who bought this book also bought"
2. **Cold-start handling**: for new books (< 10 purchases), fall back to the bestseller list in the same category; for new users (< 3 books purchased), fall back to the site-wide bestsellers
3. **Refresh frequency**: recompute the item-item similarity matrix weekly (book purchase patterns are stable); refresh the per-user recommendation cache daily

**Known limitations (for Vivian to be aware of):**
- **Popularity bias**: the most frequently purchased books get over-recommended. Add inverse popularity normalization (divide by $\sqrt{\text{item\_frequency}}$).
- **Series problem**: Millennium Trilogy I-III are extremely similar to one another, so all 5 recommendation slots could be filled by the same series. Add de-duplication logic so that at most 2 books from the same series appear.
- **Scale bottleneck**: computing the item-item matrix for the full 12,000-book catalog is manageable, but if the catalog grows beyond 50,000 books, switch to Locality-Sensitive Hashing (LSH) for approximate nearest-neighbor search.
