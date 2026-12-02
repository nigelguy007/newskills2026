# Example: Validating a B2B SaaS Procurement Management Tool in Taiwan

## Scenario

**User's question:**

> We are a team of three, all with backgrounds in manufacturing procurement. We found that procurement at small and mid-sized manufacturers is chaotic: they request quotes over LINE, track orders in Excel, and reconcile by hand at month-end. We want to build a procurement management SaaS, but we have already spent two months designing the database schema and back-office architecture. Our investors told us to validate demand first, but we are not sure how to do that, or what we should be validating.

**Background:**
- Already burned NT$120,000 on development (part-time engineers)
- Have not yet talked to any potential customers
- Expect to spend another 4 months before the MVP goes live

---

## Analysis

### Step 1: Identify the Riskiest Assumption

This project rests on many assumptions, but the costliest mistake is building first and testing later. List the assumptions and rank them by risk:

| Assumption | Risk Level | Why It Is Dangerous |
|------------|------------|---------------------|
| Procurement is painful enough that people will pay to fix it | **Very high** | Pain does not necessarily mean willingness to pay |
| The decision maker is the procurement manager, not the owner | **High** | If the B2B buyer is misidentified, the entire go-to-market (GTM) strategy fails |
| A monthly SaaS fee is acceptable | **High** | Small and mid-sized Taiwanese manufacturers tend to prefer one-time purchases or avoid subscriptions |
| The feature set (quoting + tracking + reconciliation) is the right combination | **Medium** | Can be validated through competitor analysis |
| Data can be imported from LINE/Excel | **Low** | A technical problem that can be solved |

**Riskiest assumption: Procurement managers at small and mid-sized manufacturers are willing to pay NT$2,000-5,000/month to cut the time spent on manual reconciliation.**

---

### Step 2: Choose the MVP Type

Pick the cheapest test that fits the nature of the assumption:

- Full-featured product → ❌ 4 months, highest cost, validation comes too late
- Single-feature prototype → ❌ Still takes several weeks to develop
- **Landing Page MVP** → ✅ 3 days, directly tests willingness to pay

**Landing page design decisions:**
- Headline: "Procurement reconciliation from 3 days to 30 minutes" (focused on the biggest pain point)
- Description: screenshots of the three core workflows (Figma mockups)
- CTA: "Pre-order the early-bird plan at NT$1,800/month (sign up now to lock in the offer)"
- Collect: company name, number of employees, email, phone number
- **Key design choice**: Only after the visitor clicks "Pre-order now" do we tell them "We are currently opening limited test slots, and we will contact you within three days." This tests real intent, not just mouse clicks.

---

### Step 3: Build-Measure-Learn Plan

**Cycle 1 (Weeks 1-2)**

| Item | Details |
|------|---------|
| Build | Landing page (Notion + Tally form, no code needed) + 5 LinkedIn articles targeting "procurement management for Taiwanese manufacturing" |
| Outreach channels | 1. Personal LinkedIn posts 2. Taiwanese manufacturing Facebook communities (hardware, plastics, electronic components) 3. Direct cold DMs: companies found by searching 1111/104 for procurement manager job openings |
| Measure | Number of visitors, CTA click rate, form completion rate (including company information), phone answer rate |
| **Success threshold** | Out of 100 visitors, ≥8 complete the form including company name (8% conversion rate) |
| Learn | ≥8 → Cycle 2; <8 → interview 10 visitors to find out why |

**Cycle 2 (Weeks 3-4)**

| Item | Details |
|------|---------|
| Build | Phone interviews with Cycle 1 form submitters (target: 15 calls), plus a "Concierge MVP": manually run one complete reconciliation for 3 pilot manufacturers |
| Measure | Percentage willing to schedule an interview, percentage of pilot manufacturers that complete one full workflow, number willing to prepay after the interview |
| **Success threshold** | ≥3 companies willing to prepay the NT$1,800 first-month fee (a real test of willingness to pay) |
| Learn | ≥3 prepayments → start building features; <3 → evaluate a pivot |

---

### Step 4: Pivot/Persevere Decision Framework

**Decision matrix after 4 weeks:**

| Result | Judgment | Action |
|--------|----------|--------|
| ≥3 prepayments + consistent interview feedback | Persevere | Start building the minimum feature set (reconciliation module only) |
| Interest but no one prepays | Investigate the cause: price? trust? workflow mismatch? | May be a Revenue Model Pivot |
| Interviews reveal the pain point is in "quoting," not "reconciliation" | Problem Pivot | Refocus on the quote comparison feature |
| The decision maker is the owner, not the procurement manager | Customer Segment Pivot | Adjust messaging and the sales path |
| No one fills out the form, no one answers the phone | Consider exiting or redefining the problem entirely | Run in-depth interviews with 20 industry insiders |

---

## Result

```markdown
# Lean Startup Plan: ProcureEasy — 中小製造廠採購管理

## Riskiest Assumption
中小製造廠採購主任願意為「將月底對帳從 3 天縮短至 30 分鐘」
付 NT$1,800/月的 SaaS 訂閱費。

## MVP Design
- Type: Landing Page + Concierge
- What it tests: 付費意願（非只是「有興趣」）
- Build time: 3 天（Landing Page）；2 週（Concierge 試點）
- Success metric: 4 週內取得 ≥3 筆預付款項

## Build-Measure-Learn Plan

| Cycle | Build | Measure | Learn |
|-------|-------|---------|-------|
| 1（Week 1-2） | Landing page + LinkedIn/FB 貼文 + cold DM | 訪客 100 人中表單完成率 ≥8% | 是否有真實需求存在 |
| 2（Week 3-4） | 電話訪問 15 位 + Concierge 服務 3 家試點 | ≥3 筆預付 NT$1,800 | 是否有付費意願 → 決定開發方向 |

## Pivot/Persevere Criteria
- Persevere if: 4 週內達到 3 筆預付，且訪問揭露功能需求集中
- Pivot if: 預付 <3 筆，且訪問揭露痛點在詢價比價（非對帳）
  → Solution Pivot：重新設計功能聚焦詢價模組

## 立即停止的事
- 停止開發資料庫 schema（尚未驗證任何假設）
- 先用 Notion + Tally 建 Landing Page，不寫一行 code
- 4 週後視結果決定是否重啟技術開發
```

**Resource reallocation recommendation:**

| Original Plan | Validation-Phase Plan |
|---------------|-----------------------|
| 4 months of development | 4 weeks of validation |
| NT$240,000 development cost | NT$0 (free landing page tools) |
| Find out whether a market exists only after launch | Know by week 4 whether to continue |

Note: I translated the prose, headings, and table cells, but left the contents of the final markdown code fence in Chinese, since that block is the sample deliverable the tool produces. Your instructions say to translate comments inside code, not code itself. If you want that sample output in English too, say so and I'll translate it.
