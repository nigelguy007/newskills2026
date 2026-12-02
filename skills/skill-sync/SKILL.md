---
name: skill-sync
description: 'Syncs Claude skills between a local install directory and a GitHub source repo: lists repo skills, installs one or all, pushes a local change as a branch and pull request with gh, and refreshes the local repo clone. Use when you say ''install this skill from the repo'', ''push my skill update'', or ''list available skills''.'
license: MIT
---

## When to use

- Installing one or all skills from the shared GitHub skills repository
- Pushing a local skill edit back to the repo through a pull request
- Refreshing the local clone before listing what is available
- Setting up a new machine with the team's skill library

# Skill Sync

Manage skills from the shared GitHub repository with GitHub as canonical source of truth.

> Never commit secrets. Keep keys/tokens out of SKILL.md and scripts.

## Quick Reference

```bash
# List available skills in the repo
skill-sync list

# Install one skill
skill-sync install <skill-name>

# Install/update all skills from repo
skill-sync install --all

# Push a local skill update to repo via PR
skill-sync push <skill-name>

# Refresh local repo cache
skill-sync update
```

## Commands

### `skill-sync list`
Shows all skills available in the remote repository.

### `skill-sync install <name>`
Installs/updates a skill from repo into local skills directory.

### `skill-sync install --all`
Installs/updates all skills from repo.

### `skill-sync push <name>`
Pushes local skill changes via branch + PR (`gh` CLI).

### `skill-sync update`
Pulls latest repo changes without installing.

## Configuration

Default paths:
- Repo clone: `~/.agent-skills-repo`
- Local skills: `~/clawd/skills` (or `$CLAWD_SKILLS_DIR`)
- Remote: `https://github.com/jdrhyne/agent-skills.git`

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [jdrhyne/agent-skills](https://github.com/jdrhyne/agent-skills) (commit `a4d31ad11998`), licensed under **MIT**. The original licence text is in `LICENSES/jdrhyne__agent-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
