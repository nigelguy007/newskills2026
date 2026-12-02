# Example: Automatic Summarization Pipeline for Earnings Call News

## Scenario

TechInsight Media is a financial media company that has to process 200+ earnings call reports every quarter. Reporters spend an average of 15 minutes per article reading it and hand-writing a TLDR for the editor. Editor-in-chief Amy wants to build an automatic summarization system. The first phase targets tech-stock earnings call news (averaging 1,800 characters) and produces Chinese summaries of 150-200 characters, which editors review quickly before publishing.

Amy's questions: "Should we use extractive or abstractive? How do we evaluate summary quality?"

---

## Analysis

### Phase 1: Input Validation

| Item | Value |
|------|-------|
| Input length | Average 1,800 characters (~2,400 tokens, within T5/BART limits) |
| Target summary length | 150-200 characters, compression ratio ~0.10 |
| Document type | Single news article, financial domain, structured (inverted pyramid) |
| Language | Traditional Chinese |
| Use case | Published after editor review → high accuracy requirement |

**Gate passed:** The input length is within the model limits, the goal is clear, and the domain is known.

---

### Phase 2: Core Algorithm Selection

**Decision: Run Extractive (TextRank) first, as the baseline and safety net.**

Financial reporting is a high-risk domain (IRON LAW: Abstractive may hallucinate numbers that do not exist), so extractive is the primary method and abstractive is used as a supplementary output for comparison.

#### Extractive — TextRank Implementation

Sample input (excerpt, MediaTek Q4 earnings call report, 2025-01-16):

```
聯發科技（2454）昨日召開法人說明會，公告第四季合併營收為新台幣 1,423 億元，
季增 8.2%，年增 21.4%，創歷史新高。毛利率為 49.3%，優於市場預期的 48.8%。

執行長蔡力行表示，AI 邊緣運算晶片需求強勁，尤其 Dimensity 9400 系列出貨量
超預期，預估 2025 年上半年 AI 手機滲透率將達 35%，帶動旗艦晶片平均單價上漲
約 12%。

第一季營收展望為 1,380 億至 1,470 億元（中間值季減 2.7%），毛利率指引 48%-50%，
符合季節性淡季規律。法人關注的庫存方面，管理層表示客戶庫存已回到健康水位，
去庫存壓力完全解除...
[全文共 1,847 字，23 段]
```

**Step 1 — Sentence segmentation:** Split into 47 sentences.

**Step 2 — Build the similarity graph:**
- Use TF-IDF vectors + cosine similarity
- Remove edges with similarity < 0.1 (sparsification)

**Step 3 — PageRank (damping=0.85, iterate until convergence):**

| Rank | Sentence (excerpt) | Score |
|------|-------------|-------|
| 1 | Q4 合併營收 1,423 億，年增 21.4%，創歷史新高 | 0.087 |
| 2 | 毛利率 49.3%，優於預期 48.8% | 0.074 |
| 3 | Dimensity 9400 出貨超預期，AI 手機滲透率 2025H1 達 35% | 0.068 |
| 4 | Q1 營收展望 1,380-1,470 億，符合季節性淡季 | 0.063 |
| 5 | 客戶庫存回健康水位，去庫存壓力解除 | 0.059 |

**Step 4 — Select the top 5 and reorder them by their original position in the text for output.**

---

#### Abstractive — mT5-base (Chinese fine-tuned) Comparison

The same article was fed into `csebuetnlp/mT5_multilingual_XLSum` (which supports Traditional Chinese):

- Parameters: `max_length=200, num_beams=4, no_repeat_ngram_size=3`
- Output: Fluent, but it contained "毛利率達 50.1%" (the original text says 49.3%) → **number hallucination, triggering the IRON LAW**

---

### Phase 3: Verification

ROUGE evaluation on 20 articles that already had reporter-written summaries:

| Method | ROUGE-1 | ROUGE-2 | ROUGE-L |
|------|---------|---------|---------|
| TextRank (extractive) | 0.48 | 0.31 | 0.44 |
| mT5 abstractive | 0.52 | 0.34 | 0.47 |
| First-2-sentences baseline | 0.39 | 0.22 | 0.36 |

**Observations:**
- Abstractive ROUGE is slightly higher, but 6 of the 20 articles (30%) contained number errors
- TextRank carries no hallucination risk, and the ROUGE gap is small (< 0.04), which is acceptable
- The "first two sentences" baseline is already decent given the inverted pyramid structure of financial news, but it misses the guidance and inventory information

**Decision:** Use extractive TextRank as the production version; abstractive is kept only as an internal reference column.

---

## Result

### System Output (MediaTek Q4 Earnings Call)

```json
{
  "summary": "聯發科第四季合併營收 1,423 億元，季增 8.2%、年增 21.4%，創歷史新高，毛利率 49.3% 優於市場預期。AI 手機需求帶動 Dimensity 9400 系列出貨超預期，預估 2025 年上半年 AI 手機滲透率達 35%，旗艦晶片單價上漲約 12%。首季展望為 1,380 至 1,470 億元，符合季節性淡季規律，客戶庫存已回健康水位。",
  "method": "extractive_textrank",
  "metadata": {
    "input_words": 1847,
    "summary_words": 83,
    "compression_ratio": 0.045,
    "sentences_selected": 5,
    "rouge_1_benchmark": 0.48,
    "hallucination_risk": "low"
  }
}
```

> **Note:** The compression ratio of 0.045 is below the 0.10 target because financial articles have a high density of key information, and 5 sentences are enough.

### Recommendations for Amy

1. **Use extractive in production**: Financial figures cannot tolerate hallucination, and TextRank has no such risk
2. **Don't rely on ROUGE alone**: mT5 has a higher ROUGE, but a 30% rate of number errors is fatal for a media outlet
3. **Position bias actually helps**: The inverted pyramid structure of financial reporting closely matches TextRank's ranking
4. **Handle the multi-document scenario separately**: If you later need to compare across multiple earnings call reports, add deduplication logic
