# Parameter Fitting for Viral Spread Models

Estimating β (transmission rate) and γ (recovery rate) is the most fragile step in any SIR/SIS/SEIR model. Below are three practical methods, plus a complete workflow for estimating parameters from early data.

---

## Core Formula Recap

The relationship between R0 and the parameters in the SIR model:

```
R0 = β / γ

β = the probability per unit time that one infected person transmits to one susceptible person
γ = the rate per unit time at which an infected person "recovers" (stops sharing)
```

Average infectious period (the content's "sharing lifespan"):

```
D = 1 / γ
```

If you know the typical sharing lifespan, you get γ directly; what remains is estimating β.

---

## Method A: Linear Regression on the Exponential Growth Phase (Most Practical)

When I is small (I << N), the SIR infection equation is approximately:

```
dI/dt ≈ (β - γ) · I
```

This is pure exponential growth. Taking the log of both sides:

```
ln(I(t)) ≈ ln(I₀) + r · t

where r = β - γ (early growth rate)
```

**Steps:**

1. Take the first T_early time points (the period when infected < 10% of N)
2. Run a linear regression of `ln(cumulative shares)` on t
3. The slope is `r = β - γ`
4. Solve for β using an independently estimated γ

**Python example:**

```python
import numpy as np

# Early share counts (per hour): hours 1-8
t = np.array([1, 2, 3, 4, 5, 6, 7, 8])
I = np.array([10, 18, 31, 52, 90, 155, 268, 455])

log_I = np.log(I)
coeffs = np.polyfit(t, log_I, deg=1)
r = coeffs[0]          # early growth rate
I0_est = np.exp(coeffs[1])

print(f"r = {r:.4f}")  # β - γ
print(f"I0 ≈ {I0_est:.1f}")
```

**Example values:**
- Input: the data above
- Output: r ≈ 0.543
- Assuming γ = 0.2 (average sharing lifespan of 5 hours), β ≈ 0.743
- R0 = 0.743 / 0.2 ≈ **3.7**

**When it applies:** at least 5 early data points, and R0 > 1 (a clear growth trend).

---

## Method B: Least-Squares ODE Fitting (Full Data)

When you have the entire spread curve (from the start through the peak and even the decline), fit the ODE directly with numerical optimization.

**Objective function:**

```
minimize Σ (I_observed(t) - I_model(t; β, γ))²
over (β, γ)
```

**Complete Python example:**

```python
import numpy as np
from scipy.integrate import odeint
from scipy.optimize import minimize

# Observed data (time points, number of active sharers)
t_obs = np.array([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12])
I_obs = np.array([10, 18, 32, 55, 88, 130, 170, 195, 190, 165, 130, 90, 55])
N = 10000

def sir_model(y, t, beta, gamma, N):
    S, I, R = y
    dS = -beta * S * I / N
    dI = beta * S * I / N - gamma * I
    dR = gamma * I
    return [dS, dI, dR]

def objective(params):
    beta, gamma = params
    if beta <= 0 or gamma <= 0:
        return 1e10
    y0 = [N - I_obs[0], I_obs[0], 0]
    sol = odeint(sir_model, y0, t_obs, args=(beta, gamma, N))
    I_model = sol[:, 1]
    return np.sum((I_model - I_obs) ** 2)

# Initial guess: use the result from Method A
result = minimize(objective, x0=[0.5, 0.2],
                  method='Nelder-Mead',
                  options={'xatol': 1e-6, 'fatol': 1e-6})

beta_fit, gamma_fit = result.x
R0_fit = beta_fit / gamma_fit

print(f"β = {beta_fit:.4f}")
print(f"γ = {gamma_fit:.4f}")
print(f"R0 = {R0_fit:.2f}")
```

**Notes:**
- The initial guess affects convergence. Run Method A first to get an initial value for β
- If the magnitudes of I vary widely, use `np.sum((np.log(I_model+1) - np.log(I_obs+1))**2)` as the objective function

---

## Method C: Set Directly from Prior Knowledge (When No Data Exists)

When you have no spread data on hand, set the parameters from historical benchmarks.

### Estimating γ (Sharing Lifespan)

| Content type | Typical sharing lifespan | γ (per hour) |
|---------|------------|------------|
| Twitter/X trending topic | 2-6 hours | 0.17 - 0.50 |
| Instagram Reel | 12-24 hours | 0.04 - 0.08 |
| YouTube video (trending period) | 2-5 days | 0.008 - 0.021 |
| LinkedIn post | 3-7 days | 0.006 - 0.014 |
| News event (social discussion) | 1-3 days | 0.014 - 0.042 |

Once γ is chosen, D = 1/γ is the model's "average active sharing duration."

### Estimating β (Transmission Rate)

β is hard to observe directly, so it is usually backed out from an assumed R0:

```
β = R0 × γ
```

Typical R0 ranges (social content):

| Scenario | R0 | Notes |
|------|----|------|
| Ordinary post, organic spread | 0.5 - 0.9 | Usually does not break out |
| Content with an established audience | 1.0 - 1.5 | Slow growth |
| Strong KOL (key opinion leader) boost + current events | 2.0 - 4.0 | Typical viral spread |
| Extreme event / meme | 5.0 - 10.0 | Rare, short-lived burst |

**Workflow:**

```
1. Identify the content type → look up γ in the table
2. Assess the R0 scenario → compute β = R0 × γ
3. Plug into the SIR model for scenario simulation (worst/base/best case)
```

---

## Choosing a Method

```
Do you have early data (the first 5-10 time points) and R0 > 1?
  → Method A (fast, suited to real-time forecasting)

Do you have the full curve (including the peak or decline)?
  → Method B (most accurate, for post-hoc analysis)

No data on hand, doing planning or scenario analysis?
  → Method C (prior assumptions; a sensitivity analysis is mandatory)
```

---

## Sensitivity Analysis (Mandatory)

Small changes in R0 have a nonlinear effect on the final number infected, so **always run multiple scenarios when parameters are uncertain**.

```python
import numpy as np

def final_size_approx(R0):
    """
    Approximate solution for the final infected fraction in the SIR model
    (numerical solution of the transcendental equation)
    z = 1 - exp(-R0 * z)
    """
    z = 0.5  # initial guess
    for _ in range(1000):
        z_new = 1 - np.exp(-R0 * z)
        if abs(z_new - z) < 1e-10:
            break
        z = z_new
    return z

scenarios = [
    ("保守", 0.8),
    ("基準", 1.5),
    ("樂觀", 2.5),
    ("爆發", 4.0),
]

print(f"{'情境':8} {'R0':6} {'最終感染比例':12}")
print("-" * 30)
for name, R0 in scenarios:
    if R0 > 1:
        z = final_size_approx(R0)
    else:
        z = 0.0  # below the threshold, tends to zero
    print(f"{name:8} {R0:6.1f} {z*100:10.1f}%")
```

**Output:**

```
情境     R0     最終感染比例
------------------------------
保守      0.8          0.0%
基準      1.5         58.3%
樂觀      2.5         89.2%
爆發      4.0         98.1%
```

(Scenario labels: 保守 = Conservative, 基準 = Base, 樂觀 = Optimistic, 爆發 = Outbreak; 情境 = Scenario, 最終感染比例 = Final infected fraction.)

This table shows what the IRON LAW means in practice: going from R0 = 0.8 to 1.5 is the dividing line between "no outbreak" and "58% coverage." The relationship is not linear.

---

## Common Pitfalls

**Confusing cumulative with active sharers**

In Method A, I(t) must be the **active sharers** (those currently spreading), not the cumulative share count. If you only have cumulative data:

```
I(t) ≈ cumulative(t) - cumulative(t - D)

where D = 1/γ (rounded to an integer for the sharing lifespan)
```

**Don't use Method B when data is scarce**

With fewer than 5 data points, ODE fitting will overfit. β and γ can each be very large or very small, and as long as R0 is the same, the fitting error is nearly identical. In that case Method A or C is more robust.

**Platform algorithm acceleration**

β is essentially the "exposure → share" conversion rate. If the platform's recommendation algorithm pushes the content heavily after t=3, β may differ between the early and late phases. If you see growth suddenly accelerate, consider a **piecewise β** (β₁ for t < t_boost, β₂ afterward).

**Keep time units consistent**

If γ is defined "per day," β must also be "per day." Mixing hours and days is the most common calculation error. Use hours consistently for social content, or days for slower-spreading content.
