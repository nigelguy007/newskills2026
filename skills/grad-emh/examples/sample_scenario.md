# Example: Event Study of a Semiconductor Company's Earnings Announcement

## Scenario

A quantitative researcher is evaluating a trading strategy: buy three trading days before a Taiwanese semiconductor company (such as MediaTek) announces its monthly revenue figures, and sell before the close on the announcement day. A backtest shows an average excess return of +1.8% over the past three years (holding for about three days each time). The researcher wants to know:

> "Has this strategy really found a market inefficiency? Or is it just a risk premium or a data-mining artifact?"

Announcement sample: 2022–2024, 36 MediaTek monthly revenue announcements in total, strategy win rate 72%, average excess return +1.8%, t-statistic 2.31 (p = 0.027).

---

## Analysis

### Step 1 — Identify the Information Set

Monthly revenue is **public information** (disclosed on MOPS immediately after the announcement), so this is a test of **semi-strong form** efficiency.

If the market is semi-strong efficient, the information in the monthly revenue announcement should be fully absorbed the instant it is released, and there should be no systematic positive drift beforehand.

---

### Step 2 — Clarify the Testable Proposition

| Form | Information set in this case | Proposition |
|------|-----------|------|
| Weak | Historical prices | Not applicable (no technical signals used) |
| **Semi-strong** | **Monthly revenue (public)** | **The three days before the announcement should show no significant positive excess return** |
| Strong | Insider information | If the strategy works, the possibility of insider information leakage must be ruled out |

If the statistically significant +1.8% is repeatable, it violates the null hypothesis of semi-strong efficiency.

---

### Step 3 — Run the Event Study

**Event window setup**

```
估計窗口：[-120, -21] 天（共 100 日，建立基準報酬模型）
事件窗口：[-3, 0] 天（公告前三日至公告日）
```

(Estimation window: [-120, -21] days (100 days in total, used to build the benchmark return model). Event window: [-3, 0] days (three days before the announcement through the announcement day).)

**Benchmark model**: market model (OLS)

$$R_{i,t} = \alpha_i + \beta_i R_{m,t} + \varepsilon_{i,t}$$

- $\beta_{\text{MEDIATEK}}$ ≈ 1.18 (estimation period, against TAIEX)
- $\alpha_i$ ≈ 0.0003 (daily frequency)

**Abnormal return (AR) calculation**

$$AR_{i,t} = R_{i,t} - (\hat{\alpha}_i + \hat{\beta}_i R_{m,t})$$

**Distribution of cumulative abnormal return (CAR[-3, 0]) (36 samples)**

| Statistic | Value |
|--------|------|
| Mean CAR | +1.82% |
| Standard deviation | 4.71% |
| t-statistic | 2.31 |
| p-value (two-tailed) | 0.027 |
| Win rate (CAR > 0) | 72% |

Significant at the 5% level, which on the surface violates semi-strong efficiency.

---

### Step 4 — Diagnose the Joint Hypothesis Problem

**Any test of efficiency is also a test of the asset pricing model.**

Before declaring the market "inefficient," the following alternative explanations must be ruled out:

| Alternative hypothesis | Assessment |
|---------|------|
| **Risk premium**: holding before the announcement is high-risk (index constituent effects, reduced liquidity) | Partly plausible, but a short three-day window can hardly explain +1.82% entirely through systematic risk |
| **Data mining** (p-hacking) | ⚠️ 36 samples, a single stock, post-hoc stock selection; after Bonferroni correction p > 0.05 |
| **Microstructure effects**: the bid-ask spread widens before the announcement, and the backtest does not deduct slippage | MediaTek is a large-cap stock with a spread of about 0.05–0.08%, not enough to eliminate 1.82% |
| **Information leakage** (a strong-form efficiency issue) | Taiwan has monthly revenue forecasting providers (CMoney), and the analyst consensus is itself public information |
| **Calendar clustering**: manufacturers usually stock up before month-end | May cause demand-side signals to leak out early, but this is publicly observable |

**Key weaknesses**: only 36 events, a single asset, and no out-of-sample validation. Grossman-Stiglitz warns: if abnormal profits attract arbitrageurs, the period during which the strategy works will itself shorten.

---

## Result

## EMH Assessment: MediaTek Pre-Announcement Monthly Revenue Trading Strategy

### Efficiency Form Tested
- Form: semi-strong
- Information set: Monthly revenue announcement (publicly disclosed on MOPS, around the 10th of each month)

### Evidence

| Test | Result | Supports Efficiency? |
|------|--------|---------------------|
| Event study CAR[-3,0] | +1.82%, t=2.31, p=0.027 | No (apparent violation) |
| Bonferroni correction (multiple tests on a single asset) | p ≈ 0.08–0.12 | Ambiguous |
| Out-of-sample validation (2025) | Not performed | Ambiguous |
| Excess return after adjusting for microstructure costs | About +1.7% (after slippage) | No (still significant) |
| Alternative risk model (Fama-French 3F) | Not tested | Ambiguous |

### Known Anomalies in This Context
- **Post-earnings-announcement drift (PEAD)**: a long-standing challenge to semi-strong efficiency; the monthly revenue version works through a similar mechanism
- **Taiwan stock monthly revenue effect**: the academic literature (e.g., Chen et al., 2013) documents that the Taiwan market does show a pre-announcement monthly revenue anomaly, but its significance has declined in recent years
- **Small-sample false discovery**: 36 events is far below what a robust conclusion requires (≥ 100 recommended)

### Conclusion

- **Current conclusion**: Statistically significant, but the sample is too small and has not passed out-of-sample validation, so a data-mining artifact cannot be ruled out. Until the following three points are confirmed, it should not be treated as a tradable inefficiency:
  1. Extend to a longer period (2010–2024) or to multiple semiconductor stocks to increase statistical power
  2. The excess return remains significant after controlling for Fama-French risk factors
  3. The strategy's out-of-sample performance (after 2025) does not decay significantly

- **Joint hypothesis warning**: The +1.82% may reflect a misspecified market model (unstable $\beta$) rather than true inefficiency. If a pricing model other than CAPM is used, the conclusion may change.

- **Practical recommendation**: If the strategy continues to attract capital, the Grossman-Stiglitz mechanism predicts that arbitrage competition will eliminate the excess return, so the anomaly itself is unstable.
