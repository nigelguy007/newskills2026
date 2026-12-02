# Example: Introducing LINE Conversational Sales at a Taiwanese Handmade Leather Brand

## Scenario

**Muji Leather Studio** (木質皮革工坊, literally "Wood and Leather Workshop") is a handmade leather brand in Taipei with annual revenue of about NT$3.5 million. It currently sells mainly through Instagram and in-person pop-up markets. Owner Amy noticed that Instagram DMs bring in 80-100 inquiries a week, but only 12% end in a sale, because:

1. Amy answers the DMs alone, and she is often too busy making products to reply right away. Customers who wait more than 2 hours go buy from someone else.
2. 70% of the questions are the same: "What colors are there?" "Can you engrave it?" "How long until it arrives?"
3. She wants to "sell through LINE" but doesn't know where to start.

Amy's question: "I want to build a LINE bot that answers customers automatically, recommends products, and ideally lets them order directly. How do I do it?"

---

## Analysis

### 1. Channel Selection

Amy currently receives DMs on Instagram, but LINE is the main messaging tool for Taiwanese consumers (95% penetration, 21M+ users). Handmade leather customers are mostly aged 25-45, and their LINE usage is far higher than their Instagram usage.

**Decision**:
- **Primary channel → LINE Official Account** (not Instagram DMs)
- Keep Instagram as the brand showcase and traffic entry point (add a LINE link to posts)
- Estimated monthly message volume: 80-100 messages × 4 weeks = 320-400 messages → the **Premium plan** is needed (NT$800/month, 5,000 free messages)

### 2. Iron Law Check

> **Conversation First, Commerce Second**: Help → Trust → Recommend → Convert

Amy's failure point is that she skips Help: she waits until the customer has finished asking and then says "OK, transfer the money to me." The bot must be designed to solve the customer's problem first, then recommend naturally.

### 3. Bot vs Human Split

Breaking down the question types in those 80-100 DMs:

| Question type | Share | How it is handled |
|---------|------|---------|
| Color/style lookup | 35% | **Bot** |
| Engraving/customization inquiries | 25% | Bot collects the request first → **Amy confirms** |
| Price and payment methods | 20% | **Bot** |
| Delivery time | 15% | **Bot** |
| Returns/exchanges/complaints | 5% | **Hand off to a human immediately** |

The bot can handle 70%, so Amy only has to reply personally to 30% (complex custom orders + complaints). At the current 90 messages a week, Amy would reply to only **27 messages**, a 70% reduction from the current 90 handled entirely by hand.

### 4. Conversation Flow Design

**Entry Points**:
- Add "LINE consultation and direct purchase" to the Instagram bio → scan the QR code
- Add a LINE OA tag on the Shopee store page (guide customers there when they have questions)
- Put a QR stand at the pop-up booth

**Welcome Flow (first 3 messages)**:

```
[自動歡迎訊息]
嗨！歡迎來到木質皮革工坊 🌿
我是 Amy 的小幫手，可以幫你：

👜 查詢商品款式與顏色
✏️ 了解客製刻字服務  
📦 確認出貨時間

請選擇你想了解的：
[查商品] [刻字客製] [訂單查詢]
```

**Product Discovery Flow (using the best-selling short wallet as the example)**:

```
→ 點「查商品」
→ 「你在找哪一類？」
   [短夾] [長夾] [鑰匙圈] [相機包]
→ 點「短夾」→ 送出 Product Card（見下方）
→ 「需要加刻字嗎？＋150 元」
   [要，幫我客製] [不用，直接購買]
```

**Product Card Template**:

```
╔══════════════════════════╗
║  [商品圖片: 短夾_棕色]   ║
║  復古植鞣短夾            ║
║  🎨 顏色：深棕 / 焦糖 / 黑║
║  💰 NT$1,280             ║
║  📦 手工製作，7-10 個工作天║
╠══════════════════════════╣
║  [立即訂購] [看更多圖]   ║
╚══════════════════════════╝
```

**Checkout Path**:
- Tap "Order now" → a LIFF (LINE Front-end Framework) page where the customer fills in size/color/engraving text → pay with LINE Pay
- After payment → an order confirmation message is sent automatically, with the estimated shipping date

**Post-Purchase Sequence**:

| Timing | Message content |
|-------|---------|
| Immediately after payment | Order confirmation + a note on the handmade process (the story of Amy making it herself, 3 sentences) |
| Day of shipping | Shipping notice + tracking link |
| 7 days after delivery | An illustrated "leather care tips" post + a question about how they are finding the product |
| 30 days after delivery | A pre-order invitation: "Returning customers get first look at new colors" |

---

## Result

```markdown
# Conversational Commerce Plan: 木質皮革工坊

## Channel Selection
- Primary: LINE Official Account — 95% penetration in Taiwan, the main messaging tool for the 25-45 target audience
- Entry points: Instagram bio QR code, Shopee store page tag, pop-up market QR stand
- Plan: LINE Premium (NT$800/month, 5,000 messages/month)

## Conversation Flow
1. Welcome: greeting + Rich Menu with three options (Browse products / Custom engraving / Order lookup)
2. Discovery: category menu → Product Card (image, price, lead time)
3. Product Card: product image + color options + price + shipping days + [Order now]
4. Checkout: LIFF form (color/engraving) → LINE Pay payment (the whole flow stays inside LINE)
5. Post-purchase: payment confirmation → shipping notice → 7-day care post → 30-day returning-customer offer

## Bot vs Human Split
| Scenario | Handler | SLA |
|----------|---------|-----|
| Style/color lookup | Bot | Instant |
| Price/payment methods | Bot | Instant |
| Delivery time lookup | Bot | Instant |
| Custom engraving request confirmation | Bot collects → Amy confirms | Amy replies within 4 hours |
| Complaint / defective item | Hand off to Amy immediately | Amy replies within 30 minutes |

## KPIs
| Metric | Target |
|--------|--------|
| Bot response time | < 3 seconds |
| Amy's human response time | < 4 hours (custom) / 30 minutes (complaints) |
| Bot Containment Rate | > 70% (currently 0%) |
| Conversation-to-purchase Rate | > 25% (currently 12%) |
| CSAT | > 4.2/5 |
```

**Estimated results** (after 90 days):

- Amy's weekly reply workload: 90 messages → 27 messages (saves 3 hours/week)
- Conversion rate: 12% → target 25% (fewer customers lost to waiting)
- Estimated monthly revenue increase: 400 messages × 25% × NT$1,280 (average price) = about **NT$128,000** (vs. NT$61,440 currently)

**First action step**: Apply for a LINE Official Account Premium plan, install the [MCP LINE OA tool] to set up the Rich Menu, and finish the Welcome Flow and Product Card designs by next week.
