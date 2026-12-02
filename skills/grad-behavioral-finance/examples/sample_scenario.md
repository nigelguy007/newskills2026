# Example: Disposition Effect Diagnosis for a Taiwan Semiconductor Fund Manager

## Scenario

In Q3 2024, at a performance review meeting for a Taiwan tech equity fund, fund manager Jason Chen faced the following situation:

- **Winner (realized)**: MediaTek (2454), bought in 2024/03, held for 6 months, sold in 2024/09 for a +38% gain
- **Loser (still held)**: Hon Hai (2317), bought in 2024/01, currently showing an unrealized loss of -22%, held for 9 months
- **Benchmark performance**: The Taiwan tech ETF (0052) returned +14% over the same period

Jason's explanation: "Hon Hai is only temporarily affected by the EV theme. The fundamentals haven't changed. I'll sell once it gets back to my cost price."

The investment committee has asked for a behavioral finance diagnosis of Jason's decision-making process.

---

## Analysis

### Step 1 — Identify the Behavioral Anomaly

Observed pattern:
- Average holding period for winners is **6 months**; for losers it is **9+ months** (and still being held)
- The stated reason for holding the loser is "get back to cost price", which is a classic **reference-point anchoring**
- In the same market environment, gains are realized selectively while realizing losses is avoided

This matches the **Disposition Effect** as defined by Shefrin & Statman (1985): selling winners too early and losers too late.

---

### Step 2 — Bias Diagnosis

| Bias | Specific Evidence | Severity |
|------|-------------------|----------|
| **Loss Aversion** | Refuses to realize the -22% paper loss; "cost price" has become a psychological floor rather than a fundamentals-based judgment | High |
| **Anchoring** | Uses the purchase cost (Hon Hai average price of about NT$115) as the selling reference point instead of a forward-looking valuation | High |
| **Mental Accounting** | Tracks "realized" and "unrealized" gains and losses separately, treating unrealized losses with a "paper losses don't count" mindset | Medium |
| **Overconfidence** | Is overly certain that the "EV theme is only a temporary effect" and ignores signals that the market has already repriced | Medium |

**Kahneman-Tversky Prospect Theory Explanation**:

Jason is currently in the loss domain (Hon Hai is down -22% on paper). In prospect theory, the value function is **convex** in the loss domain (risk-seeking), so he tends to "gamble to break even" rather than accept the loss. Conversely, MediaTek was in the gain domain, where the value function is concave (risk-averse), which pushed him to lock in profits early.

```
Value function sketch:

  Gain
   ↑     ← convex (loss domain): chooses to hold and gamble on breaking even
   |  /
---+------→ Gain/Loss (cost as origin)
  |/
  | ← concave (gain domain): chooses to close out early
```

---

### Step 3 — Limits to Arbitrage Assessment

Even though the investment committee has identified the bias, full correction is still constrained by:

1. **Organizational pressure**: Realizing the Hon Hai loss would show up explicitly in the quarterly report, which would hurt Jason's career (an agency problem that amplifies loss aversion)
2. **Model risk**: Hon Hai's true valuation is still disputed (the EV business contribution is hard to quantify), so a "rational" selling price cannot be determined
3. **Market liquidity**: Hon Hai makes up about 8% of the fund, and a large liquidation could move the market price

---

### Step 4 — Debiasing Strategies

**Immediate recommendations:**
1. **Reframe the question**: Ask Jason, "If you didn't own Hon Hai today, would you buy it at the current price?" This forces a break in the cost-basis link that drives anchoring bias
2. **Set a stop-loss rule**: For any holding with an unrealized loss beyond **-15%**, the portfolio rules require a re-evaluation with documented rationale within 20 trading days, and a loss beyond **-25%** triggers a mandatory review

**Process improvements:**
| Improvement Item | Current State | Target |
|------------------|---------------|--------|
| Performance evaluation benchmark | Returns measured against cost | Measure excess return versus 0052 over the holding period |
| Holding review frequency | No regular mandatory review | Mandatory quarterly review of each position: "If held from today, is expected return still better than the index?" |
| Sell trigger conditions | Subjective judgment | Add a quantitative trigger (a downward revision of the fundamental target price by >10% triggers a sell discussion) |

---

## Result

```markdown
## Behavioral Finance Analysis: Jason Chen Hon Hai Position Decision Diagnosis

### Observed Anomaly
- Holding period for the loser (Hon Hai -22%, 9M) is significantly longer than for the winner (MediaTek +38%, 6M)
- The reasoning for holding is highly asymmetric with the reasoning for buying: the purchase was based on fundamentals, but the reason for continuing to hold is "wait to break even"

### Bias Diagnosis
| Bias | Evidence | Severity |
|------|----------|----------|
| Loss Aversion | Treats "cost price" as a psychological threshold and avoids realizing the -22% loss | High |
| Anchoring | Purchase cost of ~NT$115 is the only selling reference point | High |
| Mental Accounting | Unrealized losses are treated as "not yet happened" | Medium |
| Overconfidence | The judgment that the EV impact is "temporary" lacks testing against an opposing hypothesis | Medium |

### Limits to Arbitrage
- Career incentives reinforce loss aversion: realizing a loss directly and negatively affects the fund manager's personal performance
- The dispute over Hon Hai's EV valuation makes the "rationally correct selling price" hard to determine, so it is difficult to mount a strong rebuttal to Jason

### Recommendations
1. **Immediate**: Replace "has it reached cost price?" with "would I buy Hon Hai today?" as the position evaluation framework
2. **Process**: Establish a tiered -15%/-25% mandatory review mechanism to remove the discretionary room that loss aversion exploits
3. **Performance measurement**: Switch to excess return relative to the index (Alpha) to eliminate the mental accounting effect of a cost-based benchmark
```

> **Note**: This diagnosis cannot determine the "correct" time to hold or sell Hon Hai. Behavioral finance identifies biases in the decision process, not future stock prices. Even after correcting the biases, Hon Hai may still rebound; the goal itself is to improve decision quality.
