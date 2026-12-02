---
name: defuddle
description: Extracts clean markdown from a web page with the Defuddle CLI, stripping navigation and ads to save tokens, with metadata options for title, description and domain. Use when user says 'read this article', 'extract this page as markdown', 'summarize this blog post URL'.
license: MIT
---

## When to use

- The user gives a standard article, blog or documentation URL to read
- Saving a web page as markdown with Defuddle
- Pulling the title, description or domain of a page

# Defuddle

Use Defuddle CLI to extract clean readable content from web pages. Prefer over WebFetch for standard web pages — it removes navigation, ads, and clutter, reducing token usage.

If not installed: `npm install -g defuddle`

## Usage

Always use `--md` for markdown output:

```bash
defuddle parse <url> --md
```

Save to file:

```bash
defuddle parse <url> --md -o content.md
```

Extract specific metadata:

```bash
defuddle parse <url> -p title
defuddle parse <url> -p description
defuddle parse <url> -p domain
```

## Output formats

| Flag | Format |
|------|--------|
| `--md` | Markdown (default choice) |
| `--json` | JSON with both HTML and markdown |
| (none) | HTML |
| `-p <name>` | Specific metadata property |

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [kepano/obsidian-skills](https://github.com/kepano/obsidian-skills) (commit `a1dc48e68138`), licensed under **MIT**. The original licence text is in `LICENSES/kepano__obsidian-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
