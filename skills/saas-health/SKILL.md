---
name: saas-health
description: Calculates SaaS health metrics (ARR, MRR, churn, CAC, LTV, NRR, quick ratio) from raw business numbers, benchmarks them, and projects 12 months forward through metrics, quick-ratio and simulate subcommands. Use when a user runs /saas-health or asks for SaaS metrics from MRR figures.
argument-hint: <metrics|quick-ratio|simulate> [options]
license: MIT
---

## When to use

- MRR, churn and CAC figures need turning into benchmarked SaaS health metrics
- A 12-month growth or churn projection is needed from current numbers

# /saas-health

Calculate SaaS financial health metrics from raw business numbers, benchmark against industry standards, and project forward.

## Usage

```
/saas-health metrics --mrr <amount> [--customers <n>] [--churned <n>] [--json]
/saas-health quick-ratio --new-mrr <amount> --churned <amount> [--expansion <amount>]
/saas-health simulate --mrr <amount> --growth <pct> --churn <pct> --cac <amount> [--json]
```

## Examples

```
/saas-health metrics --mrr 80000 --customers 200 --churned 3 --new-customers 15 --sm-spend 25000
/saas-health quick-ratio --new-mrr 10000 --expansion 2000 --churned 3000 --contraction 500
/saas-health simulate --mrr 50000 --growth 10 --churn 3 --cac 2000
```

## Scripts
- `finance/skills/saas-metrics-coach/scripts/metrics_calculator.py` — Core SaaS metrics (ARR, MRR, churn, CAC, LTV, NRR, payback)
- `finance/skills/saas-metrics-coach/scripts/quick_ratio_calculator.py` — Growth efficiency ratio
- `finance/skills/saas-metrics-coach/scripts/unit_economics_simulator.py` — 12-month forward projection

## Skill Reference
→ `finance/skills/saas-metrics-coach/SKILL.md`

## Related Commands
- `/financial-health` — Traditional financial analysis (ratios, DCF, budgets)

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills) (commit `aa8d778811a5`), licensed under **MIT**. The original licence text is in `LICENSES/alirezarezvani__claude-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
