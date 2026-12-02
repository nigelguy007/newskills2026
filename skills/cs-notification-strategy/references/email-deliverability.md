# Email Deliverability

> This document supplements the "Email deliverability optimization" aspect of the `cs-notification-strategy` SKILL.md.
> It focuses on DNS authentication setup, sender reputation, content filtering, and the bounce-handling process.

---

## Why Deliverability Is More Fundamental Than Open Rate

Open rate measures how many recipients open a message, but only if the message reaches the inbox in the first place. If a message lands in spam or is blocked,
the open rate is always 0.

```
Deliverability Rate = successfully delivered / send attempts
Inbox Placement Rate = delivered to inbox / successfully delivered

Measure both; neither is optional.
```

Industry standards:
- Deliverability Rate ≥ 95% (otherwise ESPs (email service providers) may throttle you)
- Inbox Placement Rate ≥ 85% (below this, investigate immediately)

---

## The DNS Authentication Trio: SPF, DKIM, DMARC

If any one of these is missing, major mailbox providers (Gmail, Outlook) will lower their trust score for you.

### SPF (Sender Policy Framework)

Declare in a DNS TXT record which IPs are allowed to send mail using your domain.

**Example format**:
```
v=spf1 include:sendgrid.net include:amazonses.com ~all
```

| Ending | Meaning |
|---------|------|
| `-all` | Hard fail: reject any IP not in the list |
| `~all` | Soft fail: mark as suspicious but do not reject outright (recommended at the start) |
| `?all` | Neutral: equivalent to having no SPF; not recommended |

**Pitfall**: SPF has a limit of 10 DNS lookups (each include and redirect counts as one). Beyond 10 lookups,
validation fails outright. Use `mxtoolbox.com/spf` or `dmarcian.com/spf-survey` to count the actual number of lookups.

### DKIM (DomainKeys Identified Mail)

The ESP signs each message with a private key, and the receiving side verifies it using the public key in DNS.

1. Generate a DKIM key pair in the ESP dashboard
2. Publish the public key as a DNS TXT record:
   ```
   selector._domainkey.yourdomain.com  TXT  "v=DKIM1; k=rsa; p=<公鑰>"
   ```
3. Use a **2048-bit** key length (1024-bit is now considered insufficient by major mailbox providers)

**Verification command**:
```bash
dig TXT selector._domainkey.yourdomain.com
```

### DMARC (Domain-based Message Authentication, Reporting & Conformance)

Defines the policy for handling messages that fail SPF/DKIM validation, and sets the email address for reports.

**Recommended gradual rollout**:
```
# 第 1 階段：監控模式（收 report，不阻擋）
v=DMARC1; p=none; rua=mailto:dmarc-reports@yourdomain.com; pct=100

# 第 2 階段：隔離模式（SPF/DKIM 失敗進垃圾桶）
v=DMARC1; p=quarantine; rua=mailto:dmarc-reports@yourdomain.com; pct=25

# 第 3 階段：完整執行
v=DMARC1; p=reject; rua=mailto:dmarc-reports@yourdomain.com; pct=100
```

Never skip the `p=none` monitoring phase. Going straight to `p=reject` can wrongly block legitimate mail sent on your behalf by third parties
(such as CRM and customer support systems).

### One-Time Checklist

```
□ SPF record exists and lookup count ≤ 10
□ DKIM is 2048-bit and the public key is published in DNS
□ DMARC is configured and rua reports are being received
□ Someone reads the weekly DMARC reports (otherwise setting it up is the same as not setting it up)
□ Return-Path domain matches the From domain (avoids alignment failures)
```

---

## Sender Reputation

Reputation has three dimensions: IP reputation, domain reputation, and content reputation.

### IP Reputation

| Behavior | Effect on IP reputation |
|------|---------------|
| High bounce rate (> 5%) | Severely negative; ESPs may block the IP |
| High complaint rate (> 0.1%) | Severely negative |
| Sudden large-volume sending (IP warming not done) | Moderately negative |
| Long-term stable sending, low bounces, low complaints | Positive accumulation |

**IP warming schedule (for a new IP or an IP that has not sent for a long time)**:

```
第 1 天：    200 封
第 2 天：    500 封
第 3 天：  1,000 封
第 4 天：  2,000 封
第 5 天：  5,000 封
第 6 天： 10,000 封
第 7 天： 20,000 封
第 2 週：每日翻倍，直到目標量
```

Principle: if the bounce rate in any tier exceeds 2%, stop increasing volume and clean the list before continuing.

### Domain Reputation (More Durable Than IP Reputation)

Gmail and Outlook have both raised the weight of domain reputation to equal to, or even higher than, that of IP reputation.
Domain reputation does not reset when you change IPs.

Core behaviors that improve domain reputation:
1. Send only to users who have given **explicit opt-in**
2. Keep the **unsubscribe mechanism working** (1-click unsubscribe, mandatory for Gmail since 2024)
3. User **engagement with your emails** (opens, clicks) is the strongest positive signal

### Monitoring Tools

| Tool | Purpose | Cost |
|------|------|------|
| Google Postmaster Tools | Gmail IP/domain reputation, spam rate | Free |
| Microsoft SNDS | Outlook/Hotmail IP status | Free |
| MXToolbox | Combined DNS and blacklist checks | Free/paid |
| GlockApps / Litmus | Actual inbox placement testing | Paid |

**Must do**: Watch the "spam rate" field in Google Postmaster Tools. Gmail's official requirement is
**< 0.10%**, and above 0.30% your mail starts landing in spam at scale.

---

## List Hygiene

A poor list is the most common destroyer of deliverability.

### Bounce Categories and Handling

```
Hard Bounce（永久無法投遞）
  └─ 原因：地址不存在、domain 不存在
  └─ 處理：立即從名單移除，永不重試

Soft Bounce（暫時無法投遞）
  └─ 原因：信箱滿、伺服器暫時拒收
  └─ 處理：重試 3 次（間隔 24h），仍失敗後移除

Complaint（用戶按「這是垃圾郵件」）
  └─ 處理：立即退訂，永不再發行銷信
  └─ 工具：設定 Feedback Loop（FBL）接收投訴通知
```

**Bounce rate thresholds**:

| Bounce rate | Status | Action |
|-------|------|------|
| < 2% | Healthy | Maintain the status quo |
| 2–5% | Warning | Clean out inactive contacts |
| > 5% | Dangerous | Pause sending and clean the list |
| > 10% | Critical | The ESP may suspend your account |

### Re-engagement Flow

For users who have **not opened an email in 90 days**, run the following flow before cleaning them out:

```
第 1 封（第 0 天）：「我們想念你」— 主題吸引人，突顯用戶利益
第 2 封（第 7 天）：提供具體好處（折扣、新功能）
第 3 封（第 14 天）：「這是最後一封，不想收請按此退訂」

三封都無反應 → 從主動行銷名單移除
```

**Do not** force sends to a dead list. Every send consumes domain reputation.

---

## Content Filtering: Avoiding Spam Classification

### High-Risk Content Patterns

| Pattern | Description |
|------|------|
| All-caps subject lines | `FREE SHIPPING TODAY!!!` |
| Too many exclamation marks | Ending every sentence with `!` |
| Spam keywords | `click here`, `earn money`, `winner`, `guaranteed` |
| Image share > 80% | Too little text, so filters cannot judge the content |
| Missing plain-text version | HTML only, with no plain-text fallback |
| Hidden text | White text on a white background (used for keyword stuffing) |
| Link shorteners | Services like bit.ly are heavily abused and have poor reputation |

### Recommended HTML Structure

```html
<!-- 圖文比例建議：60% 文字 / 40% 圖片 -->
<!-- 主要 CTA 用文字按鈕，不要純圖片 -->
<!-- 每封信只有 1-2 個 CTA，不要超連結氾濫 -->

<table width="600" cellpadding="0" cellspacing="0">
  <tr>
    <td style="font-family: Arial, sans-serif; font-size: 16px; color: #333333;">
      <!-- 正文放在這裡 -->
    </td>
  </tr>
  <tr>
    <td>
      <!-- 1-click unsubscribe 必須存在 -->
      <a href="{unsubscribe_url}">退訂</a>
    </td>
  </tr>
</table>
```

### Gmail's 2024 Requirements (Bulk Senders > 5,000/Day)

1. At least one of **SPF or DKIM** must pass (both passing is better)
2. **DMARC** policy of at least `p=none`
3. **1-click unsubscribe** (RFC 8058, `List-Unsubscribe-Post` header)
4. Unsubscribes take effect **within 48 hours**
5. Keep the spam rate **< 0.10%**

```
List-Unsubscribe: <https://yourdomain.com/unsubscribe?token={token}>
List-Unsubscribe-Post: List-Unsubscribe=One-Click
```

---

## ESP Selection and Configuration Considerations

| ESP | Best for | Taiwan support |
|-----|---------|-----------|
| SendGrid | Mixed high-volume marketing and transactional email | Has a Taiwan IP pool |
| Amazon SES | Low cost, high volume, self-managed reputation | Requires you to do your own IP warming |
| Mailchimp | Small and mid-sized marketing, friendly interface | No Taiwan IP, slightly slower |
| Postmark | Focused on transactional email, excellent reputation | Good, low latency |

**Send transactional and marketing email separately** (different IPs, different subdomains).
Reason: a drop in marketing reputation should not affect high-priority transactional email such as order confirmations and password resets.

```
行銷信：  marketing.yourdomain.com
交易信：  mail.yourdomain.com 或 transactional.yourdomain.com
```

---

## Quick Diagnostic Flow

When you hit a deliverability problem, investigate in this order:

```
1. 確認 DNS 認證
   └─ SPF/DKIM/DMARC 是否全部通過？
   └─ 工具：mail-tester.com 發一封測試信，看分數和報告

2. 確認是否在黑名單
   └─ mxtoolbox.com/blacklists.aspx
   └─ 若在黑名單：申請移除，同時找出被列入原因

3. 查看 Google Postmaster Tools
   └─ Domain/IP 信譽是否為 HIGH？
   └─ 垃圾郵件率是否 < 0.10%？

4. 確認退信率
   └─ 過去 30 天 Hard Bounce > 2%？ → 清理名單
   └─ 過去 30 天 Complaint > 0.10%？ → 降低頻率，改善內容

5. 測試 Inbox Placement
   └─ GlockApps 或 Mail-Tester 實際投遞測試
   └─ 確認哪些 ESP（Gmail/Outlook/Yahoo）有問題

6. 內容審查
   └─ 用 SpamAssassin 或 mail-tester.com 檢查 Spam Score
   └─ 目標：< 3.0 分（滿分 10，越低越好）
```

---

## Quick Reference Numbers

| Metric | Healthy | Warning | Dangerous |
|------|--------|--------|--------|
| Deliverability Rate | ≥ 98% | 95–97% | < 95% |
| Inbox Placement Rate | ≥ 90% | 85–89% | < 85% |
| Hard Bounce Rate | < 1% | 1–2% | > 2% |
| Spam Complaint Rate | < 0.05% | 0.05–0.10% | > 0.10% |
| Unsubscribe Rate/send | < 0.2% | 0.2–0.5% | > 0.5% |
| SpamAssassin Score | < 2.0 | 2.0–3.0 | > 3.0 |
