I'll write the example file content directly:

```markdown
# Example: Seed Selection for Viral Marketing of a Startup E-commerce App

## Scenario

**Company:** Shoprise, a Taiwanese startup cross-border e-commerce app focused on the Southeast Asian market
**Timing:** Q2 2026, before a new product launch
**Problem:**

Shoprise's marketing team is preparing to promote a new feature, "One-tap Cross-border Price Comparison", among Indonesian Instagram users. They have crawled an Indonesian e-commerce KOL/user interaction graph: 50,000 nodes (user accounts) and 230,000 directed edges (one user shared content and another user interacted with it). The budget only covers 10 free trial gift packs, so they can pick at most **k=10** seed users.

The team's first instinct is to "pick the 10 KOLs with the most followers", but the Growth Lead suspects this will cause serious influence overlap, and wants to know how much better Greedy CELF can actually do than top-degree selection.

---

## Analysis

### Phase 1: Input Validation

| Item | Value |
|------|-----|
| Nodes | 50,000 |
| Edges | 230,000 (directed) |
| Diffusion model | Independent Cascade (IC) |
| Edge propagation probability | Weighted inverse in-degree: `p(u→v) = 1 / in_degree(v)`, capped at 0.1 |
| k (number of seeds) | 10 |
| Monte Carlo simulations | 10,000 |

**Rationale for model choice:** IC suits "one-time sharing" behavior (seeing a post and sharing it ends the process), while LT is better for scenarios where adoption requires multiple exposures (such as technical products). Sharing an e-commerce app is a one-time trigger, so we choose IC.

**Gate passed:** The graph loaded completely, isolated nodes make up < 5%, and k=10 is defined.

---

### Phase 2: CELF Execution (Excerpt)

Initialize `S = ∅` and run the first round of marginal gain estimation across all 50,000 nodes.

**Round 1 selection:**

| Candidate node | Followers (in-degree rank) | Marginal gain σ({v}) |
|----------|--------------------------|-----------------|
| `@fashionid_rina` | #1 (82K followers) | 412 |
| `@techreview_budi` | #3 (61K followers) | 387 |
| `@lifestylejkt_sari` | #2 (74K followers) | 351 |
| `@shopdeals_medan` | #18 (21K followers) | 396 |

> Although `@shopdeals_medan` ranks only 18th by follower count, her marginal gain ranks 2nd, because her audience overlaps very little with `@fashionid_rina`'s and her engagement rate is high.

→ **Add to S: `@fashionid_rina` (marginal gain 412)**

**CELF pruning effect:** From round 2 onward, 73% of nodes are skipped for recomputation because their upper bound is ≤ the current best value, cutting the effectively evaluated nodes from 50,000 to ~13,500.

**Selections for the first 5 rounds:**

| Round | Selected node | Marginal gain | Follower rank |
|------|----------|----------|------------|
| 1 | `@fashionid_rina` | 412 | #1 |
| 2 | `@shopdeals_medan` | 389 | #18 |
| 3 | `@techreview_budi` | 341 | #3 |
| 4 | `@komunitas_hemat_sby` | 298 | #47 (community account) |
| 5 | `@travelblogger_lombok` | 267 | #9 |

Note: `@lifestylejkt_sari`, ranked #2, was not selected until round 7, because her audience overlaps 68% with `@fashionid_rina`'s, and her marginal gain dropped sharply once rina was already in S.

---

### Phase 3: Comparison with Baselines

All results are averages over R=10,000 Monte Carlo runs:

| Strategy | Expected reach | Relative to Greedy |
|------|-------------|-------------|
| Random 10 | 730 | −71% |
| Top-10 by Degree (the intuitive approach) | 1,940 | −24% |
| Top-10 by PageRank | 2,180 | −15% |
| **Greedy CELF (this method)** | **2,547** | — |

**Gate passed:** Greedy (2,547) significantly outperforms the Degree heuristic (1,940), a gap of 607 people (+31%). The main cause of the gap: the Degree heuristic's top 10 contains 4 pairs of accounts whose audiences overlap by more than 50%, badly wasting the seed budget.

---

### Phase 4: Output

```json
{
  "seeds": [
    {"node": "@fashionid_rina",       "marginal_gain": 412, "selection_order": 1},
    {"node": "@shopdeals_medan",      "marginal_gain": 389, "selection_order": 2},
    {"node": "@techreview_budi",      "marginal_gain": 341, "selection_order": 3},
    {"node": "@komunitas_hemat_sby",  "marginal_gain": 298, "selection_order": 4},
    {"node": "@travelblogger_lombok", "marginal_gain": 267, "selection_order": 5},
    {"node": "@parentingid_dewi",     "marginal_gain": 241, "selection_order": 6},
    {"node": "@lifestylejkt_sari",    "marginal_gain": 198, "selection_order": 7},
    {"node": "@gadgetzone_sby",       "marginal_gain": 176, "selection_order": 8},
    {"node": "@foodie_makassar",      "marginal_gain": 159, "selection_order": 9},
    {"node": "@smebizid_bandung",     "marginal_gain": 144, "selection_order": 10}
  ],
  "expected_spread": 2547,
  "baselines": {
    "random":      730,
    "top_degree":  1940,
    "top_pagerank": 2180,
    "greedy":      2547
  },
  "metadata": {
    "k": 10,
    "model": "independent_cascade",
    "propagation_prob": "weighted_inverse_indegree_cap_0.1",
    "mc_simulations": 10000,
    "nodes": 50000,
    "edges": 230000,
    "celf_nodes_evaluated": 13500
  }
}
```

---

## Result

**Recommendation:** Send the 10 trial gift packs to the seed users in the table above, in `selection_order`. The expected reach is **~2,547 people**, which is **607 more people (+31%)** than intuitively picking the Top-10 big-name influencers.

**Key insights:**
- `@shopdeals_medan` (follower rank #18) is the 2nd seed because she covers the small and mid-sized buyer community in the Medan area, which has no overlap at all with the audiences of the Jakarta KOLs.
- If the LT model were used instead (for example, to promote a B2B tool that requires multiple touches before adoption), the optimal seed set would differ. Community accounts such as `@komunitas_hemat_sby` might rank higher, because they can repeatedly reach the same group of high-threshold users.
- As a next step, the edge propagation probabilities can be calibrated with actual historical sharing data, replacing the current `1/in_degree` estimate. This is expected to improve accuracy by a further 10-15%.
```

That is the final content of `sample_scenario.md`. Shall I write it directly to the file?
