---
name: dev-browser
description: Drives a browser through the dev-browser CLI using sandboxed JavaScript scripts, keeping named browser profiles and login state between runs, for navigating pages, filling forms, taking screenshots and extracting web data. Use when the user says 'go to', 'fill out the form' or 'take a screenshot'.
license: Apache-2.0
---

## When to use

- Navigating a site, filling a form or logging in with a persistent profile
- Taking screenshots or extracting data from a web page
- Running unattended browser work with an idle timeout

# Dev Browser

A CLI for controlling browsers with sandboxed JavaScript scripts.

## Installation

```bash
npm install -g dev-browser
dev-browser install
```

## Usage

Run `dev-browser --help` to learn more.

Named daemon-launched browsers persist by default. For unattended work, `--idle-timeout 5m` closes each launched browser after inactivity while preserving its profile and login state. The setting never closes Chrome attached with `--connect`; use `--idle-timeout 0` to disable configured cleanup.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [numman-ali/n-skills](https://github.com/numman-ali/n-skills) (commit `b1c6173aa7f8`), licensed under **Apache-2.0**. The original licence text is in `LICENSES/numman-ali__n-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
