---
name: research-add-fields
user-invocable: true
description: Adds field definitions to an existing research outline's fields.yaml, either from user input or from a web search for common domain fields, after the user confirms each addition. Use when the user says 'add fields', 'add more fields to the research' or 'extend the field list'.
allowed-tools: Bash, Read, Write, Glob, WebSearch, Task, AskUserQuestion
license: MIT
---

## When to use

- A deep-research project needs extra attributes for each researched item
- Suggesting domain-standard fields from a web search before confirming them

# Research Add Fields - Supplement Research Fields

## Trigger
`/research-add-fields`

## Workflow

### Step 1: Auto-locate Fields File
Find `*/fields.yaml` file in current working directory, auto-read existing fields definitions.

### Step 2: Get Supplement Source
Ask user to choose:
- **A. User direct input**: User provides field names and descriptions
- **B. Web Search**: Launch agent to search common fields in this domain

### Step 3: Display and Confirm
- Display suggested new fields list
- User confirms which fields to add
- User specifies field category and detail_level

### Step 4: Save Update
Append confirmed fields to fields.yaml, save file.

## Output
Updated `{topic}/fields.yaml` file (in-place modification, requires user confirmation)

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [Weizhena/Deep-Research-skills](https://github.com/Weizhena/Deep-Research-skills) (commit `e5479f857f48`), licensed under **MIT**. The original licence text is in `LICENSES/Weizhena__Deep-Research-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
