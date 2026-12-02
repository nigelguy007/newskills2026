# Choosing a Chart for the Scientific Question

| Scientific question | Preferred chart | Key risks |
|---|---|---|
| Distribution across two or more groups | Dot plot, or box/violin plot overlaid with the raw points | Hiding the sample size, pseudoreplication |
| Paired before-and-after change | Paired dot-and-line plot, slope chart | Losing the pairing |
| Association between continuous variables | Scatter plot + interval/model | Correlation passed off as causation, over-smoothing |
| Time course | Individual trajectories, mean with interval, faceting | Treating repeated measures as independent samples |
| Compositional proportions | Stacked bars, dot plot, results from a compositional model | Closure constraint, percentages masking absolute amounts |
| High-dimensional matrix | Heatmap + a clear explanation of scale/clustering | Rainbow colormaps, non-reproducible clustering |
| Classification performance | ROC/PR + intervals, calibration plot | Class imbalance, test-set leakage |
| Effect size and uncertainty | Forest plot | Showing only p-values |
| Workflow or method | Concise flowchart | Visual decoration replacing technical information |
| Mechanistic relationships | Layered schematic | Drawing speculation as an established pathway |
| Spatial or microscopy images | Image panel + scale bar + quantitative panel | Selective fields of view, contrast manipulation |

## Selection Principles

1. First identify the independent experimental unit and the variable types.
2. Then decide whether readers need to compare distributions, trends, associations, effects or structure.
3. Preserve individual-level information and uncertainty wherever possible.
4. Show only summaries when aggregation is itself part of the scientific question.
5. Avoid dual y-axes, 3D bar charts, misleading areas, unnecessary radar charts and discontinuous color scales.

## Multi-Panel Composition

- Start from the question or a concept diagram;
- Use the main evidence to establish the conclusion;
- Use controls and mechanistic explanation to build credibility;
- Close with robustness or boundary conditions;
- Keep shared axes, colors and ordering consistent.

The panel reading order should remain clear after grayscale printing and downscaling.
