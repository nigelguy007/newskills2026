# Example: Food Delivery Platform Commission War

## Scenario

**FoodRocket** and **MealGo** are the two largest food delivery platforms in Taiwan, each holding roughly 40% of the market. Both are now considering whether to lower the commission they charge restaurants (currently 30% for both) in order to win more restaurant sign-ups and build a supply-side advantage.

FoodRocket's Chief Strategy Officer asks:

> "MealGo holds a board meeting next week, and the market rumor is that they are considering cutting their commission to 25%. Should we announce first? Or wait for them to move? Is a commission war good for us?"

---

## Analysis

### Step 1 — Define the Game Elements

**Players**
- Player 1: FoodRocket
- Player 2: MealGo

**Strategies** (two options each)
- Hold: keep the 30% commission
- Cut: lower the commission to 25%

**Payoffs (monthly operating profit, in millions of NTD)**

Cutting the commission from 30% to 25% gives up about NT$15 per order (based on an average order value of NT$300). FoodRocket currently processes 8 million orders per month; MealGo processes 7.5 million.

| Scenario | Restaurant sign-up incentive | FoodRocket profit | MealGo profit |
|------|------------|----------------|-------------|
| Both Hold | No difference, status quo maintained | 120 | 110 |
| FoodRocket Cuts, MealGo Holds | FR wins about 15% of MealGo's restaurant supply, order volume +12%, but the concession squeezes margin | 105 | 75 |
| FoodRocket Holds, MealGo Cuts | MG wins about 15% of FR's restaurants, FR order volume -10% | 78 | 108 |
| Both Cut | No difference for restaurants, market returns to the starting point, both bear the concession | 88 | 80 |

### Step 2 — Build the Payoff Matrix

|  | **MealGo: Hold** | **MealGo: Cut** |
|---|---|---|
| **FoodRocket: Hold** | (120, 110) | (78, 108) |
| **FoodRocket: Cut** | (105, 75) | **(88, 80)** |

### Step 3 — Look for Dominant Strategies

**FoodRocket's best responses:**
- If MealGo Holds → FR Cut yields 105 vs Hold yields 120 → **Hold is better**
- If MealGo Cuts → FR Cut yields 88 vs Hold yields 78 → **Cut is better**

FoodRocket has **no strictly dominant strategy** (its best response changes with MealGo's decision).

**MealGo's best responses:**
- If FR Holds → MG Cut yields 108 vs Hold yields 110 → **Hold is slightly better**
- If FR Cuts → MG Cut yields 80 vs Hold yields 75 → **Cut is better**

MealGo likewise has **no strictly dominant strategy**.

### Step 4 — Find the Nash Equilibrium

Check each cell in turn:

| Cell | Does FR have an incentive to deviate? | Does MG have an incentive to deviate? | NE? |
|------|--------------|--------------|------|
| (Hold, Hold) = (120, 110) | No (120 > 105) | No (110 > 108) | **✓ NE** |
| (Cut, Hold) = (105, 75) | Yes (switching back to Hold yields 120) | — | ✗ |
| (Hold, Cut) = (78, 108) | Yes (switching to Cut yields 88) | — | ✗ |
| (Cut, Cut) = (88, 80) | Yes (switching back to Hold yields 120, if MG does not move) | Yes (switching back to Hold yields 110) | ✗ (unstable) |

> **Nash Equilibrium: (Hold, Hold) = (120, 110)**

This is not a Prisoner's Dilemma. In this game, **Hold is a coordination equilibrium** for both sides, and neither has a motive to deviate unilaterally.

### Step 5 — Pareto Analysis

(Hold, Hold) = (120, 110) is already Pareto optimal: no outcome can make one side better off without hurting the other.

### Step 6 — Risk Assessment (Risk Dominance)

If FoodRocket wrongly concludes that MealGo will definitely Cut (for example, because the rumor is true), FR's best response is to Cut (88 > 78). This triggers the suboptimal equilibrium **(Cut, Cut)**, and the two companies' combined monthly profit falls by 62M NTD.

---

## Result

```markdown
# Game Theory Analysis: 外送平台抽成策略

## Game Setup
- Players: FoodRocket, MealGo
- Strategies: Hold（30%）/ Cut（25%）
- Type: 同步賽局（Simultaneous）

## Payoff Matrix

|  | MealGo: Hold | MealGo: Cut |
|---|---|---|
| FoodRocket: Hold | (120, 110) | (78, 108) |
| FoodRocket: Cut | (105, 75) | (88, 80) |

## Analysis
- 優勢策略：雙方均無絕對優勢策略
- Nash Equilibrium：(Hold, Hold) = (120, 110)
- Pareto 最優？是 — NE 已是最佳集體結果

## Strategic Implications

1. **FoodRocket 不應搶先降價**：NE 在 (Hold, Hold)，主動 Cut 只會讓利，
   除非 MealGo 確定會 Cut 才值得跟進。

2. **傳言是關鍵風險**：若市場誤信 MealGo 必然降價，可能引發
   自我實現的抽成戰，雙方滑入 (Cut, Cut) 次優均衡。

3. **應對建議**：
   - 觀望 48 小時，等待 MealGo 董事會結果
   - 若 MealGo 宣布 Cut，立即跟進（Cut 的 88 > Hold 的 78）
   - 主動放出「不打抽成戰」訊號，有助於穩定在 (Hold, Hold) 協調點
   - 長期：投資餐廳端非價格差異化（物流速度、數據工具），
     降低抽成比率作為競爭武器的有效性
```

**Bottom line**: The NE in this game favors FoodRocket: holding the status quo is optimal. The real risk is that **information asymmetry and rumors** distort both sides' expectations and push the coordination equilibrium toward a commission war. The CSO should prioritize managing market expectations rather than moving first.
