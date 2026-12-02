---
name: qinyan-nature-figures
description: 'Designs and audits scientific figures for Nature-family journals: chart choice, Python or R plotting code, multi-panel layout, legends, and SVG/PDF plus TIFF or PNG export with data-integrity and color checks. Use when the user asks ''make a Nature-style multi-panel figure'', ''redraw this plot'', or ''audit my figure legend''.'
license: MIT
---

## When to use

- Building a publication plot from raw or summary data in Python or R
- Redrawing an existing figure to meet journal size, font and color rules
- Auditing a figure's data integrity, statistical annotation and legibility

# Qinyan Nature Scientific Figures

First define what the figure must prove, then decide what to draw. A journal-grade figure is the joint product of evidence structure, visual hierarchy, data integrity, and reproducible export.

## Routing

- **Quantitative figures**: use Python (matplotlib/seaborn) or R (ggplot2/patchwork/ComplexHeatmap).
- **Mechanism diagrams or graphical abstracts**: first build a list of concepts and relationships, then produce a draft with vector tools or any available image-generation capability; never use an AI-generated image in place of quantitative evidence.
- **Review of existing figures**: check the figure source code, the final export, and the final layout size together; do not rely on a screen screenshot alone.

Defer to the user's existing language and project stack. If the user specifies none and the project imposes no constraint, default to Python and state this in the delivery; ask only when the choice would significantly affect reproducibility or collaboration.

## Figure Contract

Before plotting, write out:

1. `Conclusion`: the one sentence a reader should be able to repeat after viewing the figure.
2. `Evidence hierarchy`: primary evidence, supporting evidence, controls, and boundaries.
3. `Panel map`: each panel's task, its data, and its relationship to the other panels.
4. `Data contract`: variables, units, independent samples, missing values, exclusions, and transformation rules.
5. `Statistics contract`: estimator, error, test, correction, `n`, and paired/repeated structure.
6. `Export contract`: column width, target size, fonts, vector/raster, resolution, and source data.

For detailed templates, read [references/figure-contract.md](references/figure-contract.md).

## Workflow

1. **Audit the data.** Keep the input row count, exclusion rules, transformations, and the counts before and after aggregation; never silently drop outliers or missing values.
2. **Choose the chart.** Choose by scientific question, variable type, and experimental level, not by what "looks like a top journal". Read [references/chart-selection.md](references/chart-selection.md).
3. **Plan the layout.** Arrange the main panel and the reading order first, then write the plotting code; the number of panels serves the argument and does not aim to fill the page.
4. **Code and export.** Fix the random seed, fonts, size, colors, ordering, and export parameters; keep runnable source code.
5. **Write the legend.** State the sample, `n`, central measure, error, test, correction, symbols, and abbreviations so that the legend can be understood on its own.
6. **Automated preflight.** Run `python scripts/figure_preflight.py <source.py|source.R> --artifact <figure.svg> ...`.
7. **Visual verification.** At final print size, check labels, legends, line widths, occlusion, color-blind distinguishability, panel consistency, and raster sharpness after scaling.
8. **Deliver a provenance package.** Provide the source code, exported files, source data, parameter notes, exclusion records, and remaining risks.

For visual and export standards, read [references/visual-standards.md](references/visual-standards.md).

## Default Delivery

```text
Figure contract
- Conclusion:
- Evidence hierarchy:
- Panel map:
- Data/statistics contract:
- Export contract:

Artifacts
- source:
- vector:
- raster:
- source data:

Integrity log
- input rows:
- exclusions:
- transformations:
- output rows:

Preflight and visual QA
- passed:
- warnings:
- author checks:
```

## Quality Gates

- The chart type is consistent with the data structure, the experimental unit, and the statistical inference.
- Main figures should show the observed distribution or individual points wherever possible, not just bar heights and asterisks.
- Color is never the only encoding; use color-blind-distinguishable palettes with stable semantics.
- Panel labels, fonts, line widths, units, and decimal precision are consistent.
- Vector text stays editable; photographs or microscopy images meet the resolution requirement at the target size.
- All exclusions, smoothing, truncation, normalization, and aggregation are traceable.
- The legend and the main text use the same `n`, test, error, and direction of comparison.
- Mechanism diagrams clearly distinguish established relationships, speculative pathways, and visual metaphors.

## Resource Routing

| Task | Read |
|---|---|
| Conclusion, evidence hierarchy, panels, data and export contract | `references/figure-contract.md` |
| Choosing a chart by variable and scientific question | `references/chart-selection.md` |
| Fonts, color, size, vector/raster, legends, and final QA | `references/visual-standards.md` |

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [LeonChaoX/qinyan-academic-skills](https://github.com/LeonChaoX/qinyan-academic-skills) (commit `df5a498a81e0`), licensed under **MIT**. The original licence text is in `LICENSES/LeonChaoX__qinyan-academic-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
