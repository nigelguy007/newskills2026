---
name: open-wrap-url
description: Builds the Power Apps Wrap page URL for a code app from its app ID and environment ID, for the Prod or Test host, and opens it in the browser. Use when the user asks to open a code app's wrap page or its Wrap URL.
user-invocable: true
allowed-tools: Bash
model: haiku
license: MIT
---

## When to use

- The user has an app ID and environment ID and wants the app's Wrap page.
- The user asks to open a code app on the Test host instead of Prod.
- Browser auto-open fails and the URL must be printed for manual opening.

**📋 Shared instructions: [shared-instructions.md](../../shared/shared-instructions.md)** — read first.

# Open Wrap URL

Builds and opens the Wrap URL for a code app:

`https://make.powerapps.com/environments/<envID>/wrap?appID=<appID>` for `--env Prod`

`https://make.test.powerapps.com/environments/<envID>/wrap?appID=<appID>` for `--env Test`

This skill delegates URL construction and browser open behavior to `scripts/open-wrap-url.js`.

## Workflow

1. Resolve app ID + env ID → 2. Open Wrap URL

---

### Step 1 — Resolve app ID + env ID

Both arguments are required:

- `--app-id <app-id>`
- `--env-id <environment-id>`

Optional host selector:

- `--env <Prod|Test>` (default: `Prod`)

If either value is missing in `$ARGUMENTS`, ask once for the missing value(s). If still missing, STOP.

### Step 2 — Open Wrap URL

Run from the plugin root (or any app root):

```bash
node scripts/open-wrap-url.js --app-id "<app-id>" --env-id "<environment-id>" [--env "Prod|Test"]
```

Return the generated URL in the response. If the browser auto-open fails, still print the URL and tell the user to open it manually.

## Notes

- This skill is read-only with respect to project source files.
- Works on macOS (`open`), Linux (`xdg-open`), and Windows (`start`).

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [microsoft/power-platform-skills](https://github.com/microsoft/power-platform-skills) (commit `860f3bda2334`), licensed under **MIT**. The original licence text is in `LICENSES/microsoft__power-platform-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
