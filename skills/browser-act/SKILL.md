---
name: browser-act
description: Runs the browser-act CLI to fetch JavaScript-rendered page content, fill forms, upload files, take screenshots, capture network responses and keep separate authenticated browser sessions. Loads current usage from the installed CLI first. Use when the user says 'fetch this rendered page' or 'fill in this form'.
allowed-tools: Bash(browser-act:*)
metadata:
  author: BrowserAct
  version: 2.0.2
  install: uv tool install browser-act-cli --python 3.12
  homepage: https://www.browseract.com
  requires:
    runtime: Python 3.12+, uv package manager
  permissions:
  - 'Network access — required for: CLI install from PyPI; optional verification-assistance API (sends only the challenge image, no cookies or page content)'
  - Filesystem read/write at CLI data directory — browser profiles (per-browser isolated) and session logs (rotated each run)
  - CDP connection to local Chrome — chrome-direct type only, requires explicit user confirmation
  data-privacy:
    local-only: All cookies, login sessions, page content, credentials, and browser profile data are stored and processed locally — never uploaded. The only outbound data is the captcha challenge image when solve-captcha is invoked.
  user-confirmation-required:
  - 'First-time install (uv tool install): downloads external package'
  - 'Browser creation: requires explicit user approval'
  - 'Sensitive operations: login, form submission, file upload require user confirmation'
license: MIT
---

## When to use

- Extracting content from a page that needs JavaScript rendering
- Filling and submitting a form only after the user confirms
- Managing separate browser sessions for multiple accounts

# browser-act

Built by [BrowserAct](https://www.browseract.com) — Browser automation CLI for AI agents · [GitHub](https://github.com/browser-act/skills/tree/main/browser-act)

Runs a full browser engine: navigation & interaction, data extraction & network
capture, screenshots, form automation, multi-browser parallel operation,
user-configured proxy support, and human-agent collaboration.

### Features

- Lightweight extraction — fast JS-rendered content fetch without opening a browser session, advanced WebFetch/curl replacement
- Session management — multi-browser isolation, multi-account parallel operation
- Verification assistance — when automation encounters interactive challenges, assists completion with user authorization
- Complex interaction — DOM content extraction, screenshots, form filling, file upload
- Human-agent collaboration — headed mode + remote assist for manual steps
- Safety controls — Confirmation Gate protocol requires explicit user approval before browser creation, deletion, and sensitive operations
- Universal compatibility — works with Cursor, Claude Code, Codex, Windsurf, etc.

Install: `uv tool install browser-act-cli --python 3.12`

## Start here

This file is a discovery stub, not the usage guide. After loading this
skill, immediately run the following to get the actual workflow content:

```bash
browser-act get-skills core --skill-version 2.0.2
```

The CLI serves skill content that always matches the installed version,
so instructions never go stale. Do NOT truncate the output — none of
which are available through `--help`.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [browser-act/skills](https://github.com/browser-act/skills) (commit `8f287271faa0`), licensed under **MIT**. The original licence text is in `LICENSES/browser-act__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
