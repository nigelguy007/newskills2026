---
name: wiki-init
description: 'Bootstraps a new LLM wiki vault: creates raw/ and wiki/ folders with entities, concepts, sources, comparisons, and synthesis directories, plus index, log, and schema files for tools such as Claude Code, Codex, or Cursor. Use when user says set up a wiki, init a vault, or runs wiki-init with a topic.'
license: MIT
---

## When to use

- Starting a new research or book wiki from an empty directory
- Installing schema files for Claude Code, Codex, or Cursor in a vault
- Re-creating a vault skeleton over a non-empty folder with --force

<!-- canonical copy: engineering/llm-wiki/commands/wiki-init.md — keep in sync -->

# /wiki-init

Bootstrap a new LLM Wiki vault. Creates `raw/`, `wiki/{entities,concepts,sources,comparisons,synthesis}`, the index and log, and installs the schema file(s) for your LLM CLI of choice.

## Usage

```
/wiki-init <path> --topic "<one-line topic>"
/wiki-init <path> --topic "<topic>" --tool <claude-code|codex|cursor|antigravity|opencode|gemini-cli|all>
/wiki-init <path> --topic "<topic>" --force    # overwrite non-empty dir
```

## Examples

```
/wiki-init ~/vaults/research --topic "LLM interpretability"
/wiki-init ./book-wiki --topic "The Power Broker — Robert Caro" --tool all
/wiki-init ~/vaults/founders --topic "SaaS founder playbook" --tool codex
```

## What it creates

```
<path>/
├── raw/
│   └── assets/
├── wiki/
│   ├── index.md              # from template
│   ├── log.md                # from template
│   ├── entities/
│   ├── concepts/
│   ├── sources/
│   ├── comparisons/
│   ├── synthesis/
│   └── .templates/           # page templates for reference
├── CLAUDE.md                 # if --tool claude-code or all
├── AGENTS.md                 # if --tool codex|cursor|antigravity|opencode|gemini-cli|all
├── .cursorrules              # if --tool cursor or all
└── .gitignore
```

## Next steps

After init:
1. Open the vault in Obsidian
2. Drop a source into `raw/`
3. Run `/wiki-ingest raw/<your-file>`

## Script

- `engineering/llm-wiki/skills/llm-wiki/scripts/init_vault.py`

## Skill Reference

→ `engineering/llm-wiki/skills/llm-wiki/SKILL.md`

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills) (commit `aa8d778811a5`), licensed under **MIT**. The original licence text is in `LICENSES/alirezarezvani__claude-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
