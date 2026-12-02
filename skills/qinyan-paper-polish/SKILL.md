---
name: qinyan-paper-polish
description: 'Polishes Chinese and English academic papers, theses and reports for general journals: language expression, logical coherence, terminology consistency and punctuation, keeping the author''s viewpoints and data unchanged. Use when the user asks ''polish my thesis'', ''improve the English in this paper'', or ''revise this report for clarity''.'
license: MIT
---

## When to use

- Polishing a thesis chapter or report before submission
- Fixing grammar, terminology and punctuation in a Chinese or English paper
- Reviewing a before-and-after paragraph comparison of the edits

# Qinyan Academic (沁言学术) - Paper Polishing and Optimization

## Overview

This skill polishes and optimizes academic texts, including Chinese papers, English papers and professional reports, according to the academic standards of scientific disciplines. It improves the quality of expression, logical coherence and academic rigor, while keeping the author's original viewpoints and research content unchanged.

**Skill routing:** This skill handles general language polishing. When the user explicitly names a Nature-family journal, or needs section-level logical restructuring, evidence-boundary calibration, removal of templated AI-style prose, or submission-grade fidelity checks, use `qinyan-nature-polishing`.

**Academic integrity statement:**
- Polishing is limited to improving language expression; it does not change the core viewpoints, data or conclusions of the original text
- No research content or data absent from the original text will be added
- It does not replace the author's original work
- The author should review and confirm the polished result personally

## Polishing Principles

### Core Principles
1. **Faithful to the original meaning**: Accurately preserve the author's original viewpoints, logic and argumentation
2. **Academic standards**: Conform to the general norms of academic writing and the conventions of the field
3. **Clear and concise**: Eliminate redundant expressions and make the prose more succinct
4. **Logical coherence**: Ensure smooth logical connections between paragraphs and between sentences
5. **Accurate terminology**: Use precise technical terms and avoid colloquial expressions

### What Not to Do
- Do not change research conclusions or exaggerate research results
- Do not add unverified claims
- Do not delete key information or data
- Do not change the overall structure of the article (unless the user explicitly asks)

## Polishing Dimensions

### 1. Language Expression Optimization
- Eliminate grammar and spelling errors
- Correct improper use of punctuation
- Improve sentence structure, avoiding sentences that are too long or too short
- Eliminate repeated statements and redundant words
- Unify the use of person and tense

### 2. Academic Wording Standards
- Replace colloquial expressions with academic wording
- Use the standard terminology of the field and keep terms consistent
- Use academic connectives and transitional phrases where appropriate
- Avoid absolute statements (e.g. change "证明了" ("proved") to "表明" ("indicates") / "揭示了" ("reveals"))
- Use an objective, neutral academic tone

### 3. Logic and Structure
- Check the completeness and coherence of the argument's logic
- Improve the transitions between paragraphs
- Ensure causal relationships are stated accurately
- Check consistency between earlier and later passages

### 4. Special Standards for Chinese Papers
- Standard use of Chinese punctuation (full-width punctuation)
- Standard use of numbers and units
- Spacing and formatting standards when Chinese and English are mixed
- Refer to GB/T 7713.2-2022 (Rules for the Preparation of Academic Papers)

### 5. Special Standards for English Papers
- Tense use in academic English (past tense for methods, present tense for conclusions, etc.)
- Avoid informal contractions (don't → do not)
- Reasonable use of active and passive voice
- Accurate use of articles and prepositions
- Refer to the writing style guide of the target journal

## Workflow

### Step 1: Receive the Text
Receive the text to be polished from the user, and confirm:
- The language of the text (Chinese/English)
- The type of text (academic paper / professional report / thesis / review, etc.)
- The subject area
- Any special requirements (such as the style requirements of the target journal)

### Step 2: Comprehensive Analysis
Analyze the main problems in the text:
- Language problems (grammar, word choice, sentence patterns)
- Logic problems (unclear argument, improper connections)
- Formatting problems (punctuation, inconsistent terminology)
- Academic standards problems (improper wording, imprecise statements)

### Step 3: Polished Output
Provide the complete polished text, accompanied by an explanation of the changes.

## Output Format

### Option 1: Full-Text Polishing (Default)

```
## 润色结果

[润色后的完整文本]

---

## 修改说明

### 主要修改
1. [修改点1]: 原文"..." → 修改为"..."，理由：...
2. [修改点2]: 原文"..." → 修改为"..."，理由：...
...

### 修改统计
- 语言表达优化：X 处
- 术语规范化：X 处
- 逻辑衔接优化：X 处
- 格式规范化：X 处
```

### Option 2: Paragraph-by-Paragraph Polishing (when the user requests it)

For each paragraph, give the original and the polished version side by side.

### Option 3: Annotation Mode (when the user requests it)

Mark suggested changes on top of the original text, and let the user decide whether to adopt them.

## Handling Special Scenarios

### Polishing the Abstract
- Strictly control the word count (300-500 characters in Chinese, 150-300 words in English, or as the journal requires)
- Ensure it contains the five elements: research background, purpose, methods, results and conclusions
- Keep the language concise; avoid opening with "本文" ("this paper") (in English, avoid "In this paper")

### Polishing the Introduction
- Ensure the logic progresses from research background → current state of research → research gap → the work of this paper
- Describe cited literature accurately and objectively

### Polishing the Conclusion
- Avoid introducing new content
- Keep it consistent with, but not a complete repetition of, the statements in the abstract
- Appropriately look ahead to future research directions

## Example

### Before polishing (Chinese)
```
我们通过实验证明了这个方法是最好的。实验结果很好地说明了我们提出的算法能够非常有效地提高性能。
```

### After polishing (Chinese)
```
实验结果表明，所提方法在多项评估指标上均取得了显著提升，验证了该算法的有效性。
```

### Change Notes
1. "我们" ("we") → the subject is dropped, using a more objective academic expression
2. "证明了...是最好的" ("proved ... is the best") → "表明...取得了显著提升" ("indicates ... achieved a significant improvement"), avoiding absolute statements
3. "很好地" ("very well") → deleted, eliminating colloquial modifiers
4. Two redundant statements merged into one concise expression

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [LeonChaoX/qinyan-academic-skills](https://github.com/LeonChaoX/qinyan-academic-skills) (commit `df5a498a81e0`), licensed under **MIT**. The original licence text is in `LICENSES/LeonChaoX__qinyan-academic-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
