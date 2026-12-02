# Example: Content SEO Planning Before a New Feature Launch at a Taiwanese SaaS Company

## Scenario

**Company:** Flowdesk, a Taiwan-based B2B SaaS company whose main product is a CRM system for small and medium-sized businesses (SMBs)
**Situation:** Vivian, the marketing lead, is about to launch a new feature, "Automated Follow-up Sequences," in Q2 2026. She wants to build organic search traffic starting 6 weeks before launch, targeting Taiwanese SMB owners and sales managers.

**Vivian's question:**
> I want to write content around "sales automation," but I don't know which keyword to start with, and I'm not sure whether I should write one big article or several. The Flowdesk website's DR is around 28, and we haven't done any serious SEO before.

---

## Analysis

### Phase 1: Input Validation — Seed Keyword Collection

Starting from Vivian's direction, compile a seed keyword list and supplement it with tool data (SEMrush / Ahrefs):

| Seed keyword | Monthly search volume (TW) | KD |
|---|---|---|
| 業務自動化 (sales process automation) | 1,200 | 42 |
| 銷售自動化 (sales automation) | 880 | 38 |
| email 行銷自動化 (email marketing automation) | 2,400 | 35 |
| CRM 自動化 (CRM automation) | 590 | 44 |
| 跟進客戶自動化 (customer follow-up automation) | 320 | 28 |
| 業務流程自動化工具 (sales workflow automation tools) | 260 | 31 |
| 自動回覆客戶訊息 (auto-reply to customer messages) | 1,800 | 29 |

**Gate passed:** There is volume and intent, but the real intent needs to be verified against the SERP before choosing a target.

---

### Phase 2: Core Algorithm

#### Step 1 — Keyword Clustering (Intent Clustering)

Group the keywords above by intent:

**Cluster A: Tool comparison (Commercial Investigation)**
- email marketing automation, CRM automation, sales automation tool comparisons

**Cluster B: How-to learning (Informational)**
- customer follow-up automation, sales workflow automation, how to set up automated follow-ups

**Cluster C: Immediate need (Navigational/Transactional)**
- auto-reply to customer messages (leans toward Line/Messenger scenarios, weakly related to CRM)

→ **Cluster C excluded**: SERP results are mostly tutorials on Line Official Accounts, which don't match the Flowdesk product.

---

#### Step 2 — SERP Analysis (Reviewing the Top 10)

**Target: "email 行銷自動化" (email marketing automation) (2,400 monthly searches, KD 35)**

Observed formats among the top 10 SERP results:
- 7 are How-to guides of the "what is / how to use" kind (2,000–3,500 words)
- 2 are tool comparisons (Mailchimp vs ActiveCampaign vs local tools)
- 1 is an official product page

**SERP verdict: dominant intent = Informational (with a secondary commercial intent)**

Subtopics that must be covered (extracted from SERP PAA / H2 structures):
1. What email marketing automation is
2. Differences between automated sequences and one-off sends
3. How to set up your first automated sequence (steps)
4. Trigger settings (joining a list, opening an email, clicking)
5. Use cases and tool recommendations for Taiwanese SMBs

---

#### Step 3 — Content Gap Analysis

The competitor Febno CRM has an article, "Introduction to CRM Automation," but it doesn't cover "sequence setup steps," and it was published in 2023 and hasn't been updated. **Opportunity:** freshness + more in-depth how-to guidance.

The Flowdesk site is currently empty: no /blog articles cover the "automation" keyword cluster.

---

#### Step 4 — Content Strategy Decision

Going straight after KD 35+ with a new DR 28 site is high-risk. Strategy:

1. **Main article (Pillar):** "How Do You Automate Customer Follow-ups? 5 Steps to Set Up Your First Sequence"
   - Primary keyword: 跟進客戶自動化 (customer follow-up automation) (KD 28, 320 monthly searches)
   - Secondary coverage: sales automation, CRM follow-up
   - Long-tail terms can rank quickly and build on-site authority

2. **Supporting article (Spoke):** "The Complete Guide to Email Marketing Automation"
   - Primary keyword: email 行銷自動化 (email marketing automation) (KD 35, 2,400 monthly searches)
   - Internal links point to the Pillar article + the Flowdesk feature page

**Answer: write two articles first, not one big one.** Use a Pillar-Spoke structure with internal links between them to avoid keyword cannibalization (the Pillar targets how-to queries, the Spoke targets awareness queries).

---

#### Step 5 — On-Page Optimization Spec (using the Pillar article as the example)

```
Title: 跟進客戶自動化怎麼做？5 步驟設定 CRM 自動序列（2026）
→ Primary keyword placed first, with the year to signal timeliness

Meta Description: 手動追蹤客戶太累？本文帶你用 CRM 設定自動跟進序列，
從觸發條件到郵件內容一次搞定，台灣中小企業適用。（148 字）

H1: 跟進客戶自動化：5 步驟建立你的第一條業務序列
H2 structure:
  - 為什麼手動跟進會讓你漏掉 60% 潛在客戶
  - 什麼是「跟進序列」？和群發信有什麼不同
  - 步驟一：定義觸發條件（填表單 / 試用到期 / 未開信）
  - 步驟二：規劃序列節點與時間間隔
  - 步驟三：撰寫每封信的核心訊息
  - 步驟四：在 CRM 設定自動化規則
  - 步驟五：追蹤開信率與回覆率，優化序列
  - 常見問題：自動化序列會不會太像機器人？

Internal links: 5 (→ email marketing automation guide, → Flowdesk feature page x2, → lead management, → CRM introduction)
Image alt: "CRM 跟進序列設定介面截圖", "自動化序列流程圖"
```

(English gloss of the Title: "How do you automate customer follow-ups? 5 steps to set up an automated CRM sequence (2026)". Meta Description: "Tired of tracking customers manually? This article shows you how to set up an automated follow-up sequence in your CRM, covering everything from trigger conditions to email content, suited to Taiwanese SMBs." (148 characters). H1: "Customer follow-up automation: 5 steps to build your first sales sequence". H2s: Why manual follow-up makes you miss 60% of potential customers / What is a "follow-up sequence"? How is it different from a mass email? / Step 1: Define trigger conditions (form submitted / trial expiring / email unopened) / Step 2: Plan sequence nodes and time intervals / Step 3: Write the core message of each email / Step 4: Set up automation rules in your CRM / Step 5: Track open rate and reply rate, and optimize the sequence / FAQ: Will an automated sequence feel too robotic? Image alt text: "Screenshot of the CRM follow-up sequence setup interface", "Automated sequence flowchart".)

---

### Phase 3: Verification Checklist

- [x] Title contains the primary keyword, placed first
- [x] Intent matches the SERP (Informational + how-to steps)
- [x] Covers all subtopics derived from the SERP
- [x] The two articles' primary keywords do not overlap (no cannibalization)
- [x] Internal link structure is complete
- [ ] ~~Content freshness~~ → The article hasn't been written yet; set a 6-month review reminder after launch

---

## Result

### Content Brief — Pillar Article

```json
{
  "content_brief": {
    "primary_keyword": "跟進客戶自動化",
    "intent": "informational",
    "format": "how-to guide",
    "target_word_count": 2200,
    "subtopics": [
      "手動跟進的痛點與漏單風險",
      "跟進序列 vs 群發信差異",
      "觸發條件設定（5 種常見觸發）",
      "序列節點規劃與時間間隔建議",
      "CRM 設定操作步驟",
      "效果追蹤指標（開信率、回覆率、轉換率）"
    ]
  },
  "optimization": {
    "title": "跟進客戶自動化怎麼做？5 步驟設定 CRM 自動序列（2026）",
    "meta_description": "手動追蹤客戶太累？本文帶你用 CRM 設定自動跟進序列，從觸發條件到郵件內容一次搞定，台灣中小企業適用。",
    "h2_structure": [
      "為什麼手動跟進會讓你漏掉潛在客戶",
      "什麼是跟進序列？和群發信有什麼不同",
      "步驟一：定義觸發條件",
      "步驟二：規劃序列節點與時間間隔",
      "步驟三：撰寫每封信的核心訊息",
      "步驟四：在 CRM 設定自動化規則",
      "步驟五：追蹤與優化序列效果",
      "常見問題"
    ],
    "internal_links": 5
  },
  "metadata": {
    "search_volume": 320,
    "keyword_difficulty": 28,
    "estimated_ranking_timeline": "8–12 週（DR 28 站）",
    "content_freshness_review": "2026-10-10"
  }
}
```

(The brief's subtopics, in order: pain points of manual follow-up and the risk of lost deals / follow-up sequences vs. mass emails / trigger settings (5 common triggers) / sequence node planning and recommended time intervals / CRM setup steps / performance tracking metrics (open rate, reply rate, conversion rate). The `estimated_ranking_timeline` is "8–12 weeks (DR 28 site)".)

### Recommended Execution Priority

| Priority | Article | Primary KW | KD | Estimated delivery week |
|---|---|---|---|---|
| 1 | Customer follow-up automation in 5 steps (Pillar) | 跟進客戶自動化 | 28 | W1 |
| 2 | Complete guide to email marketing automation (Spoke) | email 行銷自動化 | 35 | W3 |

> **Note:** A KD of 35 for the Spoke article is still challenging for a DR 28 site. We recommend first earning 2–4 external backlinks after the Pillar goes live, and only then pushing the Spoke article, to improve its competitiveness.
