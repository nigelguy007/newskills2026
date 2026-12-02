# paper-poster-html Implementation Conventions (required reading for all implementing agents)

Use together with DESIGN_FINAL.md (the spec). This document fixes the cross-file contracts. Follow it **word for word** when implementing. If anything is unclear, follow this document and do not improvise.

## A. CSS Token Contract (shared by templates, tokens/*.json and style_check)

The token block in `:root` must be wrapped by the comments `/* ===== DESIGN TOKENS ===== */` and
`/* ===== END DESIGN TOKENS ===== */` (style_check locates the token block by this pair of comments).

Color tokens (the only places where color literals are allowed):
```css
--accent: #2D5F8B;  --accent-deep: #1F4566;  --accent-light: #E8F1F8;  --accent-soft: #D7E5F0;
--gold: #C9A24A;    --gold-soft: #FFF7E0;
--text-primary: #1A1A1A;  --text-secondary: #555555;  --text-muted: #888888;
--bg-page: #F6F2F0;  --bg-card: #FFFFFF;  --bg-card-tint: #FAFAFB;  --bg-emphasis: var(--accent-light);
--border-soft: #D8D8D8;  --border-strong: var(--accent);
```

Font-size scale (9 steps; every font-size in a template must reference one of them; `calc(var(--fs-N) * k)` is
allowed only for variants predefined in COMPONENTS.md):
```css
--fs-1: calc(9 * var(--u));   /* micro label */      --fs-2: calc(10 * var(--u));  /* small caption */
--fs-3: calc(11 * var(--u));  /* caption/table */    --fs-4: calc(12 * var(--u));  /* body text */
--fs-5: calc(13 * var(--u));  /* equation/emphasis */ --fs-6: calc(15 * var(--u));  /* subtitle */
--fs-7: calc(16 * var(--u));  /* section heading */  --fs-8: calc(22 * var(--u));  /* banner number */
--fs-9: calc(32 * var(--u));  /* main title */
```

Units: `--u: 1.6px` (screen) / `@media print { :root { --u: 1mm } }`. All other dimensions must be
`calc(N * var(--u))`; hairlines may use bare px (≤2px).

## B. HTML Attribute Contract

| Attribute | Purpose | Checked by |
|------|------|--------|
| `data-measure-role="poster|header|banner|body|column|card|hero|footer-strip|footer"` | Anchor for locating elements in the vendored measure (original contract, do not change) | poster_check measure |
| `data-source="paper"` + `data-asset-id="<manifest id>"` | Marks a figure that comes from the paper | asset_check + style_check exemption |
| `data-color-exempt="logo"` | Color exemption for logo/seal SVGs | style_check |
| `data-fig-layout="beside-text"` | Opt-out from the AR (aspect ratio) gate for figure-beside-text layouts (vendored) | poster_check polish |

**Any `style=` attribute is forbidden in templates and in the final poster** (zero tolerance; style_check rule 2 is
implemented this way because it is simple and reliable). Exceptions: the inner SVG markup of elements with
`data-color-exempt="logo"`, and `<img>` elements with `data-source="paper"`, which may carry only
`style="width: NN%"` (AR width adjustment).
For this reason, templates must ship their own utility classes (replacing the inline styles in the posterly templates):
```css
.fs-1 … .fs-9        /* font-size: var(--fs-N) */
.mt-1 … .mt-6        /* margin-top: calc(N * var(--u)) */
.mb-1 … .mb-4        /* margin-bottom */
.w-45 .w-50 … .w-100 /* figure width 45%…100%, step 5 */
.text-secondary .text-muted .nowrap .text-center
```

## C. CLI Contract (scripts/)

All scripts are Python 3.10+, using only stdlib plus the confirmed-available PyMuPDF (fitz)/PIL/playwright (lazy import;
when missing, give a readable error plus downgrade guidance). Every script has a complete `--help`. Exit codes: 0=pass, 1=hard fail, 2=usage/environment error.

### style_check.py
```
python3 style_check.py POSTER.html [--tokens TOKENS.json] [--json OUT.json]
                       [--no-render]  # skip the render gate (rules 4 and 12 are marked SKIPPED)
```
Implements the 12 rules of DESIGN_FINAL §3 plus §12.5 nit 1. The source gate (rules 1-3, 5-11) is pure static parsing
(html.parser + regex extraction of CSS); the render gate (rules 4 and 12) uses playwright to get computed style.
Hue clustering: rgba→HSL; non-neutral = alpha≥0.10 and S≥0.18; greedy clustering with radius 18° (distance on the color wheel);
the cluster count must be ≤2 and each cluster center must fall within ±22° of the tokens' accent/gold hue (hue_centers come from the --tokens JSON;
by default they are computed from --accent/--gold parsed from :root).
JSON output: `{"gate":"style","status":"PASS|FAIL|WARN","rules":[{"id":1,"severity":"hard","status":"PASS","detail":"..."}]}`

### asset_check.py
```
python3 asset_check.py POSTER.html --manifest FIGURE_MANIFEST.json [--json OUT.json]
                       [--min-paper-figs 2] [--min-fig-area 0.015] [--min-total-area 0.12]
                       [--waive-total-area]   # waiver for purely theoretical papers (DESIGN_FINAL §12.5 nit 2)
                       [--no-render]          # area check downgraded to a natural-size estimate
```
Checks: at least N figures with data-source="paper" and from_paper=true in the manifest; each rendered area ≥ 1.5% of the poster;
total area ≥ 12% of the body (waivable); natural_px ≥ 1.5× rendered px (WARN when <2×);
required manifest fields are complete (see D); the file exists and its sha256 matches.

### run_gates.py
```
python3 run_gates.py POSTER.html [--report GATE_REPORT.json] [--fail-fast]
                     [--strict-polish] [--tokens TOKENS.json] [--manifest FIGURE_MANIFEST.json]
                     [--waive-total-area] [--no-render]
```
Canonical order: preflight → style → asset → measure → polish. Accumulates by default.
Sub-gates are invoked as subprocesses of scripts in the same directory (sys.executable; poster_check.py subcommands use its CLI).
GATE_REPORT.json strictly follows the DESIGN_FINAL §7 schema (canvas info is read from POSTER_STATE.json;
if unreadable, it is parsed from @page and the source is marked "page-rule"). The summary is overall=PASS/FAIL + hard_failures + warnings.

### extract_pdf_figures.py
```
python3 extract_pdf_figures.py PAPER.pdf --out DIR [--dpi 350]
        contact-sheet                      # whole-page thumbnail contact sheet + automatic candidate boxes
        crop --page P --bbox x0,y0,x1,y1 --name ID [--caption-hint "..."]
        auto                               # automatically detect large-block candidates (figures/tables) and output the candidate list
```
bbox units = PDF points (72dpi coordinates, fitz default). crop mode renders that region at --dpi, writes the PNG to
DIR, and upserts FIGURE_MANIFEST.json (in the parent of that directory). contact-sheet writes DIR/contact_sheet_pNN.png.

### preprocess_figures.py
```
python3 preprocess_figures.py IMG... [--autocrop] [--pad 6] [--min-px 1200 700] [--manifest M.json]
```
PIL autocrops white margins (ImageChops.difference against a white background, keeping --pad px), reports the natural size,
and gives a WARN when below --min-px; after any change, natural_px/sha256 in the manifest are updated to match.

## D. FIGURE_MANIFEST.json schema

```json
{
  "schema_version": 1,
  "source_pdf": {"path": "…", "sha256": "…"},
  "figures": [
    {"asset_id": "fig_method", "file": "assets/paper_figures/fig_method.png",
     "from_paper": true, "page": 3, "bbox": [72.0, 100.0, 520.0, 380.0], "dpi": 350,
     "sha256": "…", "natural_px": [2178, 1362], "caption_hint": "Figure 2: …"}
  ]
}
```

## E. Template Adaptation Recipe (posterly → ARIS fork)

Do the following for each of the 3 templates (using templates/*.html from the upstream posterly repository as the base):
1. File header comment: keep the original description and append "Adapted from posterly (MIT, © 2026 Ruishuo Chen) — see LICENSES/ & NOTICE.md; ARIS modifications: flat de-gradient, --fs token scale, zero-inline-style utilities, data-source/data-color-exempt contracts."
2. **Remove gradients**: the top bar of `.poster::before` → solid `var(--accent)`; the backgrounds of `.framework-banner` and
   `.takeaways-strip` → solid `var(--bg-emphasis)`; `.callout.gold` → solid `var(--gold)`.
   Keep the radial tint on `.poster` (alpha≤0.06).
3. **Token block**: wrap it with the comments from §A; add --fs-1..9; change every font-size to var(--fs-N).
4. **Eliminate inline style**: replace every `style="…"` in the template body with the §B utility classes (added in the CSS section).
5. **Figure component**: the TODO comment on `.figure img` must state the contract: `<img src="assets/paper_figures/x.png" data-source="paper" data-asset-id="x" class="w-95">`.
6. The logo-slot comment must state `data-color-exempt="logo"`.
7. Always keep `data-measure-role`.
8. Keep the default @page values (60×36in / 24×36in), and add to the header comment: "Canvas repositioning: change the width/height of @page and .poster in sync (one place each); ICLR 2026 main = 185cm 90cm landscape example".
9. Add the variant `.eqn--large` to the eqn component (font-size: calc(var(--fs-5) * 1.25), a predefined calc exemption).
10. Self-check: after the changes, grepping the template must find no `linear-gradient`, no `style="` (except the commented examples for the two exceptions in §B), and
    no bare `#hex` (except the token block and logo SVGs).

## F. tokens/*.json schema

```json
{"name": "generic",
 "accent": {"base": "#2D5F8B", "deep": "#1F4566", "light": "#E8F1F8", "soft": "#D7E5F0"},
 "gold": {"base": "#C9A24A", "soft": "#FFF7E0"},
 "neutrals": {"text_primary": "#1A1A1A", "text_secondary": "#555555", "text_muted": "#888888",
              "bg_page": "#F6F2F0", "bg_card": "#FFFFFF", "bg_card_tint": "#FAFAFB",
              "border_soft": "#D8D8D8"},
 "hue_centers": {"accent": 210, "gold": 43}}
```
Venue package constraints: accent S≤0.55, L∈[0.25,0.45], H 250–285 forbidden; gold uses the fixed generic value in every package;
light/soft are derived from base (same hue, low saturation, high lightness). bg_page may be nudged warmer/cooler with the accent, but the ΔE must be small.

## G. Test Baseline

The upstream posterly repository's examples/hello_world/poster.html is the reference that passes all gates (the four vendored gates).
After the new scripts are written: style_check is allowed to FAIL on hello_world (it has inline style, the original posterly style),
but must PASS the source gate on our adapted templates (before they are filled in); run_gates is expected to FAIL measure on the scaffold
(not yet filled in), which is normal (template = scaffold).
