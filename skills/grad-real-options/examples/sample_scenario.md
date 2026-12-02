# Example: SolarVenture Taiwan Offshore Wind Investment Deferral Decision

## Scenario

SolarVenture is a mid-sized Taiwanese renewable energy developer evaluating whether to enter the Taiwan offshore wind market immediately. The project must be decided before the end of 2026:

- **Invest now**: Sign a 25-year site lease, commit NT$4.2B in development costs, and secure 200MW of capacity
- **Wait 2 years**: Observe the government's 2027 feed-in tariff (FIT) announcement before deciding

The CFO asks: "The DCF shows an NPV of -NT$180M, but the strategy team says we can't walk away from this project. What's going wrong?"

**Known information:**
- Current project PV (present value of cash flows): NT$4,020M
- Development investment cost: NT$4,200M
- Static NPV: -NT$180M
- Market observation period: 2 years (waiting for the FIT announcement)
- Risk-free rate: 1.5% (10-year government bond)
- Estimated volatility: 28% (based on listed Taiwan offshore wind peers + electricity market scenario analysis)

---

## Analysis

### Step 1 — Identify the Embedded Options

| Option type | Description | Trigger condition |
|-----------|------|---------|
| **Defer** | Wait for the FIT rate to be confirmed before deciding whether to enter | 2027 Energy Administration announcement |
| Abandon | If the FIT is unfavorable, abandon the investment and recover part of the site deposit | FIT < break-even rate |

The core option is the **Option to Defer**: after 2 years, if market conditions are favorable, SolarVenture can choose to exercise the investment; if they are unfavorable, it can let the option expire, with losses limited to the site reservation deposit of NT$50M.

### Step 2 — Map the Option Parameters

| Parameter | Financial option equivalent | Value in this case | Notes |
|------|------------|---------|------|
| Underlying (S) | Current stock price | NT$4,020M | Present value of project cash flows |
| Exercise price (K) | Strike price | NT$4,200M | Full development investment cost |
| Time (T) | Expiration date | 2 years | Decision window while waiting for the FIT announcement |
| Volatility (σ) | Underlying asset volatility | 28% | Offshore wind peers + electricity market scenarios |
| Risk-free rate (r) | Risk-free rate | 1.5% | 10-year government bond yield |

**Static NPV:**
```
Static NPV = S - K = 4,020 - 4,200 = -NT$180M
```

### Step 3 — Valuing the Deferral Option (Black-Scholes Analogy)

Calculate d₁ and d₂:

```
d₁ = [ln(S/K) + (r + σ²/2)·T] / (σ·√T)
   = [ln(4020/4200) + (0.015 + 0.0392)·2] / (0.28·√2)
   = [-0.0444 + 0.1084] / 0.3960
   = 0.064 / 0.3960
   ≈ 0.162

d₂ = d₁ - σ·√T
   = 0.162 - 0.396
   = -0.234
```

Look up the standard normal cumulative distribution:
```
N(d₁) = N(0.162) ≈ 0.564
N(d₂) = N(-0.234) ≈ 0.407
```

Black-Scholes call option value:
```
C = S·N(d₁) - K·e^(-rT)·N(d₂)
  = 4020 × 0.564 - 4200 × e^(-0.03) × 0.407
  = 2267.3 - 4200 × 0.9704 × 0.407
  = 2267.3 - 1659.5
  ≈ NT$608M
```

### Step 4 — Calculate the Expanded NPV

```
Expanded NPV = Static NPV + Option Value
             = -180 + 608
             = +NT$428M
```

---

## Result

## Real Options Analysis: SolarVenture Offshore Wind Investment

### Static NPV
- NPV = **-NT$180M** (traditional DCF, invest immediately, reject)

### Embedded Options Identified
| Option | Type | Value drivers |
|--------|------|-------------|
| Wait for FIT announcement | Defer | 2027 tariff uncertainty (σ=28%) |
| Abandon reserved site | Abandon | Protection if the market is poor after the FIT announcement |

### Option Valuation
| Parameter | Value |
|------|------|
| Underlying (S) | NT$4,020M |
| Exercise price (K) | NT$4,200M |
| Volatility (σ) | 28% |
| Time (T) | 2 years |
| d₁ / d₂ | 0.162 / -0.234 |
| **Deferral option value** | **NT$608M** |

### Expanded NPV
- Static NPV + Option Value = **-180 + 608 = +NT$428M**
- **Decision: Preserve the option**

### Management Implications

1. **Don't sign the long-term lease now**: Committing NT$4,200M immediately destroys NT$608M of option value
2. **Pay the cost of holding the option**: The NT$50M site reservation deposit is a reasonable price for buying 2 years of information
3. **Monitor the trigger condition**: If the FIT exceeds NT$5.8/kWh (the break-even rate), exercise the option immediately in 2027
4. **Watch for option interactions**: Once the deferral option is exercised and the project proceeds, the value of the abandon option declines as construction progresses

> **Answer to the CFO's question**: The DCF result of -NT$180M is correct — for an "immediate and irreversible investment." But that figure ignores NT$608M of managerial flexibility value. The Expanded NPV is +NT$428M. The strategy team's intuition is right, but an options framework is needed to quantify it.
