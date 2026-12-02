# Reading Sports Data: Advanced Statistics, Caveats & Era-Adjustment

## Advanced Statistics vs. Traditional Statistics

### Limits of Traditional Statistics

| Metric | Problem | Example |
|------|------|------|
| **Batting average (.300)** | Does not distinguish hit types (single vs. home run) | Player A: .300 average, but 90% of his hits are singles; Player B: .300 average, but 40% of his hits go for extra bases. B's offensive value is far higher than A's, yet the traditional batting average is identical. |
| **RBI (runs batted in)** | Heavily affected by how often teammates reach base | The cleanup hitter on Team A produces 150 RBI; the cleanup hitter on Team B produces 90 RBI. More RBI does not mean a stronger hitter; it may just mean stronger teammates. |
| **Win-loss record (W-L)** | A pitcher's wins and losses are affected by his teammates' defense and lineup | Pitcher A starts 10 games, going 6-4 with a 4.20 ERA; Pitcher B starts 10 games, going 4-6 with a 2.80 ERA. W-L does not reflect a pitcher's true performance. |
| **Average (AVG)** | Does not distinguish period or opponent strength | A player hits .350 against weak teams and .280 against strong teams. A single batting average hides the opponent effect. |

### Advantages (and Limits) of Advanced Statistics

| Metric | Advantage | Limit |
|------|------|------|
| **wRC+ (weighted runs created plus)** | Evaluates a hitter's overall value, adjusted to the league average | Relies on complex calculation; not easy for every fan to understand |
| **WAR (wins above replacement)** | A universal metric for comparing across positions and roles | Several calculation methods exist (Baseball-Reference vs. FanGraphs), and results can differ by 5-10% |
| **FIP vs. ERA** | FIP strips out the effect of defense and better predicts a pitcher's future performance | FIP cannot explain historical results; ERA is still the official record |
| **Exit Velocity / Launch Angle (the speed and angle at which the ball leaves the bat)** | A true physical measure of batted-ball quality, unaffected by luck | Requires sports tracking equipment (Statcast, etc.), which not every league has |

## Why Era-Adjustment Is Necessary

### The Trap of Cross-Era Comparison

**Scenario 1: Cycles of batting-average inflation and deflation**

| Era | League average AVG | Player's result | Relative to league (era-adjusted) |
|------|-------------|--------|----------------------|
| 1985 | .271 | .320 | +49 points (outstanding) |
| 2005 | .264 | .310 | +46 points (outstanding) |
| 1994 (strike-shortened) | .294 | .350 | +56 points, but a lively ball and few imports |
| 2023 | .251 | .310 | +59 points (elite) |

**Conclusion**: You cannot simply say "a .350 in 1994 is better than a .310 in 2023." You must measure each against the league context of that year.

**Scenario 2: Rule changes**

| Rule change | Timing | Effect | Adjustment method |
|---------|------|------|---------|
| **Three-point line distance change (NBA)** | Began 1979, 1994, 1998 | Three-point line at 21 feet (1994) vs. 23.75 feet (modern) | Adjust FG% using 3P% weighted by distance |
| **Ball elasticity (MLB)** | 2019-2020; dead ball from 2021 | Home runs surged in 2019; in 2021 the ball was deader and home runs fell 20% | Label "year + ball liveliness" and do not compare directly across years |
| **Baseball rule: pitcher transfer to IL (injured list) rule** | From 2022 | If teams can swap pitchers more easily, ERA will fall | Note the year the rule took effect |
| **League expansion** | 1992, 1997, 2012, etc. | New teams joining cause talent dilution or concentration | When comparing across an expansion boundary, add a label |

### Era-Adjusted Metrics Reference

| Term | Calculation logic | When to use |
|------|--------|--------|
| **OPS+ (adjusted OPS)** | (OPS / league OPS) × 100; 100 is league average | Comparing hitters' ability across eras |
| **ERA+ (adjusted ERA)** | (league ERA / player ERA) × 100; 100 is league average | Comparing pitchers' run-prevention ability across eras |
| **Relative ERA / Relative OPS** | Multiple of that year's league standard deviation | Measuring relative degree of excellence |
| **Park-adjusted** | Adjusts for the effect of ballpark size, altitude and wind direction on results | MLB's Coors Field (high altitude) differs hugely from Oakland |

## Sample Size Considerations

### When Data Is "Valid"

| Sport | Sample requirement | Reason |
|------|---------|------|
| **Baseball (full season)** | 300+ at-bats to count as "valid season data" | Baseball has high randomness; small samples are easily masked by luck |
| **Basketball (full season)** | 500+ minutes played | Metrics such as defensive efficiency and three-point shooting require enough possessions |
| **Cross-period (midseason) evaluation** | Sample size must be clearly labeled ("within 50 at-bats" vs. "200 at-bats") | Similar but not the same: a .350 average in the first half (100 AB) ≠ a .350 over a full season (550 AB) |

### Regression to the Mean

- **Luck component**: A hitter bats .350 in the first half, but the league-average BABIP is .300. If his BABIP regresses, his year-end average will fall to .280-300.
- **Application when reporting**:
  - ❌ "He hit .350 in the first half and is destined to win the batting title."
  - ✅ "He hit .350 in the first half (based on 200 at-bats); the league-average batting average is .268. Based on historical samples, this level is usually hard to sustain over a full season; he is expected to regress slightly."

## Combining Advanced and Traditional Statistics

### Recommended Balanced Framework

1. **Use traditional statistics to say "what happened"**
   - "The player hit 45 home runs this year, a team record" (a fact, easy to understand)

2. **Use advanced statistics to explain "why" and "how he compares"**
   - "Behind the 45 home runs, his Exit Velocity is 92.3 mph, in the top 15% of the league; his average Launch Angle is 28 degrees, the optimal angle for hitting home runs."

3. **Use Era-Adjusted metrics to provide deeper context**
   - "Compared with the league average, his OPS+ is 142, meaning he is about 42% better than the league average. In modern MLB, that is superstar level."

4. **Acknowledge uncertainty and sample size**
   - "Based on the current 300 at-bats, his .320 average leads the league; but considering BABIP and sample size, he is projected to finish at .295-310."

## Database Selection and Cross-Checking

### Which Database to Trust and When

| Database | Strengths | Limits | Use |
|--------|------|------|------|
| **Official MLB.com / NBA.com** | Official and complete | Update delay (usually next day) | Final authority |
| **Baseball-Reference** | Complete era-adjusted metrics | Weighting methods are not transparent | Cross-era comparison |
| **FanGraphs** | Detailed advanced statistics and charts | Diverges from Baseball-Reference on metrics such as WAR | In-depth analysis |
| **Statcast (official MLB)** | Real-time physical data on the ball | Only covers modern games (from 2015) | Precise single-game analysis |
| **ESPN Stats+Info** | Integration and a news angle | Sometimes simplified and misleading | Quick lookups, but should be cross-verified |

### Red Flags: When to Doubt the Data

- A database's figures **clearly deviate from the other three mainstream sources** (e.g., Baseball-Reference's WAR differs from FanGraphs by 3 wins or more)
- Historical results are suddenly **corrected by more than 1%** (possibly a rule adjustment or calculation fix; find out the reason)
- **A single source claims an exclusive "latest" calculation** that other sources have not adopted (wait for confirmation)
- **Midseason era-adjusted values** (in an unfinished season, era-adjusted values fluctuate; wait until the season ends)
