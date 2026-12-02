# Example: Extracting Entities from a Taiwan Tech Press Release

## Scenario

The GlobalInvest Taiwan research team has to process 50-100 tech-industry press releases every day, manually tagging the companies, people, locations, and dates they mention in order to update an investment tracking database. Analyst Sharon Chen wants to automate this process.

Sample input text (an excerpt from a press release):

> MediaTek CEO Rick Tsai confirmed on April 8 that the company will invest NT$12 billion in a new R&D center in Hsinchu Science Park. The announcement followed meetings with TSMC chairman Mark Liu and representatives from Qualcomm's Singapore office. Construction is expected to begin in Q3 2026, with completion targeted for December 2027.

Requirement: extract all entities of type PER, ORG, LOC, DATE, and MONEY, and output JSON that can be imported into the database.

---

## Analysis

### Phase 1: Input Validation

**Target entity types:** PER, ORG, LOC, DATE, MONEY (standard OntoNotes schema)

**Language:** English (the press release is in English; Chinese versions need to be handled separately later)

**Domain assessment:**
- The text comes from tech and financial news, which is close to the news corpus OntoNotes was trained on → a pre-trained model is sufficient, no fine-tuning needed
- Domain-specific training is only needed if the scope later expands to Chinese, or to custom entities such as chip model names (e.g. Dimensity 9400)

**Model choice:** `en_core_web_trf` (spaCy transformer pipeline, F1 ≈ 90% on CoNLL-2003)

**Gate passed:** The entity types are clear, and the pre-trained model covers all target types.

---

### Phase 2: Core Algorithm (Pre-trained model approach)

**Run the spaCy pipeline:**

```python
import spacy
nlp = spacy.load("en_core_web_trf")

text = (
    "MediaTek CEO Rick Tsai confirmed on April 8 that the company will invest "
    "NT$12 billion in a new R&D center in Hsinchu Science Park. The announcement "
    "followed meetings with TSMC chairman Mark Liu and representatives from "
    "Qualcomm's Singapore office. Construction is expected to begin in Q3 2026, "
    "with completion targeted for December 2027."
)

doc = nlp(text)
entities = [
    {
        "text": ent.text,
        "type": ent.label_,
        "start": ent.start_char,
        "end": ent.end_char,
        "confidence": round(ent._.trf_data.tensors[0].max().item(), 2)
            if hasattr(ent._, "trf_data") else None
    }
    for ent in doc.ents
]
```

**Raw model output (before correction):**

| text | type | start | end |
|------|------|-------|-----|
| MediaTek | ORG | 0 | 8 |
| Rick Tsai | PER | 13 | 22 |
| April 8 | DATE | 36 | 43 |
| NT$12 billion | MONEY | 72 | 85 |
| Hsinchu Science Park | LOC | 103 | 123 |
| TSMC | ORG | 155 | 159 |
| Mark Liu | PER | 169 | 177 |
| Qualcomm | ORG | 201 | 209 |
| Singapore | LOC | 212 | 221 |
| Q3 2026 | DATE | 263 | 270 |
| December 2027 | DATE | 296 | 309 |

**Boundary issue check:**
- ✅ "Hsinchu Science Park" is correctly identified as a single LOC span (not just "Hsinchu")
- ⚠️ "Qualcomm's Singapore office": the model identifies "Qualcomm" and "Singapore" separately; "Singapore office" is not a standalone LOC, so post-processing needs to ignore subordinate locations or tag them as locations associated with an ORG
- ✅ "NT$12 billion" includes the currency symbol and is correctly identified as MONEY

---

### Phase 3: Verification

Evaluated on 10 historical GlobalInvest press releases that were annotated by hand:

| Entity Type | Precision | Recall | F1 |
|-------------|-----------|--------|----|
| PER | 0.94 | 0.91 | 0.92 |
| ORG | 0.89 | 0.86 | 0.87 |
| LOC | 0.91 | 0.88 | 0.89 |
| DATE | 0.96 | 0.93 | 0.94 |
| MONEY | 0.88 | 0.82 | 0.85 |

**Gate passed:** F1 > 0.80 for all types.

**Known residual issues (recorded, not blocking launch):**
- "Q3 2026" is sometimes split into "Q3" + "2026" (two DATE entities) → add a regex post-processing step to merge them
- Taiwan-specific agencies (e.g. 國科會, whose English name is NSTC) are occasionally misclassified as LOC → add a gazetteer whitelist

---

### Phase 4: Output

```json
{
  "entities": [
    {"text": "MediaTek",             "type": "ORG",   "start": 0,   "end": 8,   "confidence": 0.97},
    {"text": "Rick Tsai",            "type": "PER",   "start": 13,  "end": 22,  "confidence": 0.95},
    {"text": "April 8",              "type": "DATE",  "start": 36,  "end": 43,  "confidence": 0.96},
    {"text": "NT$12 billion",        "type": "MONEY", "start": 72,  "end": 85,  "confidence": 0.91},
    {"text": "Hsinchu Science Park", "type": "LOC",   "start": 103, "end": 123, "confidence": 0.93},
    {"text": "TSMC",                 "type": "ORG",   "start": 155, "end": 159, "confidence": 0.98},
    {"text": "Mark Liu",             "type": "PER",   "start": 169, "end": 177, "confidence": 0.94},
    {"text": "Qualcomm",             "type": "ORG",   "start": 201, "end": 209, "confidence": 0.96},
    {"text": "Singapore",            "type": "LOC",   "start": 212, "end": 221, "confidence": 0.87},
    {"text": "Q3 2026",              "type": "DATE",  "start": 263, "end": 270, "confidence": 0.93},
    {"text": "December 2027",        "type": "DATE",  "start": 296, "end": 309, "confidence": 0.95}
  ],
  "metadata": {
    "model": "en_core_web_trf",
    "entities_found": 11,
    "types": {"PER": 2, "ORG": 3, "LOC": 2, "DATE": 3, "MONEY": 1}
  }
}
```

---

## Result

**Sharon's automated workflow:**

1. Each press release yields an average of 8-15 entities, in under 0.3 seconds per release
2. The output JSON is imported straight into the investment tracking database, and a human only needs to review low-confidence (< 0.85) entries
3. This is expected to save 2-3 hours of manual tagging every day

**Follow-up decision points:**
- If Chinese-language press releases need to be handled in future, switch to `zh_core_web_trf` or Hugging Face `ckiplab/bert-base-chinese-ner`, and re-evaluate F1
- If chip model names (e.g. Dimensity 9400, A18 Pro) need to be recognized as a custom entity type `PRODUCT`, 200+ annotated examples are needed for fine-tuning
- Entity linking ("TSMC" → Wikidata Q713393) is a separate task and out of scope for this skill
