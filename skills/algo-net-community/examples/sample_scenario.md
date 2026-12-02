# Example: Cross-Department Collaboration Network Analysis at a SaaS Company

## Scenario

**Company:** Parchment Analytics (Taipei, 150-person SaaS company)
**Situation:** After the Q1 2026 reorganization, HR Director Jenny Liu wants to know whether employees' actual collaboration patterns match the org chart. She exported three months of message interaction records from the Slack workspace (2025-10-01 to 2025-12-31; public channel messages plus DM count statistics, bots excluded).

**User question:**
> "I have a table of employee interaction frequencies (CSV). I want to know what 'communication circles' form naturally inside the company, and whether they match our current split into 5 departments. There are about 130 employees and 3 months of data."

**Data format (sample):**
```csv
source,target,messages
alice.chen,bob.wu,142
alice.chen,carol.lin,88
bob.wu,dave.ho,201
...
```
2,847 edges in total, with an average weight of 47 messages per quarter.

---

## Analysis

### Phase 1: Input Validation & Graph Construction

**Nodes:** 130 employees (after excluding 8 who have left, 122 valid nodes remain)
**Edges:** 2,847 (only edges with total bidirectional interactions ≥ 10 are kept; 1,983 remain after filtering)
**Isolated nodes:** 3 (new hires with < 30 days of tenure), flagged and excluded from community detection

**Gate ✓** — Graph loaded, average degree = 32.5, density 0.27 (moderately dense, suitable for Louvain)

**Resolution limit check (Iron Law):**
- E = 1,983 edges
- √(2E) ≈ √3,966 ≈ 63
- Conclusion: communities smaller than 63 members can in theory still be detected; however, if small circles of fewer than 8-10 people exist, they may get merged. → Set γ = 1.2 to capture finer-grained communities.

### Phase 2: Running Louvain

Because of the non-determinism issue, run it 10 times and keep the result with the highest modularity:

| Run | Communities | Modularity Q |
|---------|--------|-------------|
| Run 1   | 7      | 0.623       |
| Run 3   | 6      | 0.618       |
| Run 7   | 7      | **0.641**   ← selected |
| Run 10  | 8      | 0.629       |

**Best result: 7 communities, Q = 0.641**

### Phase 3: Validation & Manual Cross-Check

**Gate 1 — Q > 0 ✓** (0.641 indicates a strong modular structure)

**Community size distribution:**

| Community ID | Size | Internal density | Top 3 most interactive members |
|--------|------|---------|--------------|
| C0      | 38   | 0.51    | alice.chen, bob.wu, erin.kao |
| C1      | 22   | 0.63    | frank.lin, grace.wu, henry.chang |
| C2      | 18   | 0.58    | iris.chen, jason.ho, karen.liu |
| C3      | 15   | 0.44    | leo.wang, mia.sun, nina.tsai |
| C4      | 12   | 0.72    | oscar.chen, penny.yeh, quinn.wu |
| C5      | 11   | 0.69    | ryan.lin, sara.ho, tina.chen |
| C6      | 6    | 0.81    | uma.wu, victor.lin, wendy.kao |

**Gate 2 — Size distribution ✓** (largest community has 38 members; no anomaly such as "one giant community plus all singletons")

**Comparison with official departments (confusion matrix summary):**

```
                C0   C1   C2   C3   C4   C5   C6
Engineering(52) 31    5    4    8    2    1    1
Product(28)      4   18    2    1    0    2    1
Sales(20)        1    0   11    0    7    1    0
Data(15)         2    0    1    8    1    2    1
HR/Ops(25)       0    1    0    0    2    5    3  ← scattered across multiple communities
```

**Key findings:**
1. **C0 = Engineering + Data mix**: 8 members of the Data team are tightly intermixed with the Engineering core, showing that Data is in practice coupled with Eng rather than operating independently.
2. **Sales splits into C2 + C4**: The Sales team has two clearly distinct communication circles. Follow-up showed they correspond to the "enterprise accounts group" and the "SMB group", and the two managers each have their own Slack group culture.
3. **C6 (a 6-person, high-density group) = the cross-department core bridgers**: It includes the HR Director, CTO, CMO and 3 PMs, and serves as the organization's bridging node.
4. **HR/Ops is scattered**: HR members appear in 5 different communities, consistent with their "support" role.

### Phase 4: Resolution Sensitivity Check

| γ value | Communities | Q     | Notes |
|-----|-------|-------|-----|
| 0.8 | 4     | 0.587 | Over-merged; the Sales split disappears |
| 1.0 | 6     | 0.631 | Standard setting |
| 1.2 | 7     | 0.641 | **Selected**: reveals the internal split within Sales |
| 1.5 | 11    | 0.608 | Too fine; C6 is broken apart |

γ = 1.2 is the best resolution: it has the highest Q and fits business intuition.

---

## Result

```json
{
  "communities": [
    {"id": 0, "size": 38, "top_members": ["alice.chen", "bob.wu", "erin.kao"],
     "internal_density": 0.51, "label": "Engineering-Data融合圈"},
    {"id": 1, "size": 22, "top_members": ["frank.lin", "grace.wu", "henry.chang"],
     "internal_density": 0.63, "label": "Product Core"},
    {"id": 2, "size": 18, "top_members": ["iris.chen", "jason.ho", "karen.liu"],
     "internal_density": 0.58, "label": "Sales企業客戶組"},
    {"id": 3, "size": 15, "top_members": ["leo.wang", "mia.sun", "nina.tsai"],
     "internal_density": 0.44, "label": "Engineering Platform子團隊"},
    {"id": 4, "size": 12, "top_members": ["oscar.chen", "penny.yeh", "quinn.wu"],
     "internal_density": 0.72, "label": "Sales中小企業組"},
    {"id": 5, "size": 11, "top_members": ["ryan.lin", "sara.ho", "tina.chen"],
     "internal_density": 0.69, "label": "HR-Ops核心"},
    {"id": 6, "size": 6,  "top_members": ["uma.wu", "victor.lin", "wendy.kao"],
     "internal_density": 0.81, "label": "跨部門橋接者（高層）"}
  ],
  "summary": {
    "num_communities": 7,
    "modularity": 0.641,
    "largest": 38,
    "smallest": 6,
    "resolution_gamma": 1.2
  },
  "metadata": {
    "algorithm": "louvain",
    "runs": 10,
    "nodes": 122,
    "edges": 1983,
    "period": "2025-10-01 to 2025-12-31"
  }
}
```

**Recommendations for Jenny Liu:**

1. **There is a significant gap between the org structure and actual communication**: 7 communication communities were detected versus the 5 official departments. The main differences are that the Data team effectively belongs to the Engineering communication circle, and that Sales has naturally split into two sub-culture groups.
2. **Q1 reorganization suggestions**: Consider formally moving the Data team under Engineering's reporting line, or at least assigning a shared PM; formalize management of the two Sales groups.
3. **The C6 bridgers need protecting**: These 6 people are the organization's communication hub, and the departure of any one of them would significantly reduce cross-department information flow.
4. **Limitations**: This analysis is based on Slack message frequency and does **not** represent work quality or trust. Interpreting what the communities mean should be confirmed through 1:1 interviews.
