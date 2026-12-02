---
name: grad-mixed-methods
description: 'Designs and integrates mixed methods research: convergent, explanatory sequential, exploratory sequential and embedded designs, strand-level rigor, joint displays and meta-inferences. Use when the user asks which mixed methods design to use or how to integrate qualitative and quantitative findings.'
metadata:
  category: WP-32 質性方法
  tags:
  - mixed-methods
  - convergent-design
  - explanatory-sequential
  - exploratory-sequential
  - integration
  - pragmatism
  - Creswell
  - qual-quant
license: MIT
---

## When to use

- Choosing between convergent and explanatory sequential designs for a study
- Building a joint display that links a survey result with interview themes
- Using qualitative interviews to develop survey items for a quantitative strand

# Mixed Methods Research

## Overview

Mixed methods research combines qualitative and quantitative approaches within a single study or program of inquiry to leverage the strengths of both. Grounded in pragmatism, it selects methods based on what works best for the research question. The defining feature is not merely using both approaches but genuinely integrating them at design, methods, or interpretation levels to produce insights neither approach could achieve alone.

## When to Use

- A single approach (qual or quant alone) cannot adequately address the research question
- Quantitative results need qualitative explanation (why did the effect occur?)
- Qualitative findings need quantitative testing (does the pattern generalize?)
- Complex phenomena require both breadth (quant) and depth (qual) of understanding

## When NOT to Use

- When the research question can be fully addressed by one approach
- When the researcher lacks competence in either qualitative or quantitative methods
- When resources (time, funding, team) cannot support both strands adequately
- When the paradigmatic assumptions of qual and quant are irreconcilable for the specific study

## Assumptions

```
IRON LAW: Mixed methods requires GENUINE INTEGRATION — running qual
and quant in parallel without connecting findings is NOT mixed methods,
it is two separate studies stapled together. Integration must occur at
design, methods, or interpretation level.
```

Key assumptions:
1. Pragmatism as the philosophical foundation — what works for the research question determines the method
2. Both qualitative and quantitative data have legitimate claims to knowledge
3. Integration is the defining feature — not merely combining, but connecting, merging, or embedding
4. The research question drives design choice, not methodological allegiance

## Methodology

### Step 1: Select the Mixed Methods Design

| Design | Structure | Purpose |
|--------|-----------|---------|
| **Convergent** | QUAL + QUANT simultaneously | Compare and merge findings for completeness or validation |
| **Explanatory Sequential** | QUANT → qual | Use qual to explain, elaborate, or contextualize quant results |
| **Exploratory Sequential** | QUAL → quant | Use qual to develop instruments, variables, or typologies tested by quant |
| **Embedded** | qual within QUANT (or vice versa) | One strand supports the other within a larger design |

Use uppercase to indicate the dominant strand; lowercase for the supporting strand.

### Step 2: Implement Each Strand with Rigor

Apply full methodological rigor to each strand independently. Qualitative strand follows qualitative quality criteria (credibility, transferability). Quantitative strand follows quantitative criteria (validity, reliability). Do not compromise one strand for the other.

### Step 3: Integrate the Strands

Integration strategies by level:

| Level | Strategy | Example |
|-------|----------|---------|
| **Design** | Embedding one strand within the other | Qual interviews within an RCT |
| **Methods** | Building one strand from the other | Qual themes become survey items |
| **Interpretation** | Joint display, merging, or narrative weaving | Side-by-side comparison table |

### Step 4: Draw Meta-Inferences

Synthesize findings from both strands into meta-inferences that transcend what either strand alone could produce. Address convergence, complementarity, or divergence between strands.

## Output Format

```markdown
## Mixed Methods Analysis: [Context]

### Design
- Type: [convergent / explanatory sequential / exploratory sequential / embedded]
- Priority: [QUAL+QUANT / QUANT→qual / QUAL→quant]
- Rationale: [why this design fits the research question]

### Quantitative Strand
- Method: [survey / experiment / secondary data]
- Sample: [N, sampling strategy]
- Key findings: [statistical results]

### Qualitative Strand
- Method: [interviews / focus groups / observations]
- Sample: [N, sampling strategy]
- Key findings: [themes or categories]

### Integration (Joint Display)
| Quantitative Finding | Qualitative Finding | Meta-Inference |
|---------------------|--------------------|--------------------|
| [statistical result] | [theme/quote] | [integrated insight] |

### Convergence Assessment
- Confirmed: [where qual and quant agree]
- Complementary: [where one strand adds to the other]
- Divergent: [where findings conflict — and how resolved]

### Meta-Inferences
1. [Integrated conclusion that neither strand alone could produce]
2. [Integrated conclusion that neither strand alone could produce]
```

## Gotchas

- A joint display table is the gold standard for demonstrating integration — if you cannot produce one, integration may be absent
- Do NOT privilege one strand over the other unless the design explicitly calls for it (e.g., QUANT-dominant explanatory sequential)
- Mixing paradigms requires philosophical justification — pragmatism is common but not the only option (dialectical pluralism is another)
- Explanatory sequential requires the QUANT phase to be complete before designing the qual phase — you cannot design both at the start
- Sample sizes differ between strands: the quant sample follows power analysis, the qual sample follows saturation or information richness
- Reviewers often critique "quasi-mixed" studies where the two strands never actually connect — make integration explicit

## References

- Creswell, J. W., & Plano Clark, V. L. (2018). *Designing and Conducting Mixed Methods Research* (3rd ed.). Sage.
- Fetters, M. D., Curry, L. A., & Creswell, J. W. (2013). Achieving integration in mixed methods designs. *Health Services Research*, 48(6pt2), 2134-2156.
- Teddlie, C., & Tashakkori, A. (2009). *Foundations of Mixed Methods Research*. Sage.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [asgard-ai-platform/skills](https://github.com/asgard-ai-platform/skills) (commit `4e7f4f8e3898`), licensed under **MIT**. The original licence text is in `LICENSES/asgard-ai-platform__skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
