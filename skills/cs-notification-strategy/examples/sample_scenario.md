# Example: E-commerce App Push Open Rate Decline — Resetting the Notification Strategy

## Scenario

**Company**: FreshMart, a Taiwanese fresh-grocery e-commerce company focused on daily delivery  
**User**: Wendy, Marketing Manager  
**Problem**: Over the past three months, the push notification open rate has fallen from 12% to 4.8%, the unsubscribe rate is 1.2% per send each week, and over the past two months app uninstalls have shown a clear spike within 24 hours after pushes.

Wendy asks:
> We send a push every day announcing that day's deals and new arrivals. The open rate keeps dropping and many users are turning off notifications. Where is our strategy going wrong, and how do we fix it?

---

## Analysis

### Step 1: Diagnose Fatigue Signals

Checking against the fatigue management table:

| Signal | FreshMart Status | Severity |
|------|--------------|--------|
| Declining open rate | 12% → 4.8% (−60%) | High |
| Unsubscribe rate > 0.5% per send | 1.2% per send ❌ | Critical |
| Uninstall spike after pushes | ✅ Confirmed | Critical |

**Conclusion**: FreshMart's notifications are already **actively driving users away**. The core problem is not content quality but **excessive frequency + no differentiation**. A promotional push every day = spam in the user's eyes.

---

### Step 2: Reset Frequency

Current: 7 per week (one promotional push per day)  
Target cap: **at most 3-4 pushes per week**, with the rest moved to in-app or LINE

| Message Type | Old Frequency | New Frequency | Changed To |
|---------|--------|--------|------|
| Daily deals | 7/week push | 2-3/week push | Remainder via in-app banner |
| New arrivals | Included in daily push | Push only for major launches | Regular new arrivals via in-app |
| Order status (shipped, delivered) | push ✅ | push ✅ kept | Transactional, not reduced |
| Cart abandonment reminder | None | Add behavioral push | |

---

### Step 3: User Segmentation + Personalization Upgrade

FreshMart is currently at the **None tier** (everyone gets the same message). Based on purchase behavior, it can be upgraded to the **Behavioral tier** right away.

| Segment | Definition | Messaging Direction | Personalization Tier |
|------|------|---------|-----------|
| Active buyers (purchased in last 14 days) | ≥ 2 purchases per week | Restock reminders, member-exclusive prices | Individual |
| Vegetable lovers | 60%+ of past orders are vegetables | Organic vegetables arriving today | Behavioral |
| Cart abandoners | Added to cart but did not check out > 6 hours | "Items in your cart are almost sold out" | Behavioral |
| Dormant users (no purchase in 30 days) | — | Re-engagement push with discount code | Segment |
| New users (< 7 days) | — | First-purchase offer + onboarding guidance | Segment |

---

### Step 4: Timing Optimization

FreshMart's current practice: send to everyone at 9:00 AM every day  
Problem: B2C fresh-grocery purchase decisions cluster around **lunch break (11-12)** and **evening (19-21)**; a 9:00 push is long forgotten by the afternoon

| Segment | New Send Time | Rationale |
|------|----------|------|
| General promotions | Thursday/Saturday 11:00 AM | Weekend stocking mindset; avoids Monday fatigue |
| Dinner ingredient reminders | Tuesday/Thursday 17:30 | Purchase decision before leaving work |
| Cart abandonment reminders | Within 4 hours of abandonment | Behavior-triggered, high immediacy |
| Dormant user win-back | Saturday 10:30 AM | Free time to browse on the weekend |

**Timezone**: All users are in Taiwan, standardized on UTC+8, so there is no added complexity.

---

### Step 5: Taiwan Market — Adopt LINE OA

FreshMart does not currently use LINE, but LINE penetration in Taiwan is 95% and LINE OA (Official Account) open rates exceed 60%, far above the push rate of 4.8%.

Recommendations:
- Weekly featured deals → move to **LINE OA broadcast** (replacing two pushes)
- Order notifications → LINE OA automated messages (with rich media)
- Reserve push for: cart abandonment reminders and behavioral triggers for items about to sell out

---

### Step 6: A/B Test Plan (First Batch)

Start with the highest-leverage item: subject line personalization:

| Test | Variant A (Current) | Variant B (Personalized) | Metric | Sample |
|------|-----------------|-------------------|------|------|
| Vegetable lover headline | "Today's limited-time deals are here!" | "Your usual broccoli is 10% off today 🥦" | Open rate | 2,000 users each |
| Cart abandonment timing | 1 hour after abandonment | 4 hours after abandonment | CTR + conversion rate | 1,500 users each |

---

## Result

```markdown
# Notification Strategy: FreshMart 生鮮電商通知重建

## Channel Mix
| Message Type | Primary Channel | Fallback | Frequency |
|-------------|----------------|----------|-----------|
| 週間促銷 | LINE OA | Push | 2/週 |
| 蔬菜/肉品到貨 | Push (behavioral) | In-app | 按到貨觸發，≤ 3/週 |
| 棄購提醒 | Push | — | 棄購後 4h，1/次 |
| 訂單出貨/送達 | Push + LINE OA | — | 事件觸發（無上限，屬交易型）|
| 沉睡用戶召回 | Push | Email | 1/月 |
| 新品重大上架 | In-app banner | — | 隨上架，不佔 push 配額 |

## Segmentation
| Segment | Notification | Personalization Tier |
|---------|-------------|---------------------|
| 活躍買家 | 補貨提醒 + 會員價 | Individual |
| 蔬菜偏好者 | 有機蔬菜到貨 | Behavioral |
| 棄購用戶 | 「購物車商品即將售完」 | Behavioral |
| 沉睡用戶 | Re-engagement + 折扣碼 | Segment |
| 新用戶 | 首購優惠引導 | Segment |

## Timing
| Segment | Send Time | Day | Timezone |
|---------|----------|-----|---------|
| 一般促銷 | 11:00 | 週四、週六 | UTC+8 |
| 晚餐食材 | 17:30 | 週二、週四 | UTC+8 |
| 棄購提醒 | 棄購後 +4h | 任意 | UTC+8 |
| 沉睡召回 | 10:30 | 週六 | UTC+8 |

## Fatigue Rules
- Max push: 4/週（含交易型不計）
- Max LINE OA: 2/週（行銷型）
- Opt-out threshold: > 0.5%/次 → 立即暫停該分群推送，檢討內容
- Uninstall spike（推播後 24h +30%）→ 當週停發所有行銷 push

## A/B Test Plan
| Test | Variant A | Variant B | Metric | Sample |
|------|----------|----------|--------|--------|
| 蔬菜標題個人化 | 「今日限時特價！」 | 「您常買的青花菜今日 9 折 🥦」 | 開啟率 | 各 2,000 人 |
| 棄購提醒時機 | 棄購後 1h | 棄購後 4h | CTR + 結帳率 | 各 1,500 人 |
```

**Expected improvement**:  
- Push open rate: 4.8% → target 10-12% (behavioral personalization +60-80% lift)  
- Unsubscribe rate: 1.2% → target < 0.3% (frequency reduced from 7 to 4 per week)  
- Overall reach improves rather than declines, since LINE OA adoption expands actual coverage
