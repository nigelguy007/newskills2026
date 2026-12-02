---
name: clawdbot-release-check
description: Checks GitHub for new OpenClaw releases with curl and jq, notifies once per new version through a cron-based setup script, and keeps a state file and a cache with a configurable TTL. Use when the user asks to check for new OpenClaw releases or wants daily release alerts.
homepage: https://github.com/openclaw/openclaw
metadata:
  openclaw:
    emoji: 🔄
    requires:
      bins:
      - curl
      - jq
license: MIT
---

## When to use

- Getting one notification when a new OpenClaw version ships
- Setting up a daily cron check for OpenClaw releases
- Resetting or inspecting the release-check state file

# OpenClaw Release Check

Checks for new OpenClaw releases from GitHub and notifies once per version (no spam).

## Installation

```bash
clawhub install clawdbot-release-check
```

## Quick Setup (cron)

```bash
# Add daily update check at 9am, notify via Telegram
{baseDir}/scripts/setup.sh --telegram YOUR_TELEGRAM_ID

# Custom hour
{baseDir}/scripts/setup.sh --hour 8 --telegram YOUR_TELEGRAM_ID

# Remove cron job
{baseDir}/scripts/setup.sh --uninstall
```

After setup, restart gateway:

```bash
openclaw gateway restart
```

## Manual Usage

```bash
{baseDir}/scripts/check.sh
{baseDir}/scripts/check.sh --status
{baseDir}/scripts/check.sh --force
{baseDir}/scripts/check.sh --all-highlights
{baseDir}/scripts/check.sh --reset
{baseDir}/scripts/check.sh --help
```

## Files

- State: `~/.openclaw/clawdbot-release-check-state.json`
- Cache: `~/.openclaw/clawdbot-release-check-cache.json`

## Configuration

Environment variables:

- `OPENCLAW_DIR` — path to OpenClaw source/install
- `CACHE_MAX_AGE_HOURS` — cache TTL in hours (default: 24)

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [jdrhyne/agent-skills](https://github.com/jdrhyne/agent-skills) (commit `a4d31ad11998`), licensed under **MIT**. The original licence text is in `LICENSES/jdrhyne__agent-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
