# Example: Startup Fall Recruiting — Stable Matching of 5 Candidates × 5 Positions

## Scenario

FinStack (a fintech startup) has 5 open positions in this year's fall recruiting: Frontend Engineer (FE), Backend Engineer (BE), Data Engineer (DE), Product Manager (PM), and Security Engineer (SEC). HR lead Kelly has received 5 final candidates: Alice, Bob, Carol, Dave, and Eve.

Both sides have finished rating each other. Kelly wants a "stable matching" list that guarantees no one ends up in the situation where, after offers go out, "a candidate prefers a different position, and that position also prefers that candidate" (a blocking pair), which would lead to rejected offers or internal competition.

Kelly decided to make the **company positions the proposer side** (the company extends offers first). FinStack's brand is relatively weak, so letting the company lock in its first-choice candidates first reduces the offer rejection rate.

### Preference Rankings

**Company position preferences (highest to lowest):**

| Position | 1st | 2nd | 3rd | 4th | 5th |
|------|------|------|------|------|------|
| FE   | Carol | Alice | Eve  | Bob  | Dave |
| BE   | Alice | Dave  | Bob  | Eve  | Carol |
| DE   | Eve  | Carol | Dave | Alice | Bob |
| PM   | Bob  | Alice | Carol | Dave | Eve |
| SEC  | Dave | Eve   | Alice | Bob  | Carol |

**Candidate preferences (highest to lowest):**

| Candidate | 1st | 2nd | 3rd | 4th | 5th |
|--------|------|------|------|------|------|
| Alice  | BE   | PM   | FE   | SEC  | DE  |
| Bob    | PM   | BE   | DE   | FE   | SEC |
| Carol  | FE   | DE   | PM   | BE   | SEC |
| Dave   | SEC  | BE   | DE   | PM   | FE  |
| Eve    | DE   | SEC  | FE   | PM   | BE  |

---

## Analysis

### Phase 1: Input Validation

- 5 on each side, equal numbers ✓
- Each side has a complete ranking of the other side (5 of 5) ✓
- No duplicates, no omissions ✓
- **Proposer side: company positions** (FE, BE, DE, PM, SEC)

Gate passed; proceed to the core algorithm.

---

### Phase 2: Gale-Shapley Execution Trace

> Notation: `X → Y` = X proposes to Y, `Y ✓ X` = Y accepts, `Y ✗ X` = Y rejects

**Round 1: Every position proposes to its 1st choice**

| Position | Proposes to | Candidate response |
|------|--------|-----------|
| FE   | Carol  | Carol tentatively accepts (first offer) |
| BE   | Alice  | Alice tentatively accepts (first offer) |
| DE   | Eve    | Eve tentatively accepts (first offer) |
| PM   | Bob    | Bob tentatively accepts (first offer) |
| SEC  | Dave   | Dave tentatively accepts (first offer) |

After Round 1: everyone is matched, no free positions remain.  
**→ The algorithm terminates in Round 1.** (Best case for n=5: all first choices are conflict-free)

---

### Phase 3: Stability Verification

Check all 10 unmatched combinations for blocking pairs:

| Unmatched combination | Condition A (position preference) | Condition B (candidate preference) | Blocking? |
|------------|-----------------|-----------------|---------|
| FE ↔ Alice | FE ranks Alice 2nd (higher than Carol, the 1st? No, Carol is 1st) | — | No |
| FE ↔ Bob   | FE ranks Bob 4th (lower than Carol, 1st) | — | No |
| FE ↔ Dave  | FE ranks Dave 5th (lower than Carol, 1st) | — | No |
| FE ↔ Eve   | FE ranks Eve 3rd (lower than Carol, 1st) | — | No |
| BE ↔ Bob   | BE ranks Bob 3rd (lower than Alice, 1st) | — | No |
| BE ↔ Carol | BE ranks Carol 5th (lower than Alice, 1st) | — | No |
| BE ↔ Dave  | BE ranks Dave 2nd (higher than Alice) ✓ | Dave prefers SEC (1st) > BE (2nd) → Dave does not prefer BE over SEC | No |
| DE ↔ Alice | DE ranks Alice 4th (lower than Eve, 1st) | — | No |
| PM ↔ Alice | PM ranks Alice 2nd (higher than Bob) ✓ | Alice prefers BE (1st) > PM (2nd) → Alice does not prefer PM over BE | No |
| SEC ↔ Eve  | SEC ranks Eve 2nd (higher than Dave) ✓ | Eve prefers DE (1st) > SEC (2nd) → Eve does not prefer SEC over DE | No |

**Blocking pairs: 0**  
Gate passed; stable matching confirmed.

---

### Phase 4: Interpreting the Result

Because the company is the proposer side, this result is the **company-optimal stable matching**:

- FE gets its first choice, Carol
- BE gets its first choice, Alice
- DE gets its first choice, Eve
- PM gets its first choice, Bob
- SEC gets its first choice, Dave

For candidates, this is the **reviewer-pessimal** stable matching. If candidates were the proposers instead, the result could be more favorable to them. Kelly should explain the matching logic to candidates to maintain transparency.

---

## Result

```json
{
  "matching": [
    {"proposer": "FE",  "reviewer": "Carol", "proposer_rank": 1, "reviewer_rank": 1},
    {"proposer": "BE",  "reviewer": "Alice", "proposer_rank": 1, "reviewer_rank": 1},
    {"proposer": "DE",  "reviewer": "Eve",   "proposer_rank": 1, "reviewer_rank": 1},
    {"proposer": "PM",  "reviewer": "Bob",   "proposer_rank": 1, "reviewer_rank": 1},
    {"proposer": "SEC", "reviewer": "Dave",  "proposer_rank": 1, "reviewer_rank": 1}
  ],
  "metadata": {
    "pairs": 5,
    "rounds": 1,
    "blocking_pairs": 0,
    "proposer_side": "job_positions"
  }
}
```

### Recommended Actions for Kelly

1. **Send all 5 offers at once**: There were no conflicts in Round 1, so you can confirm immediately without staging.
2. **Tell candidates the matching is company-first**: If a candidate says "this isn't the position I wanted most," explain the stable matching logic so it isn't mistaken for discrimination.
3. **Fallback if a candidate rejects an offer**: If anyone declines (for example, preferring an outside company), re-run Gale-Shapley with the decliner marked as unavailable and bring in a backup candidate.
4. **Consider candidate-first next time**: If FinStack's brand strengthens, switch to candidates proposing. This can serve as a bargaining chip for attracting talent ("we let you choose the position").
