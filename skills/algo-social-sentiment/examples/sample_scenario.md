# Example: Social Sentiment Monitoring After a New Product Launch for an E-commerce Brand

## Scenario

**Background:** TrendKit (a mid-sized sporting goods e-commerce company in Taiwan) launched a new wireless earphone, the "TrendKit AirFlow Pro", on 2026-03-15, and received a large volume of social reactions within the first week. The marketing team scraped 450 comments from Twitter/X and Dcard and wants to quantify the sentiment distribution before Monday's morning meeting, to decide whether an urgent PR response is needed.

**User question:** "Are these comments overall positive or negative? Is there any topic that is dragging the score down in particular?"

**Raw data sample (representative excerpts from the 450 comments):**

```
[1]  "AirFlow Pro 音質真的超棒！戴一整天耳朵不痛 👍👍"
[2]  "連線一直斷，退貨!!!"
[3]  "還可以啦，沒特別驚艷"
[4]  "AMAZING sound quality for the price 😍"
[5]  "Oh great, another earphone that dies in 3 hours 🙄"
[6]  "不難用但不值這個價"
[7]  "降噪功能完全沒用 垃圾"
[8]  "配戴感超舒服！通勤必備"
[9]  "充電盒做工太差，塑膠感很重"
[10] "性價比算高啦，推薦給預算有限的人"
```

(Translations of the Chinese comments: [1] "The AirFlow Pro's sound quality is really great! No ear pain even after wearing it all day"; [2] "The connection keeps dropping, returning it!!!"; [3] "It's okay, nothing especially impressive"; [6] "Not hard to use but not worth the price"; [7] "Noise cancellation is completely useless, garbage"; [8] "Super comfortable to wear! A must-have for commuting"; [9] "The charging case is poorly made, feels very plasticky"; [10] "Pretty good value for money, recommended for people on a tight budget".)

---

## Analysis

### Phase 1: Input Validation

- 450 texts in total, a mix of Traditional Chinese and English.
- **Note: VADER is designed for English.** Chinese comments need preprocessing: either translate or tag common Chinese sentiment words before feeding them to VADER, or route them separately (SnowNLP for Chinese, VADER for English).
- This case uses a **routing strategy**: comments that are in English or contain English keywords go through VADER; purely Chinese comments go through SnowNLP, and the results are merged at the end.
- Blank comments filtered out: 0. Gate ✓

---

### Phase 2: Core Algorithm (VADER on English/mixed comments)

Using the 10 comments above as an example, with language tagging and post-processing:

| # | Language detected | Tool | compound | label |
|---|---------|------|----------|-------|
| 1 | Mostly Chinese | SnowNLP | +0.72 | positive |
| 2 | Chinese | SnowNLP | −0.61 | negative |
| 3 | Chinese | SnowNLP | +0.08 | neutral |
| 4 | English | VADER | +0.87 | positive |
| 5 | English | VADER | +0.34 | **positive** ⚠️ |
| 6 | Chinese | SnowNLP | −0.22 | negative |
| 7 | Chinese | SnowNLP | −0.78 | negative |
| 8 | Chinese | SnowNLP | +0.65 | positive |
| 9 | Chinese | SnowNLP | −0.31 | negative |
| 10 | Chinese | SnowNLP | +0.41 | positive |

**Sarcasm trap in comment [5]:**
> "Oh great, another earphone that dies in 3 hours 🙄"

VADER sees "great" → compound = +0.34 and labels it positive. But the meaning is clearly negative (sarcasm). VADER cannot detect irony, so comments of this kind need manual spot-checking.

---

### Phase 3: Verification (all 450 comments)

**Manual spot-check (20 randomly sampled comments):**
- 18 classifications matched the human judgment
- 2 misclassifications (both English sarcastic sentences, structured as "great/perfect + negative outcome")
- Accuracy 90%, above the 80% threshold → Gate ✓

**Topic clustering (keyword TF-IDF followed by manual labeling):**

| Topic | Comments | Mean compound |
|------|--------|--------------|
| Sound quality / noise cancellation | 112 | +0.58 |
| Wearing comfort | 89 | +0.61 |
| Bluetooth connection stability | 74 | **−0.52** |
| Battery life | 68 | **−0.41** |
| Charging case build quality | 43 | −0.28 |
| Value for money | 64 | +0.33 |

---

### Phase 4: Output

```json
{
  "results_sample": [
    {"text": "AMAZING sound quality for the price 😍", "compound": 0.87, "pos": 0.65, "neu": 0.35, "neg": 0.0, "label": "positive"},
    {"text": "Oh great, another earphone that dies in 3 hours 🙄", "compound": 0.34, "pos": 0.28, "neu": 0.72, "neg": 0.0, "label": "positive"},
    {"text": "連線一直斷，退貨!!!", "compound": -0.61, "pos": 0.0, "neu": 0.22, "neg": 0.78, "label": "negative"}
  ],
  "metadata": {
    "texts_analyzed": 450,
    "date_range": "2026-03-15 to 2026-03-21",
    "distribution": {
      "positive": 0.48,
      "neutral": 0.22,
      "negative": 0.30
    },
    "overall_compound_mean": 0.14,
    "sarcasm_suspected": 11,
    "language_split": {"chinese_snowNLP": 318, "english_vader": 132}
  }
}
```

---

## Result

**Overall sentiment: leaning positive, with clear pain points**

- 48% positive, 22% neutral, 30% negative; the overall compound mean is +0.14, which counts as "mildly positive".
- **Sound quality and wearing comfort** are the bright spots of the product's reputation (compound mean > +0.58).
- **Bluetooth connection stability** is the biggest drag (compound −0.52). The 74 negative comments cluster around "dropping out" and "latency", so the engineering team should check the firmware version first.
- **Battery life** is a secondary pain point (compound −0.41). 68 comments mention "dead after 3 hours", which clearly diverges from the official claim of 8 hours, so PR needs to clarify.
- 11 suspected sarcastic comments were misclassified as positive; they have been flagged for PR staff to review manually.

**Recommended actions:**
1. Publish firmware update notes this week to proactively address the Bluetooth dropout issue.
2. Issue a PR statement clarifying the battery life test conditions (volume level, whether noise cancellation was on).
3. Run the sentiment monitor once a day to track whether the share of negative comments drops after the firmware update.

Skipped: nothing; the original Chinese comment strings and the JSON sample were left untouched, with English glosses added in a parenthetical after the sample block. Risk: that parenthetical block is an addition not present in the source, so delete it if you need strict structural parity.
