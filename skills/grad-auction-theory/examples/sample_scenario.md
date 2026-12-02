# Example: Taiwan 5G mmWave Spectrum Auction Format Selection

## Scenario

The NCC (National Communications Commission, 國家通訊傳播委員會) is planning to open the 26 GHz millimeter-wave band (four 400 MHz blocks in total) to bidding by telecom operators. The bidders are Chunghwa Telecom (中華電信), Taiwan Mobile (台灣大哥大), Far EasTone (遠傳電信), and Taiwan Star Telecom (台灣之星), four in total.

Policy staff have proposed two options:

- **Option A**: First-price sealed-bid auction (all bidders submit bids simultaneously; the highest bidder wins and pays their own bid)
- **Option B**: Simultaneous multi-round ascending auction (SMRA, Simultaneous Multi-Round Ascending, similar to an English auction)

Each operator's spectrum valuation comes mainly from its own user base and 5G network build-out plan. Valuations are largely private, but they are also affected by shared market-growth assumptions. Preliminary surveys show that the valuation distributions are asymmetric: Chunghwa Telecom has the deepest capital and a clearly higher valuation than the other three.

The NCC has asked the analyst to assess: **which auction format is better for the government (the seller)?**

---

## Analysis

### Step 1 — Identify the valuation model

Millimeter-wave spectrum valuations contain both a private component (each operator's own user scale and ARPU) and a common component (expectations for overall 5G market growth). Strictly speaking, this is a case of **affiliated values**, but the private component dominates, so it can be approximated as IPV (independent private values).

Key observation: **the bidders are asymmetric**. This directly violates the symmetry assumption of the RET (Revenue Equivalence Theorem).

| Operator | Estimated valuation per block (NT$100 million) | Capital strength |
|------|------------------------|---------|
| Chunghwa Telecom | 28–35 | High |
| Taiwan Mobile | 18–24 | Medium |
| Far EasTone | 17–22 | Medium |
| Taiwan Star | 9–13 | Low |

The valuation distributions do not come from the same source (non-i.i.d.), so one of the core assumptions of the RET is already broken.

---

### Step 2 — Equilibrium bidding strategy under each format

**First-price sealed-bid (FPSB)**

When a weak-type bidder (Taiwan Star) faces a strong-type bidder (Chunghwa Telecom), the equilibrium strategy calls for a larger degree of bid shading. According to the asymmetric-auction literature (Maskin & Riley 2000), a weak-type bidder in an FPSB auction will sometimes bid a *higher* proportion of its value than a strong-type bidder in order to win, which leads to inefficient allocation (the weak bidder unexpectedly wins).

Strong-type bidder's equilibrium bid: b_H(v) ≈ v − [1−F_L(v)] / [f_L(v)] · (shading term)

Illustrative calculation (Chunghwa Telecom, valuation v = 3,000 million NT$, i.e. NT$3.0 billion):
- Suppose the competitors' valuations ~ Uniform[10, 25]
- b_H ≈ 30 − (25−30)/(1/15) ← boundary valuation, so shading is relatively small
- Numerical estimate: b_H ≈ 26–28 (NT$100 million)

Weak-type bidder (Taiwan Star, valuation v = 11 in NT$100 million):
- To win, it bids b_L ≈ 10.5–11 (NT$100 million), with almost no shading

**English ascending auction (SMRA / English-style)**

The dominant strategy is to keep bidding until the valuation is exhausted (truth-telling holds approximately). Chunghwa Telecom does not need to guess competitors' bids and simply expresses its true valuation. When the weak-type bidder drops out, the winner pays a price slightly above the second-highest valuation.

---

### Step 3 — Apply the RET and identify the source of deviation

**Does the RET hold?**

| Assumption | Holds? | Explanation |
|------|--------|------|
| Risk neutrality | Acceptable | Telecom operators are corporations, so approximately risk-neutral |
| IPV | Partially holds | There is a common component, but private values dominate |
| Symmetric bidders | **No** | Chunghwa Telecom's valuation distribution is clearly higher |
| Mutual independence | Partially holds | Valuations are affected by shared market assumptions |

**Conclusion: the RET does not hold, so the auction format affects government revenue.**

Effects of asymmetry:
- Under FPSB, the strong-type bidder shades its bid more (since suppressing the weak-type competitors is already more than enough)
- Under an English auction, the strong-type bidder is forced to bid until it exceeds the second-highest valuation → the government receives higher revenue
- Maskin-Riley (2000) theorem: when the buyer with the stochastically higher (strong-type) valuation faces weaker rivals, FPSB is worse for the seller than an English auction

In addition, in the affiliated-values setting, the **Milgrom-Weber Linkage Principle** says that open bidding (English) reveals more information → the winner's curse is weakened → operators dare to bid higher → government revenue is higher.

---

### Step 4 — Optimal reserve price design

Under the IPV approximation, the optimal reserve price formula is:

```
r* = v₀ + [1 − F(r*)] / f(r*)
```

Assume the competing operators' valuations ~ Uniform[10, 25] (using Taiwan Mobile, Far EasTone and Taiwan Star as the population):
- F(r) = (r − 10) / 15, f(r) = 1/15
- r* = v₀ + [1 − (r*−10)/15] / (1/15)
- Let v₀ = 10 (the seller's minimum acceptable value)
- r* = 10 + 15 · [1 − (r*−10)/15]
- r* = 10 + 15 − (r*−10) = 25 − r* + 10
- 2r* = 35 → **r* ≈ 17.5 (NT$100 million) / block**

Setting the reserve price at 17.5 (NT$100 million) excludes Taiwan Star (valuation 9–13) and focuses competition on the three mid-to-high-valuation operators, which is expected to raise government revenue.

---

## Result

## Auction Analysis: Evaluation of Auction Formats for the NCC 26 GHz mmWave Spectrum Auction

### Value Model
- **Type**: Approximately IPV, with a mild affiliated component
- **Distribution**: Chunghwa Telecom ~ Uniform[28, 35]; Taiwan Mobile / Far EasTone ~ Uniform[17, 24]; Taiwan Star ~ Uniform[9, 13] (NT$100 million per block)
- **Number of bidders**: 4
- **Risk attitude**: Corporate operators, approximately risk-neutral

### Format Comparison

| Format              | Equilibrium Strategy                       | Expected Revenue (estimate) | Notes                        |
|--------------------|--------------------------------------------|--------------------------|------------------------------|
| English (ascending) | Keep bidding until valuation is exhausted; truth-telling | **~25–27 (NT$100 million) per block** | Linkage Principle at work |
| Dutch (descending)  | Strategically equivalent to FPSB; weak bidders drop out earlier | ~22–24 (NT$100 million) per block | Rarely used for spectrum auctions in practice |
| First-price sealed  | Bid shading; strong bidder shades heavily | ~21–23 (NT$100 million) per block | Asymmetric setup is unfavorable to the government |
| Second-price sealed | Truthful bidding is the dominant strategy | ~24–26 (NT$100 million) per block | Exposure problem must be handled with multiple blocks |

### Revenue Equivalence Assessment
- **RET holds?** **No**
- **Violation source**: Asymmetric bidder valuation distributions (asymmetric bidders) + mild affiliated values
- **Ranking**: English (SMRA) > Second-price > Dutch ≈ First-price
  - Reason: In an asymmetric setup, the strong-type bidder shades its bid heavily under FPSB; the English auction suppresses this effect through open bidding, and the Linkage Principle pushes revenue up further

### Optimal Reserve Price
- **r*** = 17.5 (NT$100 million) / block
- **Derivation**: IPV Uniform[10,25] approximation; formula r* = v₀ + [1−F(r*)]/f(r*) → r* = 17.5 (NT$100 million), which excludes Taiwan Star and raises competitive intensity

### Recommendation

**Adopt SMRA (simultaneous multi-round ascending auction) with a reserve price of NT$1.75 billion (17.5 in NT$100 million) per block.**

1. **Format choice**: SMRA is the most favorable to the seller when bidders are asymmetric. It forces Chunghwa Telecom to reveal its true valuation in open bidding, avoiding the excessive bid shading it would apply in a sealed-bid auction
2. **Reserve price**: A reserve of 17.5 (NT$100 million) excludes the low-valuation operator while not over-restricting market competition (the three remaining operators still have an incentive to compete)
3. **Caveats**: Multi-block SMRA has an exposure problem. If operators have complementary demand across several blocks, consider adding package bidding or switching to a CCA (Combinatorial Clock Auction). In this case the four blocks are relatively homogeneous, so the exposure problem is comparatively minor

---

Skipped: I did not re-derive the numbers. Two source quirks carried over: the illustrative FPSB line uses "v = 30 億" and I rendered it as NT$3.0 billion plus unit-mixed text, and the Maskin-Riley sentence is paraphrased slightly for clarity. Check both against the original.
