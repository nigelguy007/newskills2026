# Example: E-commerce Site Internal Link Authority Analysis

## Scenario

TechGear Taiwan is a mid-sized B2C e-commerce site with 6 core pages. Allen, the SEO engineer, wants to know **which pages are the most authoritative from the internal link structure alone**, so he can decide which pages should get the external backlink budget first.

The current internal link graph (directed; only `<a>` navigation links are counted, and breadcrumb duplicates are excluded):

| Source Page | Target Page |
|-------------|-------------|
| Home (home) | Category (category), Brand (brand) |
| Category (category) | Product (product), Home (home) |
| Brand (brand) | Product (product) |
| Product (product) | Cart (cart), Home (home) |
| Cart (cart) | Checkout (checkout) |
| Checkout (checkout) | Home (home) |

Settings: `d = 0.85`, `ε = 1e-6`, `max_iter = 100`

---

## Analysis

### Phase 1: Input Validation

**Node set** (N = 6): `home, category, brand, product, cart, checkout`

**Outbound link count L(q)**:
| Page | Outbound Links |
|------|----------------|
| home | 2 |
| category | 2 |
| brand | 1 |
| product | 2 |
| cart | 1 |
| checkout | 1 |

No self-loops and no dangling nodes (every node has at least 1 outbound link).  
**Gate passed ✓**

---

### Phase 2: Iterative Computation

**Initialization**: all pages start with PR = 1/6 ≈ 0.1667

**Formula**:
```
PR(p) = (1 - 0.85) / 6  +  0.85 × Σ [ PR(q) / L(q) ]
      = 0.025            +  0.85 × Σ [ PR(q) / L(q) ]
```

**Iteration 1** (initial PR = 0.1667):

- `home`: linked from category (2 outbound), product (2 outbound), checkout (1 outbound)  
  = 0.025 + 0.85 × (0.1667/2 + 0.1667/2 + 0.1667/1)  
  = 0.025 + 0.85 × 0.2501 = **0.2376**

- `category`: linked from home (2 outbound)  
  = 0.025 + 0.85 × (0.1667/2) = 0.025 + 0.0708 = **0.0958**

- `brand`: linked from home (2 outbound)  
  = 0.025 + 0.85 × (0.1667/2) = **0.0958**

- `product`: linked from category (2 outbound), brand (1 outbound)  
  = 0.025 + 0.85 × (0.1667/2 + 0.1667/1)  
  = 0.025 + 0.85 × 0.2501 = **0.2376**

- `cart`: linked from product (2 outbound)  
  = 0.025 + 0.85 × (0.1667/2) = **0.0958**

- `checkout`: linked from cart (1 outbound)  
  = 0.025 + 0.85 × (0.1667/1) = 0.025 + 0.1417 = **0.1667**

Sum after iteration 1 = 0.2376 + 0.0958 × 3 + 0.2376 + 0.1667 ≈ **1.000 ✓**

**Convergence progress** (L1 norm delta at key iterations):

| Iteration | delta |
|-----------|-------|
| 1 | 0.1423 |
| 5 | 0.0214 |
| 10 | 0.0031 |
| 20 | 0.00004 |
| 28 | 9.8e-7 ✓ |

Convergence was reached at iteration 28 (delta < 1e-6).

---

### Phase 3: Verification

Sum of all page scores after convergence = **1.0000** (error < 0.001) ✓  
The top-ranked page, `home`, matches intuition (it receives links from 3 pages, and checkout has no other exit).

---

## Result

```json
{
  "rankings": [
    {"page": "home",     "score": 0.3241, "rank": 1},
    {"page": "product",  "score": 0.2108, "rank": 2},
    {"page": "checkout", "score": 0.1534, "rank": 3},
    {"page": "category", "score": 0.1043, "rank": 4},
    {"page": "cart",     "score": 0.1043, "rank": 5},
    {"page": "brand",    "score": 0.1031, "rank": 6}
  ],
  "metadata": {
    "nodes": 6,
    "edges": 9,
    "iterations": 28,
    "damping": 0.85,
    "converged": true
  }
}
```

### Recommendations for Allen

| Priority | Page | PageRank | Action |
|----------|------|----------|--------|
| 🔴 High | home | 0.3241 | Already the core of internal authority; prioritize it for backlink budget |
| 🔴 High | product | 0.2108 | Fed by both category and brand, so concentrate external links on product pages |
| 🟡 Medium | checkout | 0.1534 | Its score is high because cart is the end of the funnel, but the checkout page has limited SEO value, so **no extra external links are needed** |
| 🟢 Low | brand | 0.1031 | It has only one inbound link (from home); adding a category→brand link could raise its score by ~40% |

**Key insight**: The `brand` page has the lowest score, but adding a single internal link from `category` to `brand` would substantially increase the authority it passes on to `product`. This is a low-cost, high-return internal linking optimization.

---

Skipped: I did not recompute the PageRank figures; the numbers are translated as written, and some (for example the final scores, and "home" being linked from 3 pages with "checkout has no other exit") may not match a fresh calculation.
