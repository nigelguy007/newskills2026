# Chatbot NLU Design Patterns for Conversational Commerce

## Intent Taxonomy

Every e-commerce chatbot needs a consistent intent map before writing a single response. Below is a proven three-tier taxonomy. Tiers exist because matching depth differs: Tier 1 intents are high-frequency and high-confidence; Tier 3 intents are rare and should almost always escalate to human.

```
Tier 1 — Transactional (bot handles fully)
  order.track          "我的訂單到哪了"   (Where is my order?)
  order.cancel         "我要取消訂單"   (I want to cancel my order)
  product.price        "這個多少錢"   (How much is this?)
  product.stock        "有沒有貨"   (Is it in stock?)
  faq.shipping         "幾天到"   (How many days until it arrives?)
  faq.return_policy    "怎麼退貨"   (How do I return something?)
  faq.store_hours      "幾點營業"   (What time are you open?)

Tier 2 — Advisory (bot assists, may escalate)
  product.recommend    "幫我推薦適合送禮的"   (Recommend something good for a gift)
  product.compare      "這兩款有什麼差別"   (What's the difference between these two?)
  order.modify         "訂單能改地址嗎"   (Can I change the address on my order?)
  cart.recover         "我剛剛選的東西在哪"   (Where are the items I just picked?)

Tier 3 — Sensitive (bot triages, human closes)
  complaint.defect     "收到壞掉的"   (I received a broken item)
  complaint.missing    "包裹不見了"   (My package is missing)
  complaint.charge     "被多扣錢"   (I was overcharged)
  vip.negotiation      "能不能打折"   (Can I get a discount?)
```

**Decision rule for new intents**: if expected monthly volume < 50 utterances, skip bot handling — build a clean handoff message instead. Under-trained intents hurt containment rate more than having a smaller intent set.

---

## Entity Extraction Cheat Sheet

Intents tell you *what* the user wants; entities tell you *about what*. For e-commerce, these five entity types cover ~90% of conversations:

| Entity Type | Examples | Extraction Method |
|-------------|----------|------------------|
| `product_id` | "SKU-8821", 商品編號 (product number) | Regex: `[A-Z]{2,5}-\d{3,6}` |
| `order_id` | "#123456", 訂單號碼 (order number) | Regex: `#?\d{5,10}` |
| `color_variant` | "黑色" (black), "深藍" (dark blue) | Keyword list (per catalog) |
| `size_variant` | "XL", "25cm", "大號" (large) | Keyword list + normalization |
| `price_range` | "1000以下" (under 1000), "2000到3000" (2000 to 3000) | Regex + parser |

### Slot-Filling Pattern

When an intent requires entities that weren't provided, fill slots conversationally — do NOT ask for everything at once:

```
User: "我要查訂單"  ← intent = order.track, order_id = MISSING
      (I want to check my order)

Bot: "好的！請告訴我您的訂單編號（格式：#數字），
     或輸入下單時使用的手機號碼。"
     (Sure! Please tell me your order number (format: # followed by digits),
     or enter the mobile number you used when ordering.)

User: "#987654"   ← order_id = 987654

Bot: [查詢後回覆] "訂單 #987654 目前在「配送中」，
     預計明天下午送達。"
     [Reply after lookup] (Order #987654 is currently "In delivery"
     and is expected to arrive tomorrow afternoon.)
```

**Rule**: maximum two clarifying questions before offering the "幫你轉給客服人員" (let me transfer you to a support agent) escape hatch. Three-question loops are a trust killer.

---

## Confidence Threshold Framework

NLU models return a confidence score per intent. The threshold you set directly controls the containment rate vs CSAT tradeoff.

```
Score ≥ 0.80  → Execute intent directly
Score 0.55–0.79 → Disambiguation prompt (show top 2 guesses as buttons)
Score < 0.55  → Fallback flow
```

### Disambiguation Prompt Template

```
"您是想問：
 👉 [訂單出貨狀態]
 👉 [退換貨流程]
 
 還是想聯絡客服？"

(Did you want to ask about:
 👉 [Order shipping status]
 👉 [Returns and exchanges process]

 Or would you like to contact support?)
```

Present as **buttons**, not free text. Buttons eliminate re-parsing and reduce loop risk.

### Tuning the Threshold

Plot your training data on this grid and adjust cutoffs monthly:

```
           Correct    Wrong
High conf     ✓✓✓       ✗    ← keep threshold here
Mid conf       ✓✓      ✗✗    ← disambiguation zone
Low conf        ✓     ✗✗✗   ← always fallback
```

Target: high-confidence zone should cover ≥ 55% of production messages. If it doesn't, you have an intent coverage gap, not a threshold problem.

---

## Fallback Flow Design

The fallback is the most underdesigned part of most chatbots. A bad fallback ("抱歉我聽不懂，請重新輸入", i.e. "Sorry, I don't understand, please re-enter") loops until the user rage-quits.

### Three-Strike Fallback

```
Strike 1 (first failed match):
  "不好意思，我好像沒能理解您的意思 🙁
   請問您是想詢問以下哪個方向？"
  (Sorry, I don't think I understood what you meant 🙁
   Which of the following are you asking about?)
  [按鈕: 訂單查詢 | 商品問題 | 退換貨 | 其他]
  [Buttons: Order lookup | Product question | Returns/exchanges | Other]

Strike 2 (second consecutive failed match):
  "讓我換個方式幫您——
   您可以直接告訴我訂單編號或商品名稱，
   或是選擇：[找客服人員]"
  (Let me try helping another way —
   you can tell me your order number or the product name directly,
   or choose: [Talk to a support agent])

Strike 3 (third consecutive failed match):
  → 強制轉人工，無需用戶再做選擇
  → Force transfer to a human; the user does not need to make another choice
  "我來幫您轉接客服人員，稍等一下～"
  (I'll transfer you to a support agent, one moment~)
  [觸發 handoff.initiate]
  [Trigger handoff.initiate]
```

**Critical**: reset strike counter when user sends *any* recognized intent. Strikes are per-confusion-streak, not per-session.

---

## Dialogue State Machine

Each conversation is a state machine. Treating it as a flat Q&A is the #1 cause of context loss.

### Minimal State Object

```json
{
  "session_id": "abc123",
  "user_id": "line_uid_xxx",
  "current_flow": "product.recommend",
  "slots": {
    "category": "保養品",
    "budget_max": 1500,
    "occasion": "生日禮物"
  },
  "cart": ["SKU-441", "SKU-882"],
  "strike_count": 0,
  "last_intent": "product.recommend",
  "handoff_requested": false
}
```

**Persistence requirement**: state must survive at least 24 hours of inactivity. LINE/WhatsApp conversations are async — users message at 11pm and reply the next morning. A stateless bot that forgets the context is worse than starting over, because it makes the user repeat themselves.

### Flow Transition Rules

```
Any state + "找人工" keyword  → handoff.initiate (override)
Any state + strike_count ≥ 3  → handoff.initiate (override)
product.recommend + all slots filled → product.show_results
product.show_results + "買這個" → cart.add → checkout.begin
checkout.begin + payment_confirmed → order.confirm → post_purchase.schedule
```

(Keywords: "找人工" = "get a human"; "買這個" = "I'll buy this one".)

Override rules fire regardless of current flow — they act as escape hatches.

---

## Product Card Spec

Product cards are the core commerce touchpoint. Every card must include exactly four elements:

```
┌─────────────────────────────┐
│  [Product Image — 1:1 ratio]│
│                             │
│  商品名稱（≤ 30 字）          │
│  NT$1,280                   │
│  ★ 4.8 (312 則評價)          │
│                             │
│  [加入購物車]  [了解更多]     │
└─────────────────────────────┘
```

(Card contents: product name (≤ 30 characters); price; star rating with review count (312 reviews); buttons: [Add to cart] [Learn more].)

**Rules**:
- Image is mandatory — cards without images have ~40% lower tap-through rate
- Price must be the final price (after discount); list price may show as strikethrough
- Maximum two CTA buttons per card; primary action on the left
- In LINE: use Flex Message; in Instagram: use Product Tag + quick reply buttons

### Carousel Limits

| Platform | Max Cards | Recommended |
|----------|-----------|-------------|
| LINE Flex Carousel | 12 | 3–5 |
| Facebook Messenger | 10 | 3–4 |
| WhatsApp List | 10 rows | N/A (list, not card) |

Show 3 cards by default. If user asks "還有沒有別的" ("Is there anything else?") → show next 3. Never dump all 12 at once.

---

## Worked Example: Gift Recommendation Flow

This trace shows the full Help → Trust → Recommend → Convert sequence from the IRON LAW.

```
[Entry point: user clicks "找禮物" (Find a gift) in Rich Menu]

Bot: "要幫誰挑禮物呀？😊"
     (Who are you picking a gift for? 😊)
     [女友 | 媽媽 | 朋友 | 同事 | 其他]
     [Girlfriend | Mom | Friend | Coworker | Other]

User: [點選「女友」] (taps "Girlfriend")
  → slots.recipient = "女友"

Bot: "預算大概多少呢？"
     (Roughly what's your budget?)
     [500以下 | 500–1500 | 1500–3000 | 3000以上]
     [Under 500 | 500–1500 | 1500–3000 | Over 3000]

User: [點選「1500–3000」] (taps "1500–3000")
  → slots.budget_min = 1500, slots.budget_max = 3000

Bot: "她平常喜歡？"
     (What does she usually like?)
     [保養彩妝 | 包包配件 | 居家生活 | 美食甜點 | 不確定]
     [Skincare & makeup | Bags & accessories | Home & lifestyle | Food & desserts | Not sure]

User: [點選「保養彩妝」] (taps "Skincare & makeup")
  → slots.category = "保養彩妝"
  → trigger: product.recommend (all slots filled)

Bot: "根據你說的，這幾款很多人送過女友都超好評 💝"
     (Based on what you said, a lot of people have given these to their girlfriends and loved them 💝)
     [顯示 3 張 Product Card，價格 NT$1,680–NT$2,480]
     [Show 3 Product Cards, priced NT$1,680–NT$2,480]

User: "第一個看起來不錯，有送禮包裝嗎？"
      (The first one looks good, do you have gift wrapping?)
  → intent = product.gift_wrap (Tier 2)

Bot: "有的！加購禮盒包裝 NT$80，
     結帳時可以勾選，還可以附上手寫卡。
     要加入購物車嗎？"
     (Yes! Gift box wrapping is NT$80 extra.
     You can tick it at checkout, and a handwritten card can be added too.
     Want me to add it to your cart?)
     [加入購物車 | 再看看其他]
     [Add to cart | Look at others]

User: [點選「加入購物車」] (taps "Add to cart")
  → cart.add SKU-441
  → checkout.begin

Bot: "已加入 🛍️ 要直接結帳嗎？
     現在用 LINE Pay 結帳，運費免費喔！"
     (Added 🛍️ Want to check out now?
     Pay with LINE Pay now and shipping is free!)
     [前往結帳 | 繼續購物]
     [Go to checkout | Keep shopping]
```

Total messages: 8 (bot) + 5 (user). Decision buttons eliminate open-ended ambiguity at every step while still feeling like a conversation, not a form.

---

## Containment Rate Calculation

```
Containment Rate = (Sessions resolved by bot) / (Total sessions) × 100%

"Resolved" = session ended without human handoff AND
             user did not re-contact within 2 hours on the same issue
```

### Decompose by Intent Tier

Track containment separately per tier to find optimization targets:

```
Tier 1 target: ≥ 90%  (FAQ should almost never need humans)
Tier 2 target: ≥ 60%  (advisory needs fallback path)
Tier 3 target:   0%   (always human — don't optimize, just triage fast)

Overall target: 60–70%
```

If overall containment is below 60%:
1. Check Tier 1 containment first — low Tier 1 means NLU training data is thin
2. Check fallback rate — if > 25% of messages hit fallback, extend intent coverage
3. Check strike-3 triggers — if > 15% of sessions hit strike-3, slot-filling questions are too hard

---

## Human Handoff Protocol

Handoff is not failure — it is a designed outcome. A clean handoff preserves the conversation context so the human agent does not ask the user to repeat themselves.

### Handoff Payload

When transferring to human, pass:

```json
{
  "user_id": "line_uid_xxx",
  "trigger": "complaint.defect",
  "conversation_summary": "用戶反映收到 SKU-441 商品外包裝破損，訂單 #987654，下單日 2026-04-07",
  "full_transcript": [...],
  "slots": { "order_id": "987654", "product_id": "SKU-441", "issue": "破損" },
  "priority": "high"
}
```

(`conversation_summary` reads: "User reports that the outer packaging of SKU-441 arrived damaged, order #987654, order date 2026-04-07". The `issue` value "破損" means "damaged".)

### Handoff Message to User

```
"我幫您轉接專人客服，對方已收到您的情況說明，
不需要重複說明一次。

通常 5 分鐘內會回覆您，謝謝您的耐心等候 🙏"

(I'm transferring you to a support agent. They've already received a summary of your situation,
so you don't need to explain it again.

They usually reply within 5 minutes. Thank you for your patience 🙏)
```

**Do not** say "我幫您轉接至客服人員，請稍後" ("I'm transferring you to a support agent, please wait") and then go silent for 20 minutes. Set a realistic SLA and state it explicitly.

---

## Anti-Patterns

| Anti-Pattern | What It Looks Like | Fix |
|---|---|---|
| **Infinite loop fallback** | Bot asks same clarification 5 times | Three-strike rule + forced handoff |
| **Form masquerading as chat** | "請輸入您的：1.姓名 2.電話 3.訂單編號" (Please enter your: 1. Name 2. Phone 3. Order number) | One slot per turn, conversational phrasing |
| **Premature product push** | First message is a product promo | Follow Help → Trust → Recommend → Convert sequence |
| **Stateless session** | Bot forgets cart after 10-minute gap | Persist state ≥ 24 hours |
| **Missing escape hatch** | No path to human for any intent | Every flow must have a "找客服" ("Contact support") option visible within 2 turns |
| **Confidence overfit** | Threshold set so high that 70% of messages go to fallback | Calibrate threshold monthly against production logs |
