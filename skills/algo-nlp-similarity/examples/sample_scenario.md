# Example: Automatic FAQ Matching and Deduplication for Customer Support

## Scenario

**Company:** 91App (a Taiwanese SaaS e-commerce platform)  
**Timeframe:** Q1 2026  
**Background:** The customer support knowledge base has accumulated 3 years of FAQs, currently 847 Q&A entries. The marketing department is about to launch a new AI support chatbot, but engineers found that the database contains many duplicate or near-duplicate questions (for example, "How do I get a refund," "What is the return process," and "I want to apply for a refund"), which would cause the bot to give inconsistent answers.  
**Requirements:**
1. Find near-duplicate FAQs (semantic similarity ≥ 0.85) and prepare to merge them
2. When a user asks a question, find the 3 most relevant entries from the FAQ base

---

## Analysis

### Phase 1: Input Validation

**Data profile:**
- 847 FAQs, averaging 12 characters each (short Traditional Chinese sentences)
- Extremely short text → TF-IDF vectors are sparse, and Jaccard is unreliable
- What matters is the same "meaning" (refund ≈ return and refund), not the same wording

**Method selection:**

| Requirement | Method | Reason |
|------|------|------|
| Near-duplicate detection | Semantic cosine (sentence embeddings) | Short texts differ widely in wording, so semantic capture is needed |
| Real-time query matching | Semantic cosine + FAISS | 847 entries can be brute-forced, but FAISS is kept as an expansion path |

**Iron Law applied:** First run a quick Jaccard check:  
"怎麼退款" (How do I get a refund) vs. "退貨流程是什麼" (What is the return process): Jaccard = 0/7 = **0.00** (no shared words)  
Yet the two entries mean almost the same thing, which confirms that the semantic route is required.

**Gate ✅** Text has been cleaned (punctuation removed), and the method is set to sentence-transformers.

---

### Phase 2: Core Algorithm

**Model selection:** `paraphrase-multilingual-MiniLM-L12-v2`  
(Supports Traditional Chinese and suits non-English scenarios better than all-MiniLM-L6-v2)

**Step 2a: Batch-encode the 847 FAQ questions**

```python
from sentence_transformers import SentenceTransformer
import numpy as np

model = SentenceTransformer("paraphrase-multilingual-MiniLM-L12-v2")
questions = [faq["question"] for faq in faq_db]   # 847 entries
embeddings = model.encode(questions, normalize_embeddings=True)
# shape: (847, 384)
```

**Step 2b: Compute all-pairs cosine similarity (N=847, pairs=358,381)**

```python
similarity_matrix = np.dot(embeddings, embeddings.T)
# Because the vectors are already L2-normalized, dot product = cosine similarity
```

**Step 2c: Find high-similarity pairs (threshold = 0.85)**

Top 10 near-duplicate examples:

| FAQ ID A | Question A | FAQ ID B | Question B | Semantic Score |
|----------|--------|----------|--------|---------------|
| Q0042 | 怎麼申請退款？ (How do I apply for a refund?) | Q0318 | 我要退費怎麼辦 (I want a refund, what should I do) | 0.94 |
| Q0042 | 怎麼申請退款？ (How do I apply for a refund?) | Q0521 | 退款流程是什麼 (What is the refund process) | 0.91 |
| Q0107 | 訂單出貨了嗎 (Has my order shipped?) | Q0209 | 如何查詢出貨狀態 (How do I check the shipping status) | 0.88 |
| Q0155 | 忘記密碼怎麼辦 (What if I forgot my password) | Q0612 | 密碼重設步驟 (Password reset steps) | 0.87 |
| Q0200 | 可以修改收件地址嗎 (Can I change the delivery address?) | Q0401 | 訂單地址怎麼改 (How do I change the order address) | 0.86 |

In total, **73 pairs** with similarity ≥ 0.85 were found, covering **124 entries** (about 15% of the FAQs).

**Step 2d: Real-time query matching (user question → Top-3 FAQs)**

User input: "我的包裹還沒到，要怎麼查" (My package hasn't arrived yet, how do I check on it)

```python
query = "我的包裹還沒到，要怎麼查"
query_emb = model.encode([query], normalize_embeddings=True)
scores = np.dot(query_emb, embeddings.T)[0]
top3_idx = np.argsort(scores)[::-1][:3]
```

Results:

| Rank | FAQ ID | Question | Score |
|------|--------|------|-------|
| 1 | Q0107 | 訂單出貨了嗎 (Has my order shipped?) | 0.87 |
| 2 | Q0209 | 如何查詢出貨狀態 (How do I check the shipping status) | 0.85 |
| 3 | Q0388 | 包裹延誤怎麼辦 (What if my package is delayed) | 0.79 |

---

### Phase 3: Verification

**Spot-check high-scoring pairs (should be truly similar):**
- Q0042 "怎麼申請退款？" (How do I apply for a refund?) & Q0318 "我要退費怎麼辦" (I want a refund, what should I do) → Score 0.94 ✅ Genuinely synonymous
- Q0107 "訂單出貨了嗎" (Has my order shipped?) & Q0209 "如何查詢出貨狀態" (How do I check the shipping status) → Score 0.88 ✅ Genuinely related

**Spot-check low-scoring pairs (should be truly different):**
- Q0042 "怎麼申請退款？" (How do I apply for a refund?) & Q0155 "忘記密碼怎麼辦" (What if I forgot my password) → Score 0.21 ✅ Genuinely different

**Threshold calibration:**  
We manually reviewed 20 pairs scoring between 0.80 and 0.85:
- 12 pairs were "semantically close but different questions" (e.g., refund vs. exchange)
- 8 pairs leaned toward duplicates  
→ We decided to **keep the deduplication threshold at 0.85**, and to put pairs between 0.80 and 0.85 into a "manual review" queue

**Gate ✅** The similarity distribution matches human judgment, and threshold calibration is complete.

---

## Result

### Output (JSON format, conforming to SKILL.md)

```json
{
  "similarities": [
    {
      "text_a": "Q0042: 怎麼申請退款？",
      "text_b": "Q0318: 我要退費怎麼辦",
      "score": 0.94,
      "method": "semantic_cosine"
    },
    {
      "text_a": "Q0042: 怎麼申請退款？",
      "text_b": "Q0521: 退款流程是什麼",
      "score": 0.91,
      "method": "semantic_cosine"
    }
  ],
  "metadata": {
    "method": "sentence-transformers",
    "model": "paraphrase-multilingual-MiniLM-L12-v2",
    "pairs_computed": 358381,
    "duplicates_found": 73,
    "threshold": 0.85,
    "manual_review_queue": 31
  }
}
```

### Recommended Actions

| Priority | Action | Count |
|--------|------|------|
| Merge immediately | Duplicate pairs with Score ≥ 0.85 | 73 pairs → 49 FAQs removed |
| Manual review | Borderline pairs with Score 0.80–0.85 | 31 pairs |
| Keep | Score < 0.80 | 672 entries (confirmed as independent questions) |

After merging, the FAQ base shrinks from 847 entries to about **798 entries**. With duplicate content eliminated, the consistency of the bot's replies is expected to improve significantly.

### Notes (Gotchas Applied)

- **The threshold cannot be reused in other scenarios:** The 0.85 here was calibrated for "deduplication." If you later build "recommend related questions," a reasonable threshold may drop to 0.65.
- **Choosing a Traditional Chinese model is critical:** If you mistakenly use all-MiniLM-L6-v2 (optimized for English), the similarity between "退款" (refund) and "退費" (refund/fee return) is only 0.61, below the threshold, and real duplicates would be missed.
- **Scale warning:** At 847 entries, O(N²) is acceptable (358K pairs). If the FAQ base grows beyond 50,000 entries, switch to FAISS IndexFlatIP for approximate search.
