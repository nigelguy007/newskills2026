---
name: qinyan-nature-polishing
description: 'Polishes academic English for Nature-family journals: Chinese-to-English translation, abstract compression, paragraph logic repair, tone calibration and overclaim removal, preserving all values, citations and meaning. Use when the user asks ''polish my Nature manuscript'', ''translate this Chinese paragraph'', or ''tighten this abstract''.'
license: MIT
---

## When to use

- Translating a Chinese paragraph into submission-ready English
- Tightening an abstract or repairing paragraph logic for a high-impact journal
- Removing overclaims or templated phrasing without changing the data

# Qinyan Nature Academic Polishing

Split polishing into four layers: "scientific meaning protection, paragraph logic repair, sentence refinement, and final verification." Never let fluency mask a gap in the evidence.

## Scope

- Handle translation, restructuring, compression and language calibration of existing text.
- Hand drafting of new sections from raw materials to `qinyan-nature-writing`.
- Do not add experiments, data, statistics, citations, mechanisms or conclusions the author did not express.
- Do not rewrite correlation as causation, a trend as significance, or a local result as a universal conclusion.

## Workflow

1. **Register the immutable facts.** Extract values, comparison directions, samples, method names, figure and table references, and citation positions, and build a fidelity ledger.
2. **Identify the role of the text.** Determine the paper type, section, target readers, target journal and word limit.
3. **Diagnose by priority.** Work in the order "argument breaks → paragraph function → syntax and collocation → formatting"; do not start with synonym replacement.
4. **Rebuild the paragraph.** Let the topic sentence define the task of the paragraph, let evidence sentences carry the facts, let explanatory sentences be bound by the evidence, and let the closing sentence advance the argument naturally.
5. **Refine the sentences.** Prefer a clear subject and action; reduce empty nominalization, stacked modifiers and redundant metadiscourse.
6. **Calibrate tone.** Choose verbs and hedges according to whether the evidence is observational, associative, predictive, interventional or mechanistic.
7. **Check fidelity.** Verify, item by item, the values, positive/negative directions, comparison targets, tense, citation attribution and scope of negation.
8. **Run the style audit.** Execute `python scripts/style_audit.py <file>`, and judge each hit manually rather than replacing mechanically.

For the complete editing protocol, read [references/editing-protocol.md](references/editing-protocol.md). For section-by-section handling, read [references/section-style.md](references/section-style.md).

## Mode Selection

- `clean`: return only a paste-ready version.
- `annotated`: return the polished text, key edits and scientific risks.
- `parallel`: return the original and the rewrite side by side, paragraph by paragraph.
- `minimal`: correct only errors and clearly unnatural expressions, preserving the author's voice as far as possible.

Use `annotated` by default; use `clean` when the user explicitly asks for "results only".

## Default Output

```text
Polishing settings
- Section / target readers / mode:
- Immutable facts:

Polished text
[revised text]

Key editing notes
- [structure, tone, terminology or compression]

Scientific meaning risks
- [ambiguities or insufficient evidence in the original]

AUTHOR_INPUT_NEEDED
- [facts that the author must confirm]
```

## Quality Gates

- Preserve all values, units, comparison directions, sample identities and citation intent.
- Keep terminology and abbreviations consistent throughout the text.
- Give every paragraph a clear central task and a forward movement of information.
- Avoid clichés, promotional adjectives, false precision and mechanical stacking of transition words.
- Use `significant/significantly` only when a real statistical test supports it.
- Do not strengthen the author's cautious wording on your own, and do not delete necessary limitations just to sound "more like Nature".
- Flag problems that cannot be fixed by language alone; do not pretend they have been fixed.

## Resource Routing

| Task | Read |
|---|---|
| Fidelity ledger, four-layer editing, tone calibration, Chinese-to-English translation | `references/editing-protocol.md` |
| Title, abstract, introduction, results, methods, discussion, conclusion | `references/section-style.md` |

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [LeonChaoX/qinyan-academic-skills](https://github.com/LeonChaoX/qinyan-academic-skills) (commit `df5a498a81e0`), licensed under **MIT**. The original licence text is in `LICENSES/LeonChaoX__qinyan-academic-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
