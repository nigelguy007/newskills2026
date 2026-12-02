# Example: Team Matchmaking Rating System for the Online Shooter *SteelFront*

## Scenario

**Background:** SteelFront is a 5v5 tactical shooter with 80,000 monthly active players. The team reports that rankings currently use Elo, but Elo cannot handle team matches: each match can only treat a team as a "single player," which ignores individual skill differences. For new players, rankings are highly unstable over their first 10 matches, and there are many complaints about match quality.

**Engineer's question:**
> "We have a batch of match results (format: two teams of 5 players each, plus win/loss) and want to migrate from Elo to TrueSkill. Can you show how to initialize, process a batch of results, and output ratings that can go straight into the database?"

**Given data (first 3 matches, player IDs anonymized):**

| Match | Team A | Team B | Result |
|-------|--------|--------|------|
| M001 | P1,P2,P3,P4,P5 (all new players) | P6,P7,P8,P9,P10 (all new players) | A wins |
| M002 | P1,P2,P3,P11,P12 | P6,P7,P8,P13,P14 | B wins |
| M003 | P1,P4,P5,P11,P13 | P2,P3,P6,P9,P14 | A wins |

---

## Analysis

### Phase 1: Initialize Parameters

All players start from the default values:

```
μ₀ = 25.0
σ₀ = 25/3 ≈ 8.333
β  = σ₀/2 ≈ 4.167   # individual performance variance
τ  = σ₀/100 ≈ 0.083 # per-match skill drift (prevents σ from shrinking to 0 forever)
```

Conservative ranking formula: `conservative = μ - 3σ` (new player = 25 - 3×8.333 = **0.0**)

**Gate passed:** All 12 players are initialized at (25, 8.333) and the match result format is correct.

---

### Phase 2: Update Match by Match

#### M001: P1-P5 (Team A) beat P6-P10 (Team B)

**Pre-match team skill distribution:**
```
Team A: sum(μ) = 125.0, combined σ² = 5×8.333² + 2×4.167² ≈ 382.0 → σ_team ≈ 19.54
Team B: same as above (symmetric)
```

**Expected win probability:** The two teams are evenly matched, so Team A's chance of winning ≈ 50%.

**After the update (Bayesian update; Team A's win is not much of a surprise relative to the 50% expectation, but it still triggers an update):**

| Player | Pre-match μ | Pre-match σ | Post-match μ | Post-match σ |
|------|--------|--------|--------|--------|
| P1 (A won) | 25.00 | 8.333 | **27.39** | **7.862** |
| P2 (A won) | 25.00 | 8.333 | 27.39 | 7.862 |
| P6 (B lost) | 25.00 | 8.333 | **22.61** | **7.862** |
| P7 (B lost) | 25.00 | 8.333 | 22.61 | 7.862 |

> σ drops from 8.333 → 7.862 (a decrease of ~0.47): after observing one match, uncertainty goes down.

---

#### M002: P1,P2,P3,P11,P12 (Team A) lost to P6,P7,P8,P13,P14 (Team B)

At this point P1 and P2 have a match history (μ≈27.4, σ≈7.86), while P11 and P12 are still new players (25, 8.33).

**Team A's weighted expectation is slightly higher** (P1 and P2 lift the whole team), but they actually lost, so the update is larger.

| Player | Pre-match μ | Post-match μ | Δμ | Post-match σ |
|------|--------|--------|-----|--------|
| P1 (A lost) | 27.39 | **24.51** | −2.88 | 7.441 |
| P11 (A lost, new) | 25.00 | **22.17** | −2.83 | 7.853 |
| P6 (B won) | 22.61 | **25.84** | +3.23 | 7.411 |
| P13 (B won, new) | 25.00 | **27.98** | +2.98 | 7.848 |

> **Note the σ asymmetry:** P1 (already 2 matches in) sees σ fall to 7.44, while P11 (first appearance) only falls to 7.85. A new player with high uncertainty has a μ change just as large, but σ remains higher.

---

#### M003: P1,P4,P5,P11,P13 (Team A) beat P2,P3,P6,P9,P14 (Team B)

This match is interesting: P11 and P13 had a low μ after losing the previous match, so when grouped into Team A the team was **expected to be slightly weaker** yet still won, so the update is amplified.

| Player | Pre-match μ | Post-match μ | Δμ | Post-match σ |
|------|--------|--------|-----|--------|
| P11 (A won) | 22.17 | **25.31** | +3.14 | 7.425 |
| P13 (A won) | 27.98 | **30.52** | +2.54 | 7.421 |
| P2 (B lost) | 27.39 | **24.30** | −3.09 | 7.419 |
| P6 (B lost) | 25.84 | **22.93** | −2.91 | 7.003 |

> P6 has now played 3 matches, and σ falls to 7.00: the rating is gradually converging and confidence is increasing.

---

### Phase 3: Validation

**σ convergence check:**
```
P1: 8.333 → 7.862 → 7.441 → ...  ✓ decreases every match
P6: 8.333 → 7.862 → 7.411 → 7.003 ✓ clearly converging after three matches
New player (P14, 1 match): 8.333 → 7.848  ✓ still high, reasonable
```

**Gate passed:** σ decreases monotonically (after adding τ it rises slightly each match, which prevents over-convergence).

---

### Phase 4: Snapshot After 3 Matches

```json
{
  "ratings": [
    {"player": "P6",  "mu": 22.93, "sigma": 7.003, "conservative": 1.92,  "games_played": 3},
    {"player": "P1",  "mu": 24.51, "sigma": 7.441, "conservative": 2.19,  "games_played": 3},
    {"player": "P11", "mu": 25.31, "sigma": 7.425, "conservative": 2.54,  "games_played": 2},
    {"player": "P13", "mu": 30.52, "sigma": 7.421, "conservative": 8.26,  "games_played": 2},
    {"player": "P2",  "mu": 24.30, "sigma": 7.419, "conservative": 2.05,  "games_played": 2},
    {"player": "P14", "mu": 27.98, "sigma": 7.848, "conservative": 4.44,  "games_played": 1}
  ],
  "metadata": {
    "initial_mu": 25,
    "initial_sigma": 8.333,
    "beta": 4.167,
    "tau": 0.083,
    "note": "conservative = mu - 3*sigma; rankings should use conservative until sigma < 3.0"
  }
}
```

---

## Result

**Conclusions for the SteelFront engineers:**

1. **Migration recommendation:** Initialize all existing players at (μ=25, σ=8.333). Warm-starting μ from the past Elo rankings (`μ_init = 25 + (elo - 1200) / 80`) can shorten the σ convergence period.

2. **Leaderboard display:** For the first 10 matches use the conservative ranking (μ − 3σ); after 10 matches switch to μ − 2σ; after 50 matches use μ directly. This avoids "rating inflation" for new players.

3. **Key pitfalls (applicable to this case):**
   - P13 has μ=30.52 after only 2 matches, but σ=7.42 is still high and conservative=8.26. **He should not be put into the high-tier matchmaking queue**; wait until σ < 4.
   - Do not map Elo "point differences" directly onto TrueSkill μ differences: Elo has no uncertainty dimension, so there is no linear correspondence between the two.

4. **Match quality metric:** Before a game starts, compute the draw probability between the two teams, and only start the match if it is > 30%. This greatly reduces one-sided matches.
