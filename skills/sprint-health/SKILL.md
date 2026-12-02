---
name: sprint-health
description: Scores a sprint's health across delivery, quality, and team metrics from a JSON sprint file, and analyzes velocity trends across several sprints. Run with /sprint-health analyze or /sprint-health velocity. Use when reviewing committed versus completed points, carry-over, or blocker days for a sprint.
argument-hint: <analyze|velocity> [options]
license: MIT
---

## When to use

- Scoring a finished or in-progress sprint from its JSON data
- Checking the velocity trend across the last several sprints
- Reviewing carried-over stories and blocker days mid-sprint

# /sprint-health

Score sprint health across delivery, quality, and team metrics with velocity trend analysis.

## Usage

```
/sprint-health analyze <sprint_data.json>                    Full sprint health score
/sprint-health velocity <sprint_data.json>                   Velocity trend analysis
```

## Input Format

```json
{
  "sprint_name": "Sprint 24",
  "committed_points": 34,
  "completed_points": 29,
  "stories": {"total": 12, "completed": 10, "carried_over": 2},
  "blockers": [{"description": "API dependency", "days_blocked": 3}],
  "ceremonies": {"planning": true, "daily": true, "review": true, "retro": true}
}
```

## Examples

```
/sprint-health analyze sprint-24.json
/sprint-health velocity last-6-sprints.json
/sprint-health analyze sprint-24.json --format json
```

## Scripts
- `project-management/skills/scrum-master/scripts/sprint_health_scorer.py` — Sprint health scorer (`<data_file> [--format text|json]`)
- `project-management/skills/scrum-master/scripts/velocity_analyzer.py` — Velocity analyzer (`<data_file> [--format text|json]`)

## Skill Reference
> `project-management/skills/scrum-master/SKILL.md`

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills) (commit `aa8d778811a5`), licensed under **MIT**. The original licence text is in `LICENSES/alirezarezvani__claude-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
