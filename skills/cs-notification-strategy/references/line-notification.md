# LINE Notification Implementation Guide

## The Basic Landscape of LINE in Taiwan

LINE's monthly active user penetration in Taiwan is about 95%, far above email (about 60% daily usage) and push notifications (iOS opt-in about 50-60%). But high penetration does not mean you can overuse it. The cost of blocking a LINE Official Account (OA) is extremely low, and once a user blocks you, you lose contact with them permanently.

**Key numbers** (2024 Taiwan market reference values):

| Metric | LINE OA | Email | Push |
|------|---------|-------|------|
| Open rate | 55-70% | 15-25% | 5-15% |
| Click-through rate | 10-20% | 2-5% | 1-3% |
| Block rate (per send) | 0.1-0.3% | N/A (unsubscribe) | 0.1-0.5% (opt-out) |
| Recoverable after block | No | Yes (resubscribe) | Yes (re-enable) |

Irreversible blocking is the most fundamental difference between LINE and other channels. Every frequency and content decision must start from this premise.

---

## LINE OA Message Types and Fee Structure

LINE OA has two main message types, and their fee logic is completely different:

### 1. Broadcast Messages

Sent once to all friends or to a segmented audience group. **Billed per message**; after the free quota is exceeded, each message costs roughly NT$0.2-0.5 (depending on the plan).

Suitable for:
- Promotions and new product launches
- Weekly/monthly newsletters
- Brand announcements

**Cost estimation formula**:

```
月費用 = Max(0, 群發則數 × 好友數 - 免費額度) × 單價

範例：
- 方案：輕用量（免費額度 500 則）
- 好友數：3,000 人
- 每月傳送：2 次群發
- 群發則數 = 2 × 3,000 = 6,000 則
- 超額 = 6,000 - 500 = 5,500 則
- 費用 = 5,500 × NT$0.2 = NT$1,100/月
```

### 2. One-to-One Messages (Chat / Reply API)

After a user messages first, the OA can reply **within 7 days** at no charge (Reply Token). After 7 days, or for proactive sends, use the Push API, which is billed per message.

Suitable for:
- Order status updates (triggered after the user places an order)
- Customer service conversations
- Personalized notifications (behavior-triggered)

**Important limitation**: A Reply Token can be used only once. You cannot save it and use it later.

---

## Message Format Selection Framework

LINE supports many message formats, and choosing the wrong one is the most common waste for developers.

### Format Decision Tree

```
需要用戶點擊操作？
├── 否 → Text Message（純文字，適合通知類）
└── 是 → 有幾個選項？
         ├── 1-4 個 → Quick Reply（附在任何訊息底部的快速回覆按鈕）
         ├── 1 個主要 CTA → Bubble（單一 Flex Message）
         └── 多張輪播 → Carousel（多個 Bubble 橫向滑動）

有圖片需求？
├── 單張大圖 + 1 個連結 → Image Map
├── 單張圖 + 按鈕 → Flex Message（Image Box + Button）
└── 純圖片 → Image Message（無法追蹤點擊）
```

### Performance Comparison by Format

| Format | Click-through range | Production cost | Best scenario |
|------|-----------|---------|---------|
| Text | 5-10% | Low | Transactional notifications, OTP, reminders |
| Image | 3-7% | Low | Brand promotion (no tracking needed) |
| Flex Message | 12-25% | High | Order cards, product recommendations |
| Carousel | 15-30% (overall) | High | Multiple products, multiple articles |
| Quick Reply | 20-40% (response rate) | Medium | Surveys, guided choices |

---

## Flex Message Order Notification Template

The following is the Flex Message JSON structure for an e-commerce "order shipped" notification. You can use it directly as a starting point for modification:

```json
{
  "type": "flex",
  "altText": "您的訂單 #{{order_id}} 已出貨 🚚",
  "contents": {
    "type": "bubble",
    "header": {
      "type": "box",
      "layout": "vertical",
      "contents": [
        {
          "type": "text",
          "text": "訂單已出貨",
          "color": "#FFFFFF",
          "weight": "bold",
          "size": "lg"
        }
      ],
      "backgroundColor": "#27ACB2"
    },
    "body": {
      "type": "box",
      "layout": "vertical",
      "contents": [
        {
          "type": "box",
          "layout": "horizontal",
          "contents": [
            {"type": "text", "text": "訂單編號", "color": "#aaaaaa", "size": "sm", "flex": 2},
            {"type": "text", "text": "#{{order_id}}", "size": "sm", "flex": 3, "align": "end"}
          ]
        },
        {
          "type": "box",
          "layout": "horizontal",
          "contents": [
            {"type": "text", "text": "物流單號", "color": "#aaaaaa", "size": "sm", "flex": 2},
            {"type": "text", "text": "{{tracking_number}}", "size": "sm", "flex": 3, "align": "end"}
          ]
        },
        {
          "type": "box",
          "layout": "horizontal",
          "contents": [
            {"type": "text", "text": "預計到貨", "color": "#aaaaaa", "size": "sm", "flex": 2},
            {"type": "text", "text": "{{estimated_date}}", "size": "sm", "flex": 3, "align": "end"}
          ]
        }
      ],
      "spacing": "md"
    },
    "footer": {
      "type": "box",
      "layout": "vertical",
      "contents": [
        {
          "type": "button",
          "style": "primary",
          "action": {
            "type": "uri",
            "label": "追蹤包裹",
            "uri": "https://your-domain.com/orders/{{order_id}}/tracking?utm_source=line&utm_medium=oa&utm_campaign=shipment"
          }
        }
      ]
    }
  }
}
```

**Note** the `altText` field: this is the text shown in the chat list preview and in push notifications. If it is filled with meaningless text such as "Flex Message", users will not open it. Always write something informative (as in the example above, which includes the order number and status).

---

## Audience Segmentation Setup

LINE OA natively supports the following segmentation methods. Configure them directly in LINE Official Account Manager; no extra development is needed:

| Audience type | Source | Suitable scenario |
|---------|------|---------|
| Age/gender/region | LINE user attributes | Regional campaigns, gender-specific products |
| Join time | OA system | Welcome sequence for new users |
| Interaction behavior | Clicked a specific URL, sent a specific keyword | Remarketing, interest-based grouping |
| Upload custom list | Phone numbers or LINE UID CSV | CRM integration, VIP lists |

**Matching logic for custom list uploads**:

```
輸入：電話號碼（需為該 LINE 帳號綁定的電話）
LINE 內部比對 → 回傳 matched / unmatched 數量
注意：LINE 不會告訴你哪支電話對應哪個 UID（隱私保護）
典型匹配率：50-70%（台灣用戶中有綁定電話者比例）
```

For finer personalization (such as "the items in your shopping cart"), you need to obtain the user's `userId` through the Messaging API and link it to your own CRM.

---

## LINE Messaging API Binding Flow

Linking a LINE user to a user in your own system is the prerequisite for personalized notifications.

### Binding Flow (using LIFF as an example)

```
用戶在 LINE 中點擊 LIFF 連結
        ↓
LIFF 頁面載入，呼叫 liff.init()
        ↓
liff.getProfile() 取得 userId、displayName
        ↓
前端將 userId + 自家 token/session 送到後端
        ↓
後端寫入 DB: user_line_bindings(user_id, line_uid, created_at)
        ↓
之後發送個人化通知時：
  SELECT line_uid FROM user_line_bindings WHERE user_id = ?
  呼叫 Push API: POST /v2/bot/message/push
    { "to": line_uid, "messages": [...] }
```

### LIFF Frontend Binding Code Snippet

```javascript
import liff from '@line/liff';

async function bindLineAccount(userToken) {
  await liff.init({ liffId: process.env.LIFF_ID });
  
  if (!liff.isLoggedIn()) {
    liff.login();
    return;
  }
  
  const profile = await liff.getProfile();
  
  const response = await fetch('/api/line/bind', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({
      lineUserId: profile.userId,
      displayName: profile.displayName,
      userToken: userToken  // Authentication token from your own system
    })
  });
  
  if (response.ok) {
    // Binding succeeded; a confirmation message can be shown
    liff.closeWindow();
  }
}
```

**Security note**: The backend must verify that `userToken` is valid before writing the binding. Otherwise anyone could forge a request to bind someone else's LINE account.

---

## Frequency Caps and Block Rate Control

LINE blocking is irreversible. The following is a decision table for adjusting frequency based on block rate signals:

| Block rate (after a single send) | Assessment | Action |
|---------------------|------|------|
| < 0.1% | Healthy | Keep the current approach |
| 0.1-0.3% | Acceptable, needs monitoring | Review whether this send's content was relevant |
| 0.3-0.5% | Warning | Review frequency and content relevance before the next send |
| > 0.5% | Danger | Reduce frequency immediately and re-examine the segmentation strategy |
| > 1% | Emergency | Pause sending and conduct a full review |

### Recommended Frequency Caps (Taiwan e-commerce scenario)

```
交易型訊息（訂單、出貨、付款）：無上限，即時觸發
──────────────────────────────
行為觸發（棄購提醒、價格下降）：每事件最多 1-2 則
──────────────────────────────
行銷型群發：
  一般促銷：最多 2 次/週
  重大活動（雙 11、週年慶）：可提高至 3-4 次/週，但前後各降回正常
  平日：建議 1 次/週或以下
──────────────────────────────
品牌內容（文章、影片）：最多 1 次/週
```

### How to Calculate Block Rate

The LINE OA Manager dashboard shows the "blocked count" directly, but to calculate the **block rate per send** you need to record it manually:

```
封鎖率 = (本次傳送後累計封鎖數 - 上次傳送後累計封鎖數) / 本次傳送有效好友數

範例：
- 上次傳送後封鎖累計：1,200 人
- 本次傳送後封鎖累計：1,243 人
- 本次傳送好友數：9,800 人
- 本次封鎖率 = (1,243 - 1,200) / 9,800 = 0.44%  ← 進入警示區
```

---

## Limitations of A/B Testing on LINE OA

The A/B testing built into LINE OA Manager is limited. Usually it can only test "message content" and cannot test send time or fine-grained segmentation. If you need rigorous A/B testing, you must implement it yourself through the Messaging API:

### Steps to Implement A/B Testing Yourself

1. **Grouping**: Randomly sample from the bound list, making sure the A and B groups have similar attributes (join time, past purchase behavior)
2. **Sending**: Send to each group via the Multicast API within the same time window (within ±5 minutes)
3. **Tracking**: Add different UTM parameters to the URLs in the messages (`utm_content=variant_a` vs `variant_b`)
4. **Evaluation**: Use the click-through rate or conversion rate after 72 hours as the basis, to avoid interference from the "checking the phone in the morning" effect

```python
# Minimum viable A/B assignment logic
import hashlib

def assign_variant(line_user_id: str, experiment_id: str) -> str:
    """
    Stable assignment based on line_user_id and experiment ID.
    The same user always gets the same group within the same experiment.
    """
    key = f"{line_user_id}:{experiment_id}"
    hash_value = int(hashlib.md5(key.encode()).hexdigest(), 16)
    return "A" if hash_value % 2 == 0 else "B"
```

**Minimum sample size** (for open rate/click-through rate tests):

```
若預期效果差異 d = 5 個百分點（如 10% vs 15%）
顯著性水準 α = 0.05，檢定力 1-β = 0.8

所需樣本數（每組）≈ 16 × σ² / d²
σ² = p(1-p)，p 取兩組平均值

以點擊率 12.5% 為基準：
σ² = 0.125 × 0.875 = 0.109
n = 16 × 0.109 / 0.0025 ≈ 700 人/組

實際建議：每組至少 1,000 人，以應對 LINE 用戶活躍度不均
```

---

## Common Mistakes and Fixes

### Mistake 1: Disguising marketing messages as transactional messages

**Symptom**: Every order shipment notification comes with "by the way, check out our new products".  
**Consequence**: Users start ignoring shipment notifications, and the open rate of transactional messages drops from 80% to 40%.  
**Fix**: Transactional messages contain only transactional information. Send marketing messages separately and label them clearly as promotions.

### Mistake 2: Meaningless altText

**Symptom**: `"altText": "訊息通知"` or `"altText": "Flex Message"`.  
**Consequence**: The notification bar shows meaningless text, users do not know whether to open it, and the open rate loses 20-30%.  
**Fix**: altText must contain key information, such as `"您的訂單 #12345 已於今日出貨"`.

### Mistake 3: Ignoring the Taiwan time zone

**Symptom**: Scheduling with UTC time, causing promotional messages to be sent at 2 a.m.  
**Consequence**: The immediate block rate spikes above 2%.  
**Fix**: Use `Asia/Taipei` (UTC+8) for all scheduling, and set it explicitly in the Messaging API.

### Mistake 4: Sending too many messages during re-engagement

**Symptom**: Users who have not interacted for 90 days receive 3 "we miss you" messages in one go.  
**Consequence**: The block rate for this group is 5-10 times that of normal users.  
**Fix**: Send dormant users only 1 message, and it must be a clearly high-value message (a big discount or an exclusive offer). If 1 message does not work, accept the churn rather than continuing to harass them.

### Mistake 5: Not setting up a Webhook to receive block events

**Symptom**: After a user blocks the OA, the system keeps trying to send messages to them, receiving an API error each time but not handling it.  
**Consequence**: Wasted fees, and accumulated errors may trigger LINE's rate limiting.  
**Fix**: Have the Webhook listen for `follow`/`unfollow` events. On `unfollow`, mark `line_active = false` in the DB, and filter out those users before sending.

```python
# Webhook handling of the unfollow event
@app.route('/webhook/line', methods=['POST'])
def line_webhook():
    events = request.json.get('events', [])
    for event in events:
        if event['type'] == 'unfollow':
            line_uid = event['source']['userId']
            db.execute(
                "UPDATE user_line_bindings SET active = false, unfollowed_at = NOW() WHERE line_uid = %s",
                (line_uid,)
            )
    return 'OK', 200
```
