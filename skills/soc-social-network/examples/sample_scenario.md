Below is the full content of `sample_scenario.md`. Please write it to `soc-social-network/examples/sample_scenario.md`:

```markdown
# Example: Cross-Department Advice Network Analysis at a SaaS Startup

## Scenario

**Company background:** Vertalo, a 60-person B2B SaaS startup that offers a real estate investment management platform. The organization has four departments: Engineering (22 people), Product (8), Sales (18), and Customer Success (12).

**User question:**
> "Product decisions have become very slow lately, Sales and Engineering barely talk to each other, and customer needs never reach the developers. I want to know how information actually flows through our company, and who the truly key people are."

Maya, the HR director, ran an anonymous survey (N=60) with the question:
*"When you need advice or information for your work, who do you go to most often?"* (list up to 5 people)

---

## Analysis

### Step 1 — Define the Network

- **Nodes:** All employees, N = 60
- **Tie definition:** Advice-seeking tie. Node A naming node B means A seeks advice from B (directed graph)
- **Data source:** Anonymous HR survey, 92% response rate (55/60)

### Step 2 — Collect Data Summary

The survey produced 247 directed ties. On average, each person was named 4.1 times (in-degree).

### Step 3 — Calculate Centrality Metrics

Top 10 nodes by betweenness centrality, with department:

| Node | Title | Department | Degree (in) | Betweenness | Role |
|------|-------|------------|-------------|-------------|------|
| Priya S. | Product Manager (Senior) | Product | 31 | **0.38** | **Bridge** |
| Daniel K. | Engineering Lead | Engineering | 18 | 0.21 | Hub (within Engineering) |
| Tomás R. | Head of Customer Success | CS | 16 | 0.19 | Bridge |
| Elena W. | Sales Director | Sales | 22 | 0.09 | Hub (within Sales) |
| CEO (Marcus) | CEO | Cross-department | 14 | 0.07 | Hub |
| Wei C. | Engineer | Engineering | 12 | 0.05 | Hub (within Engineering) |
| ...(remaining 54 people) | — | — | < 8 | < 0.04 | Peripheral |

> **Note:** CEO Marcus has an in-degree of 14 but a betweenness of only 0.07, far below Priya's.
> This is a classic Iron Law case: Marcus has many ties, but most are within the same circle and not on the critical paths.

### Step 4 — Identify Structural Patterns

**Clusters:**
- Engineering cluster (22 people, highly interconnected, average internal tie density 0.61)
- Sales cluster (18 people, density 0.58)
- CS cluster (12 people, density 0.53)
- Product cluster (8 people, density 0.44, but with the most external ties)

**Bridges:**
- **Priya S. (Product):** The only node connecting Engineering ↔ Sales ↔ CS, betweenness = 0.38
- **Tomás R. (CS):** A secondary bridge connecting CS ↔ Engineering, betweenness = 0.19

**Structural Holes:**
- Between Sales and Engineering: **zero direct ties**. Every path must go through Priya or Tomás
- Between Sales and CS: only 3 direct ties (the Elena W. ↔ Tomás link)

**Isolates:**
- 5 engineers were not named by anyone outside their own department (internal ties only), forming information silos

**Weak Tie analysis:**
- Sales → Engineering cross-department ties number only 7 (8% of all Sales ties), and all of them are concentrated on Priya
- Applying Granovetter: the Sales team has almost no weak-tie channel to fresh information from the Engineering side, and only strong ties circulate within the Sales cluster

---

## Result

```markdown
# Network Analysis: Vertalo Advice Network (2026 Q1)

## Network Definition
- Nodes: All employees (N = 60, 55 valid responses)
- Tie definition: Advice-seeking tie (directed, weighted)
- Data source: Anonymous HR survey, 2026-03-15

## Key Metrics
| Node | Degree (in) | Betweenness | Role |
|------|-------------|-------------|------|
| Priya S. | 31 | 0.38 | Super Bridge |
| Tomás R. | 16 | 0.19 | Secondary Bridge |
| Elena W. | 22 | 0.09 | Sales cluster Hub |
| Daniel K. | 18 | 0.21 | Engineering cluster Hub |
| Marcus (CEO) | 14 | 0.07 | Peripheral Hub (not on critical paths) |

## Structural Findings
- Clusters: Four dense internal clusters: Engineering, Sales, CS, and Product
- Bridges: Priya S. is the only node connecting the three main departments
- Structural holes: A complete structural hole exists between Sales and Engineering, and all information flows through Priya
- Isolates: 5 engineers are purely internal nodes with no cross-department ties

## Implications
1. **Immediate risk: if Priya leaves, cross-department communication collapses**
   → Action: Identify and develop a second bridge (suggestion: have Engineering Lead Daniel K. set up a regular direct sync with the Sales side)

2. **The root cause of Sales needs not reaching Engineering is confirmed**
   → Caused by the structural hole: Sales' customer needs → Priya → Engineering, so Priya is a single-point bottleneck rather than a process problem
   → Action: Set up a weekly direct Sales × Engineering meeting (creating a new weak-tie channel)

3. **The CEO's influence is overestimated**
   → Marcus has high degree but low betweenness; he sits inside a dense core cluster, not on critical paths
   → Action: Senior leadership does not need to force involvement in cross-department coordination; simply give the bridges formal authority

4. **The 5 isolated engineers need attention**
   → Other departments may not know about their expertise, and they do not receive external requirements
   → Action: Set up rotation pairing between these engineers and CS or Product

```

### Additional Notes

**Answering the original questions:**
- "Who are the truly key people?" → **Priya S.** (Product Manager, not the CEO and not the Sales Director)
- "How does information flow?" → Nearly all cross-department information passes through Priya as a single point, and a complete structural hole exists between Sales ↔ Engineering
- "Why are product decisions slow?" → Priya is the only bridge, so her bandwidth is the ceiling on the organization's cross-department communication
```
