---
name: qdrant-monitoring
description: 'Guides Qdrant monitoring: Prometheus scraping, health probes, alerting and log collection, plus diagnosing active issues such as a stuck optimizer, growing memory or slow requests from metrics. Use when the user asks ''how do I monitor Qdrant'', ''why is Qdrant memory growing'', or ''set up Grafana for Qdrant''.'
allowed-tools:
- Read
- Grep
- Glob
license: MIT
---

## When to use

- Setting up Prometheus metrics, health checks or alerts for a Qdrant cluster
- Diagnosing a stuck optimizer or rising memory on a Qdrant node
- Investigating slow queries using Qdrant's metrics

# Qdrant Monitoring

Qdrant monitoring allows tracking performance and health of your deployment, and identifying issues before they become outages. First determine whether you need to set up monitoring or diagnose an active issue.

- Understand available metrics [Monitoring docs](https://search.qdrant.tech/md/documentation/operations/monitoring/)


## Monitoring Setup

Prometheus scraping, health probes, Hybrid Cloud specifics, alerting, and log centralization. [Monitoring Setup](setup/SKILL.md)


## Debugging with Metrics

Optimizer stuck, memory growth, slow requests. Using metrics to diagnose active production issues. [Debugging with Metrics](debugging/SKILL.md)

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [github/awesome-copilot](https://github.com/github/awesome-copilot) (commit `3e66ff32306a`), licensed under **MIT**. The original licence text is in `LICENSES/github__awesome-copilot.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
