---
name: qinyan-nature-writing
description: 'Drafts and restructures papers for Nature-family journals from verified results: title, abstract, introduction, results, methods, discussion and submission materials, with a claim-evidence map and completeness check. Use when the user asks ''draft the results from these figures'', ''write an abstract for this study'', or ''build a cover letter''.'
license: MIT
---

## When to use

- Drafting a paper section from verified results, figures and experiment notes
- Building a claim-evidence map to check each major statement
- Preparing first-submission materials such as the cover letter and declarations

# Qinyan Nature Paper Writing

Treat a paper as an auditable chain of argument, not a collection of sentences that merely "sound like a top journal." Lock down the facts and evidence first, then plan the reader's path, then write.

## Scope

- Handle drafting, restructuring and first-submission materials, from raw materials to paper sections.
- Hand pure language polishing to `qinyan-nature-polishing`.
- Hand pre-submission peer review to `qinyan-nature-review`.
- Hand statistical design and reporting verification to `qinyan-nature-statistics`.
- Hand scientific figure design and export to `qinyan-nature-figures`.
- Do not fabricate results, mechanisms, statistical significance, references, experimental details or journal policies that do not exist.

## Writing Foundation to Establish First

Extract the following from the user's materials and label each clearly:

1. `Central claim`: the core proposition the paper actually proves or supports.
2. `Evidence set`: the figures, tables, experiments, models, datasets and statistical results that support the proposition.
3. `Boundary`: the extrapolations, mechanistic explanations or causal conclusions the evidence cannot support.
4. `Audience`: why readers from other fields should care, and what specialist readers need to see.
5. `Terminology ledger`: the single standard form for every method, dataset, metric, abbreviation and symbol.
6. `Unresolved facts`: facts the authors still need to confirm; write them uniformly as `AUTHOR_INPUT_NEEDED`.

If the central claim, key evidence or boundary is missing, first provide a framework that can be worked on further, together with a list of gaps; do not invent factual content for the body text.

## Workflow

1. **Classify the task.** Determine the paper type, target section, target journal, source language, word limit and delivery format.
2. **Build the argument spine.** State in one sentence: "research object — key advance — method — evidence — scope of applicability."
3. **Build the evidence matrix.** Bind every major claim to at least one evidence location; downgrade, delete or mark as pending any claim without evidence.
4. **Design section roles.** Give each paragraph one main function: background, gap, method, finding, comparison, interpretation, significance or limitation.
5. **Draft in evidence order.** Write the results and figure logic first, then the methods and discussion, and finally tighten the abstract and title; follow the user if they specify a different order.
6. **Calibrate strength of expression.** Distinguish observational, associational, predictive, interventional and mechanistic evidence; match verb strength to the level of evidence.
7. **Run a structural audit.** For text files, run `python scripts/manuscript_audit.py <file>` and resolve the blockers and warnings.
8. **Deliver and surface the gaps.** Provide paste-ready body text, key editing notes, evidence risks and items for the authors to confirm.

When section-level structure is needed, read [references/section-blueprints.md](references/section-blueprints.md). When the full argument and evidence-mapping method is needed, read [references/argument-workflow.md](references/argument-workflow.md). When first-submission materials are needed, read [references/submission-package.md](references/submission-package.md).

## Default Output

```text
写作设定
- 论文类型 / 章节 / 目标期刊：
- 核心命题：
- 证据边界：

论证与段落地图
- P1:
- P2:

可粘贴正文
[draft]

证据与措辞风险
- [claim] → [evidence pointer / missing]

AUTHOR_INPUT_NEEDED
- [仅列事实性问题]
```

When the user asks only for body text and the materials are sufficient, simplify the output, but still keep the necessary risk flags.

## Quality Gates

- Every major claim can be traced back to evidence the user provided.
- The results, directions and numerical values in the abstract match the body text.
- The gap raised in the introduction is genuinely addressed by this study.
- Results paragraphs do not pass off interpretation as observation, and discussion paragraphs do not introduce new results that were never shown.
- Limitations state specifically where the findings stop applying, rather than serving as a perfunctory closing line.
- Titles and abstracts avoid unverifiable wording such as "first," "breakthrough" or "universal."
- Author, affiliation, conflict-of-interest and suggested-reviewer information in the first-submission materials must all be confirmed by the authors.

## Resource Routing

| Task | Read |
|---|---|
| Build a claim–evidence map, argument spine or terminology ledger | `references/argument-workflow.md` |
| Draft or restructure a specific section | `references/section-blueprints.md` |
| Cover letter, title page, declarations and submission checks | `references/submission-package.md` |

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [LeonChaoX/qinyan-academic-skills](https://github.com/LeonChaoX/qinyan-academic-skills) (commit `df5a498a81e0`), licensed under **MIT**. The original licence text is in `LICENSES/LeonChaoX__qinyan-academic-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
