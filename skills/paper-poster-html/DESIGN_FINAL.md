# paper-poster-html — Final Converged Design (Output of 3 Rounds of codex Discussion)

Date: 2026-06-05. Discussion thread: 019e96dc-8350-70f0-a595-c1ad15919aa8 (gpt-5.5 xhigh).
Status: All points converged by Round 2. This document is the implementation spec.

## 0. Positioning

- HTML+CSS is the new default poster path; the old `/paper-poster` (LaTeX tcbposter) has been retired to a
  redirect stub (decided and landed 2026-06-07, a step beyond the coexistence-with-legacy plan in this spec;
  the old implementation survives only in git history).
- The tools from posterly (MIT, github.com/Chenruishuo/posterly) are **vendored into the skill**, with no external dependency
  and no rewrite; `LICENSES/posterly-MIT.txt` + `NOTICE.md` state the origin and the ARIS modifications.

## 1. Directory Layout

```
skills/paper-poster-html/
├── SKILL.md
├── LICENSES/posterly-MIT.txt
├── NOTICE.md
├── templates/
│   ├── README.md
│   ├── COMPONENTS.md          # component contract catalog (Q6)
│   ├── landscape_4col.html    # forked from posterly, de-gradient + tokenized
│   ├── landscape_hero.html
│   ├── portrait_2col.html
│   └── tokens/
│       ├── generic.json       # default: slate-blue #2D5F8B + gold #C9A24A
│       ├── iclr.json … cvpr.json   # opt-in venue packs
└── scripts/
    ├── poster_check.py        # vendored (measure/preflight/polish/verify-final)
    ├── render_preview.py      # vendored (Playwright print render)
    ├── _posterly/…            # vendored internal modules
    ├── style_check.py         # new: style hard gate (12 rules)
    ├── asset_check.py         # new: real-figure provenance gate
    ├── run_gates.py           # new: runs all gates in canonical order, writes GATE_REPORT.json
    ├── extract_pdf_figures.py # new: PDF→contact sheet→candidate crops
    └── preprocess_figures.py  # new: autocrop/format conversion/resolution check
```

Working-directory output:
```
poster_html/
├── poster.html / poster.pdf / poster_preview.png
├── POSTER_STATE.json / GATE_REPORT.json
├── CLAIM_EVIDENCE.md / FIGURE_MANIFEST.json
└── assets/{paper_figures,logos,qr,mathjax}/
```

## 2. Design Token Discipline

- **Default palette = generic (for all venues)**: accent #2D5F8B family + gold #C9A24A family + neutrals.
  Venue palettes are opt-in (`— venue-colors: true`), with these constraints: accent S≤0.55, L∈[0.25,0.45];
  gold family fixed at H∈[38,48], S≤0.65, L∈[0.42,0.65]; **the primary accent must not be purple** (H 250–285),
  unless `— allow-purple: true`. The venue identity defaults to a text badge.
- Font sizes must go through the `--fs-*` token scale (≤9 steps; more triggers a warning).
- Serif body text (Charter/Source Serif Pro/Georgia/Times New Roman) +
  sans headings (Inter/Aptos/Helvetica Neue/Arial); mono for code only (Menlo/Consolas).

## 3. style_check.py Source-Gate Rules (finalized by codex, implemented one by one)

| # | Severity | Rule |
|---|----------|------|
| 1 | HARD | Color literals may appear only in token files / the `:root` token block; exception: inside SVGs marked `data-color-exempt="logo"` |
| 2 | HARD | No inline `style` containing color/font/font-size/layout keywords (same exemptions as above + inside paper assets) |
| 3 | HARD | Component CSS colors must use `var(--…)` |
| 4 | HARD | After rendering, non-neutral hue clusters ≤2 (cluster radius 18°, must fall within accent/gold hue ±22°; non-neutral = alpha≥0.10 and S≥0.18; exempt: `<img>`, logos, `data-source="paper"`, QR) |
| 5 | HARD | No `linear-gradient`; `radial-gradient` allowed only on the `.poster` background, with every color stop alpha≤0.06 |
| 6 | HARD | Font pairing: body in a serif stack, headings/table headers in a sans stack |
| 7 | HARD | Font whitelist (§2) |
| 8 | HARD | Font sizes must use `--fs-*` tokens or component classes; no arbitrary px drift |
| 9 | WARN | More than 9 font-size tokens |
| 10 | HARD | Contract attributes: paper figures must carry `data-source="paper"` + `data-asset-id`; logo exemptions must be explicitly marked |
| 11 | HARD | No self-made decorative SVGs; inline SVG allowed only for logos / QR fallback / structural diagrams already listed in COMPONENTS.md |
| 12 | WARN | Large dark areas (L<0.18 and >8% of poster area) → tacky-look warning |

## 4. asset_check.py Real-Figure Gate

- ≥2 images with `data-source="paper"`; each with area ≥1.5% of the poster; total paper-image area ≥12% of the body.
- Raster natural size ≥1.5× rendered size (target 2×).
- FIGURE_MANIFEST.json required fields: source PDF hash, page, bbox, crop dpi, asset sha256, whether it comes from the paper.
- Real-figure acquisition chain: the paper source's figures/ (SVG/PDF→SVG conversion preferred) → if only a PDF is available, PyMuPDF
  renders a contact sheet at 300–450 DPI → automatic candidates + manual selection → user supplies a `page,x0,y0,x1,y1` bbox →
  fewer than 2 figures is a hard failure (unless a human checkpoint explicitly waives it).

## 5. Equation Gate (semi-hard)

- `EQN/BROKEN` (MathJax failed to render) = HARD (already present in the vendored measure).
- `EQN/UNDERSIZED`: .eqn inner box taller than 80px with math bbox area <15% → HARD;
  <25% or bottom whitespace >35% → WARN (must be fixed or a waiver recorded before final).

## 6. MathJax Localization

In Phase 0, download tex-svg.js into `poster_html/assets/mathjax/` (cache reused), and have the HTML reference the local path;
if the download fails → ask first, and use the CDN for drafts only; for final, the measure gate keeps MathJax failures as hard failures.

## 7. run_gates.py + GATE_REPORT.json

- Canonical order: `preflight → style_check → asset_check → measure → polish`.
- Accumulates by default (gives the full fix surface in one pass); `--fail-fast` is optional.
- style/asset remain independent CLIs (keeping the vendor diff clean); run_gates.py handles orchestration.
- GATE_REPORT.json schema: schema_version/skill/timestamp/poster_html/canvas{source,width_cm,
  height_cm,orientation,source_url}/overall/hard_failures/warnings/gates[{name,severity,status,
  command,summary,artifacts}].
- **Polish WARNs must be cleared to zero or explicitly waived before Phase 6.**

## 8. Workflow Phases (main structure of SKILL.md)

| Phase | Content | Gate | Checkpoint |
|-------|---------|------|------------|
| 0 | Resume + deps (Playwright chain) + live venue spec research (WebSearch/WebFetch on official pages, URL+date recorded in state) | — | 🚦 Confirm venue/canvas |
| 0.5 | Design questionnaire (layout/palette/logo/QR/source in one AskUserQuestion round) | — | 🚦 Confirm design inputs |
| 1 | Paper ingest + content plan + claim→evidence table | codex fresh xhigh content audit | 🚦 All claims OK, or user accepts the tradeoff |
| 2 | Real-figure extraction/preprocessing | asset_check + FIGURE_MANIFEST | 🚦 Manual crop selection when PDF-only |
| 3 | Scaffold + token patch | preflight + style_check | — |
| 4 | Hard layout loop | preflight+style+asset+measure (spread<5, aim<3; footer gap 30–50; intercard 12–50; fill 95–101%; position≤2px) | — |
| 5 | Render + Claude visual review (rubric §9) | ≤3 issues × ≤3 rounds; fixes limited to the vocabulary in §10 | — |
| 6 | codex final review (fresh xhigh; reviews the final HTML+PDF, not the plan; fidelity/overclaim/residue/narrative/gate logs; does not edit files directly) | Any fix returns to Phase 4/5 | — |
| 7 | verify-final + report | PDF is 1 page / correct size / ≤20MB / no TODO / no remote assets | Done |

Playwright fallback chain: bundled Chromium → `python -m playwright install chromium` →
`channel="chrome"` → if still failing, produce only the content plan/scaffold, marked "not print verified",
and do not produce a final PDF. If pdfinfo is missing → read dimensions with PyMuPDF; at least one of pdftoppm/PyMuPDF is used for PNG.

## 9. Claude Visual Rubric (Phase 5)

Scored 1–10; critical caps: no real figures or <2 → ≤3; broken canvas/clipping/unreadable equations → ≤4;
≥4 hue families or heavy gradient header → ≤4; large empty card/column → ≤5; fabricated visual claim → ≤3.
Checklist: posterly-showcase gestalt / single-accent discipline / real figures centered and readable / print hierarchy
(title→headline→figures→details) / column bottoms aligned with no half-empty cards / equations fill their boxes / serif+sans pairing /
no gradient kitsch / component cohesion / 60-second narrative.
Output format: `SCORE: N/10`, `CAPS_TRIGGERED`, `TOP_ISSUES (≤3)`,
`ALLOWED_FIX_TYPE: token|component|rebalance|asset|template/canvas`, `PATCH_LOOP_RISK`.
Calibration: the old poster ≤3; the posterly showcase ≥9.

## 10. Fix Vocabulary (the core of anti-patch-loop)

Inside the visual review loop, only the following are allowed:
(a) change `:root` token values;
(b) swap/remove/add whole component instances (the component set comes from COMPONENTS.md);
(c) content rebalancing (move cards across columns / add or remove text drawn from the paper / adjust figures within the AR gate's band);
(d) canvas/template reselection (escalation path);
(e) global changes to a component stylesheet (may reference tokens only, no new hex);
(f) switching predefined variants (`.figure--wide`, `.card--compact`, `.eqn--large`, `.nowrap`, etc.,
   which must already be recorded in COMPONENTS.md);
(g) asset fixes (re-crop, swap in a clearer figure from the same paper, rerun preprocess).
Forbidden: new inline styles, new hex values, self-made decorative SVGs, per-element font-size overrides.
**New components must not be born inside the visual loop** — if a new component is needed → stop, record it in COMPONENTS.md at a human checkpoint,
and rerun from Phase 3.

## 11. COMPONENTS.md Contract

For each component: purpose / allowed variants / required data attributes / token usage /
which gates inspect it / allowed fix operations / anti-patterns.
Initial components: card, numbered-card, figure-card, hero-figure, eqn, result-table, claim-evidence, keybox, takeaways, qr-block, venue-badge, footer.

## 12. Defenses Against Known Failure Modes (codex round 1 §7)

Remote resources causing networkidle hangs → localize them; logo exemption smuggling colors → explicit data-color-exempt;
low-resolution crops → 1.5×/2× check; screenshots bloating the PDF → verify-final 20MB limit; visual review inducing new components/new colors → fix vocabulary;
stale venue specs → look up live each time and record URL/date;
rewrites introducing new claims → Phase 6 reviews the final HTML, not the content plan.

## 12.5 Round-3 ACK Nits (adopted)

1. style_check rule 8: `calc(var(--fs-*) * …)` is allowed only inside predefined component variants; otherwise it becomes a loophole.
2. The asset_check rule "total paper-image area ≥12% of the body" may be waived for purely theoretical papers — but the first acceptance case may not be waived.
3. The Phase 0 venue research is worded in the skill text as the generic "official venue page lookup" (a cross-toolstack mapping, compatible with the codex mirror).

## 13. Acceptance

First acceptance case: redo the poster for a public ICLR 2026 OpenReview paper (mixed theory + experiments):
canvas 185×90cm landscape (the spec of the ICLR official printing service), generic palette,
real figures from the OpenReview PDF, with the target of a visual rubric score ≥9 from the executing side + passing a cross-model final review.
(Achieved: all gates PASS, column-bottom spread <1px, two rounds of cross-model final review rated PRINT-READY.)
