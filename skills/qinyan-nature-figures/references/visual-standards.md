# Visual, Export and Figure Legend Standards

## Visual Hierarchy

- Give the main evidence the greatest visual weight.
- Organize relationships with white space, alignment and shared axes, not decorative borders.
- Titles are usually left to the figure legend; inside the panel, keep only the text needed to understand the data.
- Keep the same color semantics for control groups, treatment groups and key states across all panels.

## Fonts and Lines

- Use fonts that are safe for publication and can be embedded.
- Check text at the final size, rather than relying only on the font size set on the plotting canvas.
- Maintain a clear visual hierarchy among axes, error bars, data lines and annotation lines.
- Avoid overly heavy axes, overly dense ticks and unnecessary gridlines.

## Color

- Use perceptually uniform, colorblind-friendly palettes by default.
- Do not use non-uniform colormaps such as `jet` or `rainbow` to represent continuous quantities.
- Provide redundant encoding with shapes, line styles or direct labels.
- Diverging colormaps must have a scientifically meaningful midpoint.
- When there are too many categories, prefer faceting or direct labels over adding colors indefinitely.

## Vector vs. Raster

- For line plots, scatter plots, text and schematic diagrams, prefer SVG/PDF.
- For photographs, microscopy images and high-density raster images, export TIFF/PNG at the final size.
- Generally treat 300 dpi as the minimum check line for color/grayscale images, and use higher resolution for line art or where the journal explicitly requires it; ultimately follow the target journal's specifications.
- Keep SVG text and PDF fonts as they are; do not convert them to outlines or rasterize them without reason.

## Figure Legends

A figure legend should be able to answer the following on its own:

- What each panel shows;
- How samples and `n` are defined;
- How the data are summarized;
- What error bars, boxes, shading and points represent;
- Which test/model and multiple-comparison correction were used;
- The meaning of symbols, colors and abbreviations;
- Where the source data or supplementary information can be found.

## Final Visual QA

1. Render at the target width.
2. Check in color, grayscale and with colorblind simulation.
3. Zoom in to check vector text and raster artifacts.
4. Zoom out to check panel order and the main conclusion.
5. Check that the figure legend, main text and in-figure labels are consistent.
6. Open each delivery format, to avoid the case where "the code ran successfully but the file is corrupted".

Skipped: nothing; the translation is complete and the file was not written to disk, since you asked for the translation only.
