# Figure Contract

## 1. Conclusion

Define the figure's goal in one sentence that the evidence in the figure directly supports. Avoid cramming the conclusion of the whole paper into a single figure.

## 2. Evidence Tiers

| Tier | Role | Typical panels |
|---|---|---|
| Primary evidence | Directly establishes the core conclusion | Main comparison, key image, main effect |
| Supporting evidence | Provides mechanism, robustness or external validation | Ablation, time course, independent cohort |
| Controls | Rule out alternative explanations | Negative/positive controls, baselines |
| Boundaries | Show failure conditions or scope of applicability | Subgroups, sensitivity, limiting conditions |

Give primary evidence more area and an earlier reading position.

## 3. Panel Map

Record the following for each panel:

| Panel | Question | Data | Graphic | Statistics | Conclusion the reader should draw |
|---|---|---|---|---|---|

If two panels reach the same conclusion and play no distinct evidential role, consider merging them. If one panel carries several unrelated conclusions, split it.

## 4. Data Contract

Record:

- Input files and versions;
- What one row represents;
- Variable types and units;
- Independent experimental unit;
- Grouping, pairing, nesting and repeated measures;
- Definition of missing values;
- Exclusion criteria and when they were set;
- Transformations, normalization, aggregation and truncation;
- Input and output counts.

Never silently subsample, jitter to a wrong position, or crop out unfavorable observations just to make the figure "look better".

## 5. Statistics Contract

For each inferential panel, declare:

- The definition of `n`;
- Central measure and error;
- Test or model;
- Two-sided/one-sided;
- Multiple comparisons;
- Exact p-value or threshold policy;
- Effect size and uncertainty interval;
- Whether it is exploratory.

## 6. Export Contract

Follow the target journal's current requirements, and specify clearly:

- Single-column, 1.5-column or double-column width;
- Final width and height;
- Font family and final font size;
- Line width and point size;
- Editable vector formats such as SVG/PDF;
- Raster formats such as TIFF/PNG and the target dpi;
- RGB/CMYK or grayscale;
- Source-data file structure.
