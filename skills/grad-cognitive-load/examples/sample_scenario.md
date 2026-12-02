# Example: SaaS Onboarding Tutorial Overhaul at Finlink

## Scenario

Finlink is a B2B finance integration SaaS. Its product connects ERP systems, bank APIs and accounting systems. Product manager Priya comes with the following problem:

> "Our new users' Day-7 activation rate is only 23%, but the product itself isn't complicated. The top issue in our support tickets is: 'I read the docs and still don't know how to set up my first Integration.' Our onboarding docs have images, videos and step lists, and they feel pretty rich already. Why are they still not working?"

Priya shared the structure of the existing onboarding flow:

- **Page 1**: Intro page with a 3-minute product overview video (narration + synchronized captions)
- **Page 2**: A 12-step setup checklist, each step with a screenshot; the screenshot captions sit in the right sidebar of the page
- **Page 3**: API key generation tutorial; the explanatory text and the screenshots of the matching fields are placed separately (text above, screenshot below)
- **Page 4**: "Advanced settings" (webhook, retry policy, rate limit), combined on the same page as the basic settings
- **Page 5**: Common error troubleshooting, with 8 error code descriptions, each listing 3–5 possible causes

Target users: finance department administrative staff who have ERP operating experience but **no** API or integration development background.

---

## Analysis

### Step 1 — Analyze Element Interactivity (Intrinsic Load)

The core task of setting up a first Finlink Integration includes the following elements that must be **understood simultaneously**:

| Element | Description |
|------|------|
| Purpose of the API key | Why it is needed, where it is stored |
| Source system (ERP) credentials | How to obtain them, which field they map to |
| Target system (bank/accounting) credentials | Same as above |
| Integration type selection | Real-time vs batch vs webhook |
| Field mapping logic | Semantic correspondence from source fields to target fields |

These 5 groups of elements depend on one another (for example: without understanding the purpose of the API key, one cannot correctly fill in the credential fields). This is **high element interactivity**, so the intrinsic load is already high on its own.

**Conclusion**: Intrinsic load = High. The design should not add any unnecessary burden, and it needs a worked example to reduce the load on novices.

---

### Step 2 — Extraneous Cognitive Load Audit

| Source | Present? | Severity | Description |
|------|----------|--------|------|
| Split attention | **Yes** | **High** | Pages 2 and 3: screenshots and explanatory text are spatially separated, so users must glance back and forth between areas of the screen to integrate them |
| Redundancy | **Yes** | High | Page 1: narration and synchronized captions convey exactly the same content, occupying both channels with no complementary benefit |
| Transient information | **Yes** | Med | The 3-minute video has no pause points; once information disappears, details cannot be revisited |
| Expertise reversal | **No** | — | The target audience is novices, so step-by-step guidance is appropriate |
| Seductive details | **Yes** | High | Page 4: webhook/retry policy are unnecessary for completing the first Integration, yet are presented on the same page as the basic settings |
| Premature interactivity (premature load) | **Yes** | High | The 8 error codes on page 5 appear before users have finished setup, forming an abstract list with nothing to anchor it to |

**Biggest problems**: The split-attention effect on pages 2 and 3, plus the seductive details on page 4, are expected to consume most of the working memory (WM) capacity.

---

### Step 3 — Load Budget Estimate

```
Intrinsic load:   High (5 highly interactive elements, novices have no existing schema)
Extraneous load:  High (split-attention × 2 pages + redundancy + seductive details)
Germane load:     Nearly zero (no worked example, no self-explanation mechanism)
────────────────────────────────────────
Estimated total load:       Exceeds WM capacity
Room for reduction:         Extraneous load is high (a design flaw, controllable)
```

This explains why "having both images and text" is still ineffective: extraneous load exhausts WM, leaving no remaining capacity for schema construction.

---

### Step 4 — Redesign Recommendations

**A. Eliminate split attention (highest priority)**
- Pages 2 and 3: Annotate the explanatory text directly on the screenshots (callout labels), rather than placing it in a sidebar or in a paragraph above
- For the API key field: circle it with a red box inside the screenshot and attach inline text, rather than starting a separate descriptive paragraph

**B. Remove the redundant channel**
- Page 1 video: choose either narration or captions, not both; we recommend keeping the narration, removing the duplicate captions, and emphasizing key points with **keyword title cards** (complementary rather than repetitive)

**C. Segmenting and setting learning gates**

Re-paginate:

| New page | Content | Corresponding load strategy |
|------|------|-------------|
| Page 1 | Worked example: demonstrate setting up a complete Integration using Acme Corp (default values only) | Reduce intrinsic load |
| Page 2 | User hands-on: follow a guided checklist to complete their first Integration (same repeated structure) | Fading + schema transfer |
| Page 3 | Advanced settings (webhook/retry policy) — **unlocked only after completing Page 2** | Eliminate seductive details |
| Page 4 | Error troubleshooting — shows only the 2–3 error codes relevant to the user's current setup | Contextualized, reduces extraneous load |

**D. Add Germane Load design**
- After each step is completed, add a collapsible "Why do it this way?" explanation of one sentence to encourage self-explanation
- Between the worked example and the user's own practice, add a question: "Which Integration type did Acme use? Which one should your case use, and why?"

---

## Result

```markdown
## Cognitive Load Analysis: Finlink Onboarding Tutorial

### Intrinsic Load Assessment
- Element interactivity: High
- Key interacting elements: API key 用途、來源系統憑證、目標系統憑證、Integration 類型選擇、欄位對映邏輯（5 組相依元素）
- Learner expertise level: Novice（有 ERP 操作背景，無 API 整合經驗）

### Extraneous Load Audit
| Source | Present? | Severity | Fix |
|--------|----------|----------|-----|
| Split-attention | Yes | High | 說明文字改為截圖內嵌 callout 標籤 |
| Redundancy | Yes | High | 影片字幕移除，改為關鍵詞標題卡 |
| Transient info | Yes | Med | 影片加入章節標記，可跳轉回放 |
| Seductive details | Yes | High | 進階設定移至獨立頁，完成基礎設定後解鎖 |
| Expertise reversal | No | — | 不適用（受眾為新手） |

### Load Budget
- 估算總負荷: Exceeding capacity（extraneous 為主因）
- Extraneous 削減潛力: High（全為設計缺陷，可完全修正）

### Redesign Recommendations
1. **最高優先**：第 2、3 頁截圖改為內嵌 callout，消除分割注意力；預計可釋放最大 WM 容量
2. **分頁策略**：加入 Acme Corp worked example 作為頁 1，原 12 步驟清單改為 fading 練習（頁 2）；進階設定與錯誤排查分離至後續頁面並設解鎖條件
3. **Germane load 啟動**：在 worked example 與實作間插入結構比較問題，促進 schema 遷移而非單純步驟模仿
```

**Expected effect**: Based on the average effect size of split-attention corrections in Sweller's research (d ≈ 0.6–0.9), eliminating split attention alone should significantly improve first-time setup completion rates. Adding the worked example + fading, a reasonable Day-7 activation target is 40–50% (to be validated with A/B testing).
