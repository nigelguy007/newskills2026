# Example: Taiwan Payment Integration for a Pet Supplies E-commerce Startup

## Scenario

**Pawsome Taiwan** is a pet supplies e-commerce startup that has just finished product development and plans to launch officially in May 2026. The founder, Lisa, asks:

> "Our target customers are Taiwanese consumers aged 25-45 who own cats and dogs. We expect 300-500 transactions per month, with an average order value of about NT$800-2,000. I need to decide which payment methods to accept, which payment service provider to pick, and roughly how long the integration will take. Our tech team is just one full-stack engineer, and I don't want to make this too complicated."

## Analysis

### Step 1: Confirm the payment method mix

According to the Taiwan e-commerce IRON LAW, at least three payment methods must be supported. Based on Pawsome's customer profile (aged 25-45, mid-to-high spending power), here is the corresponding market distribution:

| Method | Taiwan market share | Fit with Pawsome's customers | Decision |
|------|---------|-----------------|------|
| Credit card | ~45% | High (high card ownership among core customers) | **Include** |
| ATM virtual account | ~15% | Medium (some customers dislike paying by card) | **Include** |
| Convenience store code | ~10% | Medium-low (with an order value of NT$800+, convenience store payment is less common) | **Include** (keep as an option) |
| LINE Pay | ~12% | High (LINE penetration in Taiwan is 95%) | **Include** |
| Pay at pickup (convenience store pickup) | ~8% | Low (pet food and supplies are bulky, so convenience store pickup is less common) | Not included for now |
| JKoPay | ~3% | Low | Not included for now |

**Final selection: credit card + ATM + convenience store code + LINE Pay (4 methods in total)**

---

### Step 2: PSP selection

Pawsome's constraints:
- 300-500 transactions per month, average order value NT$1,200 → monthly transaction volume of about NT$360,000-600,000
- Only one engineer, so the shortest possible integration effort is desired
- Needs credit card, ATM, CVS, and LINE Pay all in one place

| PSP | Monthly fee estimate (500 transactions, average NT$1,200) | Integration difficulty | LINE Pay |
|-----|-------------------------------|---------|----------|
| ECPay (綠界) | Credit card: 2.75% × NT$540,000 = **NT$14,850**; ATM: NT$15 × 150 transactions = **NT$2,250** | Documentation is complete but somewhat dated | ✅ Supported |
| NewebPay (藍新) | Credit card: 2.8% × NT$540,000 = **NT$15,120** | Modern API design | ✅ Supported |
| TapPay | 2.8% × NT$540,000 = **NT$15,120** | Mobile-first | ✅ Native support |

**Recommendation: ECPay (綠界)**

Reasons:
1. It covers credit card, ATM, CVS, and LINE Pay under a single account, so the engineer does not need to integrate with multiple providers
2. It has the most Taiwan e-commerce integration examples, with abundant StackOverflow / GitHub discussion, so troubleshooting costs are low for a one-person engineering team
3. Its monthly fees are NT$270 lower than NewebPay's, saving NT$3,240 per year (the gap is small at this scale, but switching later is painless)

---

### Step 3: Confirm the integration flow

Standard flow (using ECPay as an example):

```
1. Lisa 的後台建立訂單 → 呼叫 ECPay AIO API (CreateTransaction)
2. ECPay 回傳 HTML form（含 CheckMacValue）
3. 前端 auto-submit 表單 → 跳轉至 ECPay 付款頁
4. 消費者選擇付款方式並完成付款
5. ECPay 打 Callback URL（POST）到 Pawsome 後台
6. 後台驗證 CheckMacValue（HMAC-SHA256）→ 更新訂單狀態
7. 回傳 "1|OK" 給 ECPay 確認收到
8. 消費者被導回 Return URL（感謝頁）
```

---

### Step 4: Refund process design

Pawsome's refund policy allows return requests within 7 days:

| Payment method | Refund method | Time | Customer service handling cost |
|---------|---------|------|-----------|
| Credit card | Call the ECPay DoAction (refund API) | 1-7 business days | Low |
| ATM virtual account | **Cannot be refunded automatically**; the customer's bank account number must be collected and the refund sent by manual transfer | 3-7 days | High |
| Convenience store code | **Cannot be refunded automatically**, same as above | 3-7 days | High |
| LINE Pay | Call the LINE Pay Refund API | 1-3 business days | Low |

**Recommendation**: Add a note on the checkout page: "Refunds for ATM/convenience store payments require a bank account number and take 5-7 business days to process," to reduce the gap between customer expectations and reality.

---

### Step 5: Security checklist confirmation

| Item | Pawsome status | Action |
|------|------------|------|
| HTTPS | Needs confirmation | Obtain an SSL certificate (Let's Encrypt is free) |
| CheckMacValue verification | To be implemented | The webhook handler must verify the signature before processing |
| Idempotency | To be designed | Use `TradeNo` as the key; for a duplicate callback, reply "1\|OK" directly without processing again |
| PCI DSS | Not required | Use the ECPay hosted payment page, never handle raw card numbers, so no PCI certification is needed |
| 3D Secure | Enabled by default on ECPay | Keep it on to reduce the risk of fraudulent charges |

---

### Risk reminders

1. **Merchant approval timeline**: An ECPay credit card merchant application takes 1-3 weeks (company registration transcript and bank passbook cover are required). For a May launch, the application must be submitted by **April 10** at the latest.
2. **ATM refund process**: Lisa needs to add a "refund account collection" field to the customer service system (whichever helpdesk is used); otherwise refunds will get stuck in back-and-forth emails.
3. **Sandbox testing**: ECPay's sandbox and production environments use different `MerchantID`, `HashKey`, and `HashIV` values. Be sure to confirm the environment switch is correct before launch, as this is the most common bug on launch day.

---

## Result

```markdown
# Payment Integration Plan: Pawsome Taiwan

## Payment Method Selection
| Method | Include? | PSP | Rationale |
|--------|---------|-----|-----------|
| 信用卡 | Y | 綠界 ECPay | 市佔 45%，客群主力 |
| ATM 虛擬帳號 | Y | 綠界 ECPay | 覆蓋無信用卡族群，NT$15/筆成本可控 |
| 超商代碼 | Y | 綠界 ECPay | 長尾客群保留，同一 PSP 無額外整合成本 |
| LINE Pay | Y | 綠界 ECPay | 台灣 12% 市佔，25-45 歲使用率高 |
| 超取付款 | N | — | 寵物用品體積大，物流不適合超取 |

## PSP Selection
- Provider: 綠界科技 (ECPay)
- Pricing: 信用卡 2.75%；ATM NT$15/筆；CVS NT$25/筆；LINE Pay 2.75%
- Rationale: 單一 PSP 涵蓋所有目標付款方式；社群資源最豐富，適合單人工程師維護

## Integration Plan
| Phase | Task | Timeline |
|-------|------|----------|
| 1 | 送件申請 ECPay 商家帳號（信用卡需公司文件）| 即日起，預計 2 週審核 |
| 2 | 沙箱開發：建立訂單 API、付款頁跳轉 | 1-2 週 |
| 3 | Webhook handler（含 CheckMacValue 驗簽 + idempotency）| 1 週 |
| 4 | 信用卡退款 API + ATM/CVS 人工退款 CS 流程 | 3-4 天 |
| 5 | SSL 確認、環境變數切換正式金鑰、真實小額測試 | 3-4 天 |
| 6 | Go-live（預計 2026-05-05）| 1 天 |

## Refund Process
- **信用卡 / LINE Pay**：透過 ECPay DoAction API 發起退款，1-7 個工作天退回消費者帳戶
- **ATM / 超商代碼**：無法自動退款。客服需向消費者收集銀行帳號（戶名、銀行、帳號），由財務每週二/四手動匯款，退款時間 5-7 個工作天
- **注意**：結帳頁面、訂單確認信需加註 ATM/超商退款說明，避免客訴
```

Skipped: I left the Chinese text inside the code blocks as is, including the "Result" markdown template and the flow steps, because the instructions say to keep code fences unchanged. Say so if you want those translated too.
