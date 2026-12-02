# Example: Setting Up a Customer Service SOP for an E-commerce Startup

## Scenario

**"Handmade Warehouse" (手作倉), a competitor of Pinkoi** (a Taiwanese handmade-goods e-commerce company with monthly revenue of NT$3.2M and about 1,200 orders per month) is going through a customer service crisis:

> "Our CS is a complete mess right now. Three of us take turns watching the LINE Official Account, email and Facebook comments, and nobody knows who is responsible for what. Last week a customer said they received a damaged product and sent 5 emails in a row. Nobody replied, and in the end they complained publicly on Facebook, and the screenshots went viral. We need an SOP, but we don't know where to start."

Current team situation:
- CS staff: 3 people (1 full-time + 2 part-time)
- Channels: LINE Official Account, email, Facebook Messenger
- Tools: Google Sheets for manual order tracking, no helpdesk system
- Main products: handmade jewelry and leather goods, average order value NT$800–3,500

---

## Analysis

### Step 1: Identify the root causes

The chaos at Handmade Warehouse comes from three gaps:

1. **No triage mechanism**: three people watch the same inbox at the same time, so duplicated handling and missed messages are both likely
2. **No priority definitions**: a damaged-product complaint (P2) and a "Is this still in stock?" question (P4) are handled at the same speed
3. **No authorization boundaries**: When can someone refund directly? When do they need to ask the boss? Everyone uses a different standard

### Step 2: Apply the three-tier support model

Handmade Warehouse is small, so the founder covers L3 and no dedicated engineer is needed.

| Tier | Applicable situations | Owner | Target resolution time |
|------|---------|-------|------------|
| **L1** | Stock inquiries, order status, exchange instructions, refunds under NT$500 | 2 part-timers | < 10 minutes (LINE), < 2 hours (email) |
| **L2** | Product defect complaints, refunds of NT$500–2,000, cases with more than 3 contacts | 1 full-timer | < 24 hours |
| **L3** | Public negative-review crises, legal disputes, refunds of NT$2,000+ | Founder | Response starts in < 4 hours |

> **IRON LAW applied**: The trigger for L2 is "problem complexity," not "how much the customer spent." Take a customer who bought a NT$900 item and got a serious defect, and a customer who bought a NT$3,500 item and has a simple question. The first should be escalated to L2, and the second can be handled at L1.

### Step 3: Define SLAs (measurable)

| Priority | Example situations | First response | Resolution target |
|--------|---------|---------|---------|
| P1 Critical | Customer received the wrong product, public negative-review crisis | < 30 minutes | < 4 hours |
| P2 High | Damaged product, payment failure, package not received | < 1 hour | < 24 hours |
| P3 Medium | General return/exchange inquiries, product issues | < 4 hours | < 48 hours |
| P4 Low | Stock inquiries, product questions, promotion questions | < 24 hours | < 72 hours |

### Step 4: Apply the LAST Framework to the damaged-product case

For last week's damaged-product complaint, the correct handling would have been:

1. **Listen**: Don't start by explaining who is responsible for shipping. Let the customer finish describing the damage, and ask them to send photos.
2. **Apologize**: "We're so sorry you received a damaged product. This is not the experience we want you to have." (Note: do not say "but we can't control shipping problems.")
3. **Solve**: L1 is authorized to handle it directly. Resend the same product (preferred) or give a full refund, and let the customer choose between the two.
4. **Thank**: "Thank you for telling us about this. We will pass it on to the packaging team so they can improve."

If this case had been handled with LAST in the first email, it would never have reached the public complaint on Facebook.

### Step 5: Set L1 authorization boundaries

To avoid escalating every refund to L2, give L1 clear authorization:

- ✅ **L1 can execute directly**: refunds under NT$500, re-shipping products (order value < NT$1,500), issuing discount codes (value < NT$200)
- ❌ **Must escalate to L2**: refunds of NT$500+, customer requests for compensation, the 3rd or later contact about the same issue

---

## Result

```markdown
# Customer Service SOP：手作倉

## Support Tiers
| Tier | Scope | 人員 | 工具 |
|------|-------|------|------|
| L1 | FAQ、現貨查詢、訂單狀態、NT$500 以下退款、換貨說明 | 兼職 A、兼職 B（輪班） | LINE Official、Gmail、Sheets |
| L2 | 商品瑕疵、NT$500–2,000 退款、複雜投訴、3+ 聯繫案件 | 全職客服 | 同上 + 直接聯繫創辦人 |
| L3 | 公開危機、法律糾紛、NT$2,000+ 退款決策 | 創辦人 | 所有管道 |

## SLA Targets
| 優先級 | 首次回覆 | 解決目標 | 升級對象 |
|--------|---------|---------|---------|
| P1 | < 30 分鐘 | < 4 小時 | 立即通知創辦人 |
| P2 | < 1 小時 | < 24 小時 | L2（全職客服） |
| P3 | < 4 小時 | < 48 小時 | L2（若 L1 > 15 分鐘未解） |
| P4 | < 24 小時 | < 72 小時 | 無需升級 |

## Top 10 聯繫原因（依手作倉商品特性推估）
| # | 原因 | 預估量 % | 處理層 | 有模板？ |
|---|------|---------|--------|---------|
| 1 | 商品現貨查詢 | 30% | L1 | Y |
| 2 | 訂單出貨狀態 | 20% | L1 | Y |
| 3 | 換貨/退貨流程 | 15% | L1 | Y |
| 4 | 商品破損申訴 | 10% | L2 | Y（含照片請求） |
| 5 | 客製化訂單詢問 | 8% | L1→創辦人 | N（轉介） |
| 6 | 付款問題 | 5% | L2 | Y |
| 7 | 包裝/禮盒需求 | 4% | L1 | Y |
| 8 | 活動/折扣碼問題 | 4% | L1 | Y |
| 9 | 未收到商品 | 3% | L2 | Y |
| 10 | 一般讚美/建議 | 1% | L1 | Y（感謝模板） |

## 升級決策流程
```
收到案件
  ↓
L1 判斷優先級
  ├─ P1 → 立即通知創辦人，10 分鐘內回覆客人
  ├─ P2/P3 → L1 嘗試解決
  │     ├─ 15 分鐘內解決 → 結案
  │     ├─ 需要退款 > NT$500 → 升 L2
  │     ├─ 第 3 次聯繫同一問題 → 升 L2 + 標記調查
  │     └─ 客人要求主管 → 5 分鐘內轉 L2
  └─ P4 → 24 小時內回覆，L1 全權處理
```

## Quality Metrics（第一季目標）
| 指標 | 目標 |
|------|------|
| 首次聯繫解決率（FCR） | > 65%（手作品客訴較複雜，初期目標保守） |
| CSAT | > 4.0/5 |
| P2 平均首次回覆時間 | < 45 分鐘 |
| 升級率 | < 25%（待 L1 授權邊界穩定後降至 < 20%） |
| Facebook/Google 公開負評率 | < 0.5% 訂單量 |
```

**Immediate actions (this week):**
1. Assign one primary owner per channel (for example: Part-timer A handles LINE, Part-timer B handles email, and the full-timer coordinates)
2. Create a damaged-product refund template and authorize L1 to handle cases under NT$500 directly
3. Add a "Contact count" column in Google Sheets that automatically turns red on the 3rd contact and escalates the case to L2
