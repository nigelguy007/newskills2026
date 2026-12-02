---
name: web-design-guidelines
description: Reviews UI files against the Vercel Web Interface Guidelines by fetching the current rules at review time and reporting findings in file:line format. Use when the user says 'review my UI', 'audit design', 'check accessibility', or 'check my site against best practices'.
metadata:
  author: vercel
  version: 1.0.0
  argument-hint: <file-or-pattern>
license: MIT
---

## When to use

- Reviewing a component or page file for interface guideline compliance
- Running a design or UX audit on a specific file or glob pattern
- Checking a site against current web interface best practices before release

# Web Interface Guidelines

Review files for compliance with Web Interface Guidelines.

## How It Works

1. Fetch the latest guidelines from the source URL below
2. Read the specified files (or prompt user for files/pattern)
3. Check against all rules in the fetched guidelines
4. Output findings in the terse `file:line` format

## Guidelines Source

Fetch fresh guidelines before each review:

```
https://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md
```

Use WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.

## Usage

When a user provides a file or pattern argument:
1. Fetch guidelines from the source URL above
2. Read the specified files
3. Apply all rules from the fetched guidelines
4. Output findings using the format specified in the guidelines

If no files specified, ask the user which files to review.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [jdrhyne/agent-skills](https://github.com/jdrhyne/agent-skills) (commit `a4d31ad11998`), licensed under **MIT**. The original licence text is in `LICENSES/jdrhyne__agent-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
