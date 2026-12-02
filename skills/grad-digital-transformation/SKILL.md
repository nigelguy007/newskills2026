---
name: grad-digital-transformation
description: Classifies digital initiatives as digitization, digitalization or digital transformation, assesses enablers such as strategy, leadership, culture and capabilities, and drafts a phased DX roadmap with governance metrics. Use when the user asks 'where are we on digital transformation' or whether a project is real transformation.
metadata:
  category: WP-30 資訊管理
  tags:
  - digital-transformation
  - digitization
  - digitalization
  - DX
  - business-model
  - organizational-change
  - digital-maturity
license: MIT
---

## When to use

- Deciding whether a project is digitization, process digitalization or business-model change
- Scoring digital maturity across strategy, leadership, culture and skills
- Building a phased DX roadmap with level-specific metrics

# Digital Transformation: Digitization, Digitalization, and DX

## Overview

Digital transformation operates at three distinct levels. Digitization converts analog information to digital format. Digitalization leverages digital technologies to improve existing business processes. Digital Transformation (DX) fundamentally reshapes business models, value creation logic, and organizational identity through digital technologies. Conflating these levels leads to strategic misdirection — most organizations that claim transformation are merely digitizing.

## When to Use

- Assessing where an organization stands on the digitization-to-transformation spectrum
- Diagnosing why a "digital transformation" initiative is not delivering strategic value
- Planning a phased DX roadmap with realistic milestones
- Communicating to leadership the difference between operational improvement and strategic transformation

## When NOT to Use

- Evaluating specific technology adoption (use TAM/UTAUT)
- IT project management and delivery (use Agile/PRINCE2)
- When the scope is a single system implementation, not organizational change

## Assumptions

```
IRON LAW: Digital transformation is an ORGANIZATIONAL change enabled by
technology — technology alone does NOT transform; without strategy and
culture change, it is merely digitization.
```

Key assumptions:
1. The three levels are sequential but not automatic — digitization does not inevitably lead to transformation
2. DX requires changes in organizational culture, leadership mindset, and capability building
3. Value creation logic must shift, not just value delivery efficiency
4. Digital transformation is continuous, not a one-time project with an end date

## Methodology

### Step 1 — Diagnose current state

Classify the organization's current digital initiatives across the three levels:

| Level | Definition | Example | Value Impact |
|-------|-----------|---------|-------------|
| Digitization | Analog to digital conversion | Paper forms to PDF, scanning records | Efficiency of storage/retrieval |
| Digitalization | Process improvement via digital tech | Workflow automation, CRM deployment | Operational efficiency |
| Digital Transformation | Business model and value logic change | Platform business, data-driven services | Strategic differentiation |

### Step 2 — Assess enablers and blockers

Evaluate organizational readiness across four dimensions:
- **Digital strategy**: Is DX embedded in corporate strategy or siloed in IT?
- **Leadership**: Does the C-suite champion transformation or delegate it?
- **Culture**: Is there tolerance for experimentation and failure?
- **Capabilities**: Does the organization have (or develop) digital skills?

### Step 3 — Map the transformation pathway

Define the target state and intermediate milestones. Identify which initiatives are truly transformational (changing what value is created and for whom) versus digitalizing (improving how existing value is delivered).

### Step 4 — Design governance and measurement

Establish DX governance that is cross-functional (not IT-only). Define metrics at each level: efficiency gains (digitization), process KPIs (digitalization), new revenue streams and business model metrics (transformation).

## Output Format

```markdown
## Digital Transformation Assessment: [Organization]

### Current State Diagnosis
| Initiative | Level | Evidence | Gap to Next Level |
|-----------|-------|----------|-------------------|
| | | | |

### Enabler Assessment
| Dimension | Maturity (1-5) | Key Strength | Key Gap |
|-----------|---------------|-------------|---------|
| Digital Strategy | | | |
| Leadership | | | |
| Culture | | | |
| Capabilities | | | |

### Transformation Roadmap
- Phase 1 (Digitization): ...
- Phase 2 (Digitalization): ...
- Phase 3 (Transformation): ...

### Governance & Metrics
| Level | Metric Type | Specific Metrics |
|-------|-----------|-----------------|
| Digitization | Efficiency | |
| Digitalization | Process KPI | |
| Transformation | Business model | |

### Strategic Recommendations
1. ...
2. ...
```

## Gotchas

- Most organizations are stuck at digitalization and label it "transformation" — challenge this framing explicitly
- Technology vendor hype conflates all three levels; maintain the distinction rigorously
- Culture change is the hardest enabler and the most frequently underinvested — flag it early
- DX is not industry-agnostic; what constitutes transformation varies by sector (platform in retail vs. precision medicine in healthcare)
- Measuring DX with traditional IT metrics (uptime, cost savings) misses the point — use business model innovation metrics
- Legacy systems are a technical barrier, but legacy mindsets are the real blocker

## References

- Vial, G. (2019). Understanding digital transformation: A review and a research agenda. *Journal of Strategic Information Systems*, 28(2), 118-144.
- Verhoef, P. C., Broekhuizen, T., Bart, Y., et al. (2021). Digital transformation: A multidisciplinary reflection and research agenda. *Journal of Business Research*, 122, 889-901.
- Bharadwaj, A., El Sawy, O. A., Pavlou, P. A., & Venkatraman, N. (2013). Digital business strategy: Toward a next generation of insights. *MIS Quarterly*, 37(2), 471-482.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
