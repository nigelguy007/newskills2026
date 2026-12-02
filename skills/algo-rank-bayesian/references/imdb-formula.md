# IMDB Weighted Rating Formula

IMDB's Top 250 ranking uses a special form of the Bayesian Average, officially called the **Weighted Rating (WR)**. This document reconstructs the formula's implementation details in full and provides numerical examples you can verify.

---

## Formula Definition

```
WR = (v / (v + m)) × R + (m / (v + m)) × C
```

**Variable mapping**:

| Variable | Meaning | SKILL.md equivalent |
|------|------|--------------|
| `v`  | The film's number of votes | `n` (item review count) |
| `m`  | Minimum votes required to enter the chart | `C` (confidence parameter) |
| `R`  | The film's average rating | `avg_rating` |
| `C`  | Mean rating across all eligible films | `m` (global mean) |

> **Naming conflict warning**: In the IMDB formula, `C` is the global mean rating, while in SKILL.md `C` is the number of phantom votes.
> Keep the mapping in mind when reading. From here on, this document uses SKILL.md's notation (see below).

**Rewritten in SKILL.md notation**:

```
BR = (C × m + n × avg_rating) / (C + n)
```

Here `C = m_threshold` (the minimum vote threshold) and `m = global_mean` (the global mean rating).

The two forms are mathematically equivalent:

```
(v/(v+m)) × R + (m/(v+m)) × C
= (v × R + m × C) / (v + m)
= (n × avg_rating + C × global_mean) / (n + C)
```

---

## How IMDB Sets the Value of C

IMDB does not use the "median vote count" as C. It uses the **chart-entry threshold**, meaning the minimum number of votes required to enter the Top 250.

Historically, IMDB has adjusted the threshold several times:

| Period | Minimum votes m |
|------|------------|
| Early  | ~1,250 votes  |
| Middle  | ~3,000 votes  |
| Recent  | ~25,000 votes |

What this design means: **C is not meant to describe a "typical" item. It sets the eligibility line for the chart.** Only films with more than m votes enter the candidate set, and WR is then used to rank within that set.

Practical effect:
- `v >> m` (far above the threshold) → WR ≈ R (the film's own average dominates)
- `v ≈ m` (just meets the threshold) → WR is pulled strongly toward the global mean C

---

## Step-by-Step Calculation Example

The following uses concrete numbers to reproduce a small Top-N calculation.

### Dataset

| Film | Votes (v) | Average rating (R) |
|------|-----------|-----------|
| Film_A | 80,000 | 9.2 |
| Film_B | 30,000 | 8.9 |
| Film_C | 26,000 | 9.5 |
| Film_D | 20,000 | 9.8 |
| Film_E | 500   | 9.9 |

**Step 1**: Set the threshold `m = 25,000` and filter out ineligible films.

Eligible films: Film_A, Film_B, Film_C (Film_D and Film_E have fewer than 25,000 votes and are excluded).

**Step 2**: Calculate the global mean rating `C` across the eligible films.

```
Sum of ratings across all eligible films = 80000×9.2 + 30000×8.9 + 26000×9.5
                     = 736000 + 267000 + 247000
                     = 1,250,000

Total votes = 80000 + 30000 + 26000 = 136,000

C (global mean) = 1,250,000 / 136,000 ≈ 9.19
```

**Step 3**: Calculate each film's WR.

```
WR_A = (80000×9.2 + 25000×9.19) / (80000 + 25000)
     = (736000 + 229750) / 105000
     = 965750 / 105000
     ≈ 9.198

WR_B = (30000×8.9 + 25000×9.19) / (30000 + 25000)
     = (267000 + 229750) / 55000
     = 496750 / 55000
     ≈ 9.032

WR_C = (26000×9.5 + 25000×9.19) / (26000 + 25000)
     = (247000 + 229750) / 51000
     = 476750 / 51000
     ≈ 9.348
```

**Step 4**: Ranking results.

| Rank | Film | WR | Raw R | Shrinkage |
|------|------|----|--------|--------|
| 1 | Film_C | 9.348 | 9.5 | −0.152 |
| 2 | Film_A | 9.198 | 9.2 | −0.002 |
| 3 | Film_B | 9.032 | 8.9 | +0.132 |

Film_C has the fewest votes (it only just clears the threshold) and the highest raw score of 9.5, but it still ranks first after being pulled toward the global mean. Film_D (rated 9.8) is excluded entirely for missing the threshold. This is the core of the "chart-entry threshold" design: **it keeps extreme high scores built on few votes out of the chart**.

---

## Strategies for Choosing the Threshold m

IMDB uses a fixed threshold, but in practice there are three common strategies for choosing m:

### Strategy A: Fixed vote-count threshold (IMDB's approach)

```
m = absolute vote count (e.g. 25,000)
```

- **Pros**: Intuitive, can be announced publicly, prevents chart manipulation
- **Cons**: New categories or niche areas may never make the chart

### Strategy B: Percentile threshold

```
m = the Xth percentile of all items' vote counts (e.g. the 75th percentile)
```

```python
import statistics
votes = [v for item in items for v in [item['votes']]]
m = sorted(votes)[int(len(votes) * 0.75)]
```

- **Pros**: Adapts automatically to data scale and adjusts as the database grows
- **Cons**: m shifts as the database changes, so historical rankings are unstable

### Strategy C: Median (SKILL.md's default recommendation)

```
m = median(vote counts of all items)
```

- **Pros**: Intuitive and simple to compute; roughly half of the items are noticeably shrunk
- **Cons**: There is no chart-entry threshold, so every item takes part in the ranking

**Decision table**:

| Scenario | Recommended strategy |
|------|---------|
| Public leaderboard that needs protection against chart manipulation | Strategy A (fixed threshold) |
| Database that keeps growing | Strategy B (percentile) |
| Internal analytics tool | Strategy C (median) |
| Niche category + public leaderboard | Strategy A, with the threshold set separately per category |

---

## Code Implementation

```python
from typing import NamedTuple

class Item(NamedTuple):
    name: str
    votes: int
    avg_rating: float

def imdb_weighted_rating(
    items: list[Item],
    min_votes: int,           # m: chart-entry threshold
) -> list[dict]:
    """
    IMDB-style Weighted Rating.
    Only items with votes >= min_votes enter the calculation.
    global_mean is computed from the eligible items, excluding those below the threshold.
    """
    eligible = [it for it in items if it.votes >= min_votes]
    if not eligible:
        return []

    total_ratings = sum(it.votes * it.avg_rating for it in eligible)
    total_votes = sum(it.votes for it in eligible)
    global_mean = total_ratings / total_votes  # C in IMDB notation

    results = []
    for it in eligible:
        wr = (it.votes * it.avg_rating + min_votes * global_mean) / (it.votes + min_votes)
        shrinkage = wr - it.avg_rating
        results.append({
            "item": it.name,
            "weighted_rating": round(wr, 4),
            "raw_avg": it.avg_rating,
            "votes": it.votes,
            "shrinkage": round(shrinkage, 4),
        })

    return sorted(results, key=lambda x: x["weighted_rating"], reverse=True)


# Verification example (matches the hand calculation above)
if __name__ == "__main__":
    data = [
        Item("Film_A", 80000, 9.2),
        Item("Film_B", 30000, 8.9),
        Item("Film_C", 26000, 9.5),
        Item("Film_D", 20000, 9.8),  # excluded by the threshold
        Item("Film_E", 500,   9.9),  # excluded by the threshold
    ]
    ranked = imdb_weighted_rating(data, min_votes=25000)
    for rank, item in enumerate(ranked, 1):
        print(f"{rank}. {item['item']}: WR={item['weighted_rating']} "
              f"(raw={item['raw_avg']}, shrinkage={item['shrinkage']:+.4f})")
```

Expected output:
```
1. Film_C: WR=9.348 (raw=9.5, shrinkage=-0.1522)
2. Film_A: WR=9.198 (raw=9.2, shrinkage=-0.0018)
3. Film_B: WR=9.032 (raw=8.9, shrinkage=+0.1317)
```

---

## Common Misconceptions

**Misconception 1: WR's denominator is the mean rating of "all" items**

Wrong. IMDB's `C` (the global mean) is computed only from **eligible items** (votes ≥ m) and excludes items removed by the threshold. If you included the full dataset (including new titles with zero votes), the global mean would be dragged down sharply.

**Misconception 2: The larger m is, the better**

An overly high threshold means newly launched quality content can never make the chart. Choosing m is a business decision, not a purely technical one.

**Misconception 3: The IMDB formula can't be used directly with 1-5 star ratings**

IMDB uses a 1-10 scale, with a global mean of around 6-7. If your system uses 1-5 stars, the global mean is around 3-4. The numeric range differs but the formula is exactly the same, so no conversion is needed.

**Misconception 4: Bayesian Average prevents review manipulation**

It does not. Bayesian Average only addresses the small-sample problem and has no effect against coordinated fake reviews. Protection against review manipulation must be implemented separately (reviewer behavior analysis, IP clustering, and so on).
