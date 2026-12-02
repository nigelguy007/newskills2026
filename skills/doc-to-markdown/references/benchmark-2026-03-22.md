# DOCX→Markdown Conversion Benchmark

> **Test date**: 2026-03-22
>
> **Test file**: `助教-【腾讯云🦞】小白实践 OpenClaw 保姆级教程.docx` (19MB, 77 images, includes grid table layouts, JSON code blocks, side-by-side multi-column images, and callout boxes)
>
> **Test method**: Five approaches converted the same file, each scored out of 10 on five dimensions

---

## Overall Scores

| Dimension | Docling (IBM) | MarkItDown (MS) | Pandoc | Mammoth | **doc-to-markdown (ours)** |
|------|:---:|:---:|:---:|:---:|:---:|
| Table quality | 5 | 3 | 5 | 1~3 | **6** |
| Image extraction | 4 | 2 | **10** | 5 | 7 |
| Text completeness | 8 | 7 | **9** | 7 | **9** |
| Formatting cleanliness | 5 | 5 | 5 | 3 | **7** |
| Code blocks | 2 | 1 | N/A | 1 | **9** |
| **Overall** | **4.8** | **3.6** | **7.3** | **3.4~3.6** | **7.6** |

---

## Detailed Analysis by Approach

### 1. IBM Docling (overall 4.8)

- **Version**: docling 2.x + Granite-Docling-258M
- **Architecture**: AI-driven (VLM, vision-language model), DocTags intermediate format → Markdown

**Critical problems**:
- All image references are `<!-- image -->` placeholders (0 of 77 images displayable); the `ImageRefMode` API is not available for DOCX
- All heading levels are lost (0 `#`); every heading degrades to bold text
- Zero code blocks; JSON and commands are all output as plain paragraphs
- `api_key` is incorrectly escaped as `api\_key`

**Strengths**:
- Text content is complete; Chinese, emoji and links are well preserved
- No grid table or HTML residue
- Table syntax is correct (pipe table), but the content is placeholders

**Conclusion**: Docling's strength is PDF (the AAAI 2025 paper scenario); its DOCX support is far from production-grade.

### 2. Microsoft MarkItDown (overall 3.6)

- **Version**: markitdown 0.1.5
- **Architecture**: Calls mammoth underneath → HTML → markdownify → Markdown

**Critical problems**:
- All 77 images are truncated base64 placeholders (`data:image/png;base64,...`); the default `keep_data_uris=False` actively discards the image data
- All headings become bold text (mammoth cannot recognize WPS custom styles)
- Zero code blocks; JSON is stuffed into table cells
- All ordered-list numbering is wrong (output as `1. 1. 1.`)

**Strengths**:
- No HTML tag residue
- Text content is mostly complete

**Conclusion**: MarkItDown's markdownify post-processing actually introduces destructive truncation. Usable for lightweight scenarios, but unreliable for complex DOCX.

### 3. Pandoc (overall 7.3)

- **Version**: pandoc 3.9
- **Architecture**: Native Haskell AST parsing, supports 60+ formats

**Three parameter settings were tested**:

| Parameter | Result |
|------|------|
| `-t gfm` | Worst: 24 nested HTML `<table>`, 74 HTML `<img>` |
| `-t markdown` | Best: grid table (can be post-processed), no HTML |
| `-t markdown-raw_html-...` | Identical to markdown; the parameter had no effect |

**Problems**:
- Grid tables are unavoidable (the original docx has multi-line cells and nested tables that pipe tables cannot express)
- `{width="..." height="..."}` appears 68 times
- `{.underline}` appears 6 times
- Excessive backslash escaping, 37 occurrences

**Strengths**:
- Image extraction 10/10 (all 77 correct, with a consistent path structure)
- Text completeness 9/10 (content, links and emoji all preserved)
- The most mature and stable underlying engine

**Conclusion**: Pandoc is the most reliable underlying engine with the highest output quality, but it needs post-processing to clean up pandoc's proprietary syntax.

### 4. Mammoth (overall 3.4~3.6)

- **Version**: mammoth 1.11.0
- **Architecture**: python-docx parsing → HTML/Markdown (Markdown support is deprecated)

**Two methods were tested**:

| Method | Overall |
|------|------|
| Method A: direct to Markdown | 3.4 (tables completely lost) |
| Method B: to HTML → markdownify | 3.6 (tables present but nesting flattened) |

**Critical problems**:
- All headings are lost (style definitions in the WPS `styles.xml` are empty, so mammoth cannot map Heading)
- Zero code blocks
- All images embedded as base64, producing a 28MB single file
- In Method B, markdownify drops 14 images (63/77)

**Conclusion**: Mammoth's Markdown support is deprecated and it is poorly compatible with docx files exported from WPS. Not recommended.

### 5. doc-to-markdown / Our Approach (overall 7.6)

- **Version**: doc-to-markdown 1.0 (based on pandoc + 6 post-processing functions)
- **Architecture**: Pandoc conversion → automatic post-processing (grid table cleanup, image path fixes, attribute cleanup, code block fixes, escape fixes)

**Actual effect of post-processing**:

| Post-processing function | Fixes |
|-----------|---------|
| `_convert_grid_tables` | 11 grid tables → pipe table / blockquote |
| `_clean_pandoc_attributes` | 3437 characters of attributes cleaned |
| `_fix_code_blocks` | 22 indented dashed blocks → ``` code blocks |
| `_fix_escaped_brackets` | 10 |
| `_fix_double_bracket_links` | 1 |
| `_fix_image_paths` | 77 image paths fixed |

**Known issues (to be fixed)**:
- Double-nested image path bug: pandoc creates another `media/` layer inside the directory given by `--assets-dir`
- 2 leftover grid tables (the side-by-side image group at the end of the document was not fully converted)

**Strengths**:
- Code block detection 9/10 (JSON gets a language tag; command lines are wrapped correctly)
- Formatting cleanliness 7/10 (attributes, escapes and grid tables are mostly cleaned up)
- Text completeness 9/10 (all key content preserved)

**Conclusion**: Best overall; the core value lies in the pandoc post-processing layer. The remaining 2 bugs are fixable.

---

## Architecture Decision

```
Final approach: Pandoc (underlying engine) + doc-to-markdown post-processing (value-add layer)

Rationale:
1. Pandoc has the most reliable image extraction (10/10) and the most complete text (9/10)
2. Pandoc's problems (grid tables, attributes, escapes) can all be solved by post-processing
3. The critical problems of Docling/MarkItDown/Mammoth (lost images, lost headings) cannot be repaired by post-processing
4. The post-processing layer is our core competitive advantage: low cost and iterable
```

---

## Test File Characteristics

The difficulty of this test file lies in:

| Characteristic | Description | Impact |
|------|------|------|
| WPS export | Non-standard Word styles (Style ID 2/3 instead of Heading 1/2) | mammoth/markitdown/docling lose all headings |
| Multi-column image layout | 2x2 and 1x4 image grids laid out with tables | pandoc outputs grid tables |
| Info boxes/callouts | Text wrapped in single-column tables | pandoc outputs grid tables |
| Nested tables | Tables inside tables | pipe tables cannot express them |
| JSON code blocks | Not in a code block style; represented with text boxes/indentation | Most tools cannot recognize them as code |
| 19MB file | 77 embedded screenshots | The base64 approach produces 28MB of output |

These characteristics represent the typical difficulties of docx files exported from WPS/Feishu documents in the real world, making this a valid benchmark scenario.
