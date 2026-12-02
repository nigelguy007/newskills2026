---
name: research-add-items
user-invocable: true
description: Adds research items to an existing outline.yaml, from user-named items or a web search, avoids duplicates and saves the merged list after confirmation. Use when the user says 'add more items', 'add companies to the research' or 'supplement the outline'.
allowed-tools: Bash, Read, Write, Glob, WebSearch, Task, AskUserQuestion
license: MIT
---

## When to use

- Extending a research outline with more companies or products
- Finding more candidate items in a domain before running deep research

# Research Add Items - Supplement Research Objects

## Trigger
`/research-add-items`

## Workflow

### Step 1: Auto-locate Outline
Find `*/outline.yaml` file in current working directory, auto-read.

### Step 2: Get Supplement Sources in Parallel
Simultaneously:
- **A. Ask user**: What items to supplement? Any specific names?
- **B. Ask if Web Search needed**: Launch agent to search for more items?

### Step 3: Merge and Update
- Append new items to outline.yaml
- Display to user for confirmation
- Avoid duplicates
- Save updated outline

## Output
Updated `{topic}/outline.yaml` file (in-place modification)

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [Weizhena/Deep-Research-skills](https://github.com/Weizhena/Deep-Research-skills) (commit `e5479f857f48`), licensed under **MIT**. The original licence text is in `LICENSES/Weizhena__Deep-Research-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
