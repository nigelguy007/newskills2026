# Oligopoly Models: Cournot, Bertrand, Stackelberg

The core question in oligopoly analysis is: **how do firms make decisions in an interdependent environment?** The three models give different answers because they make different assumptions about the "competitive variable."

---

## Model Selection Guide

| Situation | Applicable model |
|------|---------|
| Firms choose **quantity** simultaneously, homogeneous product | Cournot |
| Firms choose **price** simultaneously, homogeneous product | Bertrand |
| Firms choose **price** simultaneously, differentiated product | Differentiated Bertrand |
| One firm moves first, the others follow | Stackelberg |
| Firms interact repeatedly and may collude tacitly | Repeated game (see below) |

When choosing a model, first ask: "What decision variable do the firms actually control?" Airlines control flight schedules (capacity ≈ quantity) → Cournot; retailers control sticker prices → Bertrand.

---

## Cournot Model (Quantity Competition)

### Core Assumptions

- Two (or more) firms choose quantities $q_1, q_2$ **simultaneously**
- The product is **homogeneous**, and the market has an inverse demand function $P = a - b(q_1 + q_2)$
- Each firm treats its rival's output as **given** (the Cournot conjecture, conjecture = 0)

### Deriving the Two-Firm Equilibrium

**Notation**

| Symbol | Meaning |
|------|------|
| $a$ | Intercept (maximum willingness to pay) |
| $b$ | Demand slope (positive value) |
| $c$ | Marginal cost (identical for both firms, simplified version) |
| $q_1, q_2$ | Output of firm 1 and firm 2 |

**Firm 1's profit**

$$\pi_1 = P \cdot q_1 - c \cdot q_1 = [a - b(q_1 + q_2) - c] q_1$$

**First-order condition with respect to $q_1$**

$$\frac{\partial \pi_1}{\partial q_1} = a - 2bq_1 - bq_2 - c = 0$$

**Firm 1's reaction function (Best Response Function)**

$$q_1^* = \frac{a - c}{2b} - \frac{q_2}{2}$$

By symmetry, for firm 2:

$$q_2^* = \frac{a - c}{2b} - \frac{q_1}{2}$$

**Solving simultaneously for the Nash equilibrium**

$$q_1^* = q_2^* = \frac{a - c}{3b}$$

**Equilibrium total output, price, and profit**

$$Q^* = \frac{2(a-c)}{3b}, \quad P^* = \frac{a + 2c}{3}, \quad \pi_i^* = \frac{(a-c)^2}{9b}$$

### Numerical Example

Market demand: $P = 100 - Q$ (i.e., $a=100, b=1$), and both firms have marginal cost $c = 10$

$$q_1^* = q_2^* = \frac{100 - 10}{3 \times 1} = 30$$

$$Q^* = 60, \quad P^* = 100 - 60 = 40$$

$$\pi_i^* = (40 - 10) \times 30 = 900$$

**Benchmark comparison**

| Scenario | Total output | Market price | Profit (each firm) |
|------|--------|----------|--------------|
| Perfect competition ($P=MC$) | 90 | 10 | 0 |
| **Cournot equilibrium** | **60** | **40** | **900** |
| Cartel (joint monopoly) | 45 | 55 | 1012.5 |
| Monopoly | 45 | 55 | 2025 |

The Cournot equilibrium lies between perfect competition and monopoly. As the number of firms $n$ increases, the Cournot equilibrium approaches perfect competition.

### General Formula for N Firms

$$q_i^* = \frac{a - c}{(n+1)b}, \quad P^* = \frac{a + nc}{n+1}$$

As $n \to \infty$: $P^* \to c$ (perfect competition)

---

## Bertrand Model (Price Competition)

### Core Assumptions

- Two firms set prices **simultaneously**
- The product is **homogeneous**, and consumers all buy from the lowest-priced seller
- Firms can supply unlimited quantities (no capacity constraints)

### The Bertrand Paradox

Under these assumptions, the equilibrium is $P_1 = P_2 = c$ (marginal cost).

**Why?**
- If $P_1 > P_2 > c$: firm 1 loses all its customers and has an incentive to cut its price to just below $P_2$
- If $P_1 = P_2 > c$: firm 1 has an incentive to cut its price by a cent and capture the entire market
- The only point from which neither firm wants to deviate: $P = c$

**The paradox**: two firms alone produce the "perfect competition" outcome. This almost never happens in reality, because the assumptions are too strong.

### Resolving the Bertrand Paradox

When any one of the following conditions holds, the Bertrand equilibrium is **no longer** $P = c$:

| Resolving condition | Mechanism | Real-world example |
|---------|------|---------|
| **Capacity constraints** | The low-price firm cannot supply the whole market | Airline seats are limited |
| **Product differentiation** | Consumers have brand preferences and do not compare on price alone | Restaurant chains |
| **Switching costs** | Consumers will not change suppliers for a tiny price difference | Bank accounts |
| **Repeated game** | Undercutting pays today, but provokes rival retaliation | Long-term market relationships |

### Differentiated Bertrand Model

With product differentiation, firm 1's demand is:

$$q_1 = a - \alpha P_1 + \beta P_2 \quad (\alpha > \beta > 0)$$

Firm 1's reaction function (in price, not quantity):

$$P_1^* = \frac{a + \alpha c}{2\alpha} + \frac{\beta}{2\alpha} P_2$$

Note: the **price reaction function slopes upward** (strategic complements): if the rival raises its price, I raise mine too. By contrast, the Cournot reaction function slopes downward (strategic substitutes).

---

## Stackelberg Model (Sequential Moves)

### Core Assumptions

- Firm 1 (the leader) chooses its quantity **first**
- Firm 2 (the follower) chooses **afterward**, having **observed** firm 1's choice
- Solved by backward induction

### Solution Procedure

**Step 1: The follower's reaction function** (same as in Cournot)

$$q_2^* = \frac{a - c}{2b} - \frac{q_1}{2}$$

**Step 2: The leader substitutes the follower's reaction into its own profit**

$$\pi_1 = \left[a - b\left(q_1 + q_2^*(q_1)\right) - c\right] q_1$$

Substituting $q_2^* = \frac{a-c}{2b} - \frac{q_1}{2}$:

$$\pi_1 = \left[\frac{a-c}{2} - \frac{b q_1}{2}\right] q_1$$

**Step 3: Maximize with respect to $q_1$**

$$\frac{\partial \pi_1}{\partial q_1} = \frac{a-c}{2} - b q_1 = 0 \implies q_1^* = \frac{a-c}{2b}$$

$$q_2^* = \frac{a-c}{4b}$$

### Numerical Example (continuing the previous example)

$P = 100 - Q, c = 10$

$$q_1^* = \frac{90}{2} = 45, \quad q_2^* = \frac{90}{4} = 22.5$$

$$Q^* = 67.5, \quad P^* = 32.5$$

$$\pi_1 = (32.5 - 10) \times 45 = 1012.5$$
$$\pi_2 = (32.5 - 10) \times 22.5 = 506.25$$

**Comparison of the three models (same demand function)**

| Model | $q_1$ | $q_2$ | $Q$ | $P$ | $\pi_1$ | $\pi_2$ |
|------|-------|-------|-----|-----|---------|---------|
| Cournot | 30 | 30 | 60 | 40 | 900 | 900 |
| Stackelberg | 45 | 22.5 | 67.5 | 32.5 | 1012.5 | 506.25 |
| Cartel | 22.5 | 22.5 | 45 | 55 | 1012.5 | 1012.5 |

**First-mover advantage**: the Stackelberg leader earns **112.5 more** than in the Cournot equilibrium; the follower earns **393.75 less** than in the Cournot equilibrium. The first-mover advantage comes from a "commitment effect": by choosing an observable output level, the leader forces the follower to cut back.

---

## Collusion and Repeated Games

### Why Firms Have an Incentive to Collude

In the example above, cartel profit (1012.5 each) > Cournot profit (900 each). If the firms can sustain "22.5 each," both benefit.

### The Dilemma in a One-Shot Game

But in a one-shot game, a collusive agreement is not self-enforcing:

- If the rival holds at 22.5, I secretly raise output to the best response against 22.5, $q_1^* = \frac{a-c}{2b} - \frac{22.5}{2} = 45 - 11.25 = 33.75$
- Deviation profit = $(100 - 10 - 33.75 - 22.5) \times 33.75 = 33.75 \times 33.75 = 1139.06 > 1012.5$

**Firms have an incentive to deviate** → collusion collapses → back to Cournot.

### The "Tit-for-Tat" Equilibrium in Repeated Games

When firms interact repeatedly, they can sustain collusion with a **trigger strategy**:

> "As long as my rival colludes, I collude too; once my rival deviates, I retaliate forever by producing the Cournot quantity."

Condition for collusion to be self-sustaining (discount factor $\delta$):

$$\underbrace{\frac{\pi^{cartel}}{1-\delta}}_{\text{payoff from colluding}} \geq \underbrace{\pi^{deviate} + \frac{\delta \cdot \pi^{Cournot}}{1-\delta}}_{\text{payoff from deviating}}$$

Simplifying gives the critical discount factor:

$$\delta^* = \frac{\pi^{deviate} - \pi^{cartel}}{\pi^{deviate} - \pi^{Cournot}}$$

**Plugging in the numbers**:

$$\delta^* = \frac{1139.06 - 1012.5}{1139.06 - 900} = \frac{126.56}{239.06} \approx 0.529$$

If the firms' actual discount factor is $\delta > 0.529$ (that is, the future matters enough), the collusive equilibrium can be sustained.

**Practical implications**:
- Fast market growth → high $\delta$ → collusion is more stable
- High market transparency (deviations are easy to detect) → collusion is more stable
- More firms → each firm's individual gain from deviating is larger and $\delta^*$ rises → collusion is harder to sustain

---

## Dynamic Instability: The Kinked Demand Curve

**Applicable situation**: explains **price rigidity** in oligopoly markets (prices rarely change), but cannot predict the equilibrium price level.

**Core logic**:
- If I **raise my price**: rivals do not follow, and I lose customers → demand is elastic
- If I **cut my price**: rivals follow, and I gain no additional share → demand is inelastic

This produces a **kink** in the demand curve at the current price, and the corresponding marginal revenue curve has a **vertical gap**.

```
Price
  |       Demand curve (above the current price, flatter)
  |      /
P*|-----*
  |      \ (below the current price, steeper)
  |       \
  |        \
  +-----------> Quantity
              Q*

The MR curve has a vertical gap at Q*:
Even if MC shifts up within the range of the gap, the optimal output does not change → price rigidity
```

**Limitations**: The kinked demand curve only explains rigidity near the existing equilibrium. It does not explain how the equilibrium is formed, and it has not received strong empirical support. Its main use is as a **descriptive explanation**, not a predictive tool.

---

## Comparing Model Assumptions and Pitfalls in Model Selection

| Assumption | Cournot | Bertrand (homogeneous) | Stackelberg |
|------|---------|-----------------|-------------|
| Decision variable | Quantity | Price | Quantity (sequential) |
| Decision timing | Simultaneous | Simultaneous | Sequential |
| Information | Rival's output unknown, but information is symmetric | Rival's price unknown | Follower observes the leader |
| Equilibrium concept | Nash | Nash | Subgame Perfect Nash |
| Typical result | Between competition and monopoly | Competitive outcome ($P=c$) | First-mover advantage, more output than Cournot |

**Common mistakes**:

- Seeing "airlines cutting prices to compete" and using Bertrand — but airlines face capacity constraints, so use **capacity-constrained Bertrand** or Cournot (capacity ≈ quantity)
- Using a static model in a dynamic market — Stackelberg fits a first move that is **observable and commitment-backed**; if the commitment is not credible, Cournot is more appropriate
- Confusing a "collusive equilibrium" with a "Nash equilibrium" — a collusive outcome requires a repeated game or an external enforcement mechanism, and does not hold in a one-shot game
- Plugging into the formulas without checking whether marginal costs are symmetric — asymmetric MC changes the ratio of equilibrium outputs, and the leader is not necessarily the low-cost firm
