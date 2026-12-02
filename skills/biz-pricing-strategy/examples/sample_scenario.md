# Example: Pricing Strategy for a Taiwanese Fitness App Moving from Free to Paid

## Scenario

**Company:** FitFlow (a Taiwanese startup founded in 2023)
**Situation:** FitFlow is an at-home fitness app aimed at Taiwanese users, with 120,000 free users today.
Founder Amy Chen plans to launch a paid tier in Q2 2026, and pressure from investors requires
reaching MRR of NT$5 million by the end of 2026.

**User conversation:**
> "We have 120,000 free users and want to start charging. Our competitor MindBody charges NT$590 a month, but I don't think
> our users will pay that much. I'm planning to price at NT$99/month, which should be low enough, right?"

---

## Analysis

### Step 1: Three Pricing Anchors

**Cost Floor**

| Item | NT$/month/user |
|------|------------|
| AWS hosting + CDN | 8 |
| Video storage (coach classes) | 12 |
| Customer support + amortized labor cost | 15 |
| **Total** | **35** |

→ Cost floor: **NT$35/user/month** (paid tier)

**Competitor Reference**

| Competitor | Monthly fee | Features |
|------|------|------|
| MindBody (international) | NT$590 | Booking gym classes |
| Keep (China, Taiwan edition) | NT$168 | Mainly training plans |
| Nike Training Club | Free | No personalization |
| Local gym app X | NT$299 | Includes live-streamed classes |

→ Market range: NT$168–599, with the mainstream paid price point at **NT$200–350**

**Customer Ceiling**

Amy has an 800-person survey in hand (Van Westendorp four-question method):

| Question | Median result |
|------|-----------|
| "Too expensive, I wouldn't consider it" | NT$450 |
| "Starting to feel expensive, but still acceptable" | NT$280 |
| "A good deal, seems reasonable" | NT$199 |
| "Too cheap, I'd doubt the quality" | NT$59 |

→ **Acceptable range: NT$59–450**, with the optimal price band at **NT$199–280**

---

### Step 2: Choosing a Pricing Method

Amy originally wanted to price at NT$99, but the three anchors reveal problems:

- NT$99 sits near the edge of the customers' "too cheap, I'd get suspicious" floor of NT$59
- Competitor Keep prices at NT$168, so NT$99 would be read by the market as an "inferior product"
- More critically: **it violates the Iron Law** — NT$99 would permanently position FitFlow as a discount app, making future price increases difficult

**Chosen strategy: Freemium + Value-Based Pricing**

FitFlow's core differentiation is AI-personalized workout plans plus local coach videos (not generic international content).
This is quantifiable perceived value, so value-based pricing should be applied, rather than following competitors or cost-plus pricing.

---

### Step 3: Plan Design (Decoy Effect)

Design a three-tier plan structure so that the **Pro plan** becomes the clearly best choice:

| Plan | Monthly fee | Features | Role |
|------|------|------|------|
| **Free** | Free | Basic training library (50 videos), no personalization | Traffic entry point |
| **Pro** | **NT$199/month** | AI workout plans, full library of 800+ videos, progress tracking | **Target plan** |
| **Elite** | NT$399/month | Pro + one online coaching consultation per month (30 min) | Anchor + premium tier |

**Psychological pricing techniques:**
- Charm pricing: NT$199, NT$399 (rather than 200/400)
- Decoy effect: Elite at NT$399 makes Pro at NT$199 look like a great deal
- Annual billing discount: Pro annual plan NT$1,788 (equivalent to NT$149/month, saving 25%) → boosts LTV

---

### Step 4: Sensitivity Analysis

Assumed paid-conversion scenarios (based on the existing 120,000 free users):

| Scenario | Conversion rate | Paying users | ARPU | MRR | Reaches NT$5M target? |
|------|--------|---------|------|-----|-----------------|
| Conservative (Pro only) | 3% | 3,600 | NT$199 | NT$717,000 | ✗ |
| Baseline (Pro 80% + Elite 20%) | 5% | 6,000 | NT$239 | NT$1,434,000 | ✗ (needs growth) |
| Aggressive (same + annual-plan promotion) | 8% | 9,600 | NT$255* | NT$2,448,000 | Needs Q3 acceleration |

> *When annual subscribers make up 40%, monthly average ARPU rises slightly (cash flow)

→ Conclusion: Pricing at NT$199 is correct, but **the NT$5M MRR target needs to be met through new user acquisition (MAU growth),
not through price cuts**. Even if every user converted, Amy's original NT$99 plan would cap MRR at NT$1,188,000.

---

## Result

```markdown
# Pricing Strategy: FitFlow 付費版（2026 Q2 上市）

## Three Anchors
- Cost floor: NT$35/用戶/月（主機 + 影片儲存 + 客服）
- Competitor reference: NT$168–599（主流帶 NT$199–350）
- Customer ceiling: NT$280（Van Westendorp 最佳定價帶上限）

## Recommended Approach
**Value-Based + Decoy Effect（三層 Freemium）**
FitFlow 的 AI 個人化是可感知的差異化價值，不應用成本加成或跟競品削價。

## Price Points
- Free：NT$0（保留免費用戶基礎，維持網路效應）
- Pro：NT$199/月（目標方案）；年繳 NT$1,788
- Elite：NT$399/月（錨點 + 高端教練服務）

預期 Pro 毛利：(199 - 35) / 199 = **82%**
定位訊號：「專業但親民的本土健身夥伴」，非折扣品牌

## Psychological Techniques Applied
- Charm pricing：199、399（感知低於整數）
- Decoy effect：Elite NT$399 讓 Pro 顯得划算
- 年繳折扣：NT$1,788（鎖定用戶、提升 LTV）

## Sensitivity Analysis
| Price Point | Est. 轉換率 | 付費用戶 | MRR | 風險 |
|------------|------------|---------|-----|------|
| NT$99（Amy 原提案） | 15% | 18,000 | NT$1,782,000 | 品牌定位損傷，難以回頭 |
| NT$199（建議） | 5–8% | 6,000–9,600 | NT$1.4–2.4M | 需搭配用戶成長計畫 |
| NT$299 | 3% | 3,600 | NT$1,076,000 | 轉換率太低，天花板受限 |

## Monitoring Plan
- 審查頻率：每月（上線後前三個月每兩週）
- 關鍵指標：Free→Pro 轉換率、Pro→Elite 升級率、年繳比例、Churn rate
- 警示線：月 Churn > 8% → 調查是否為價格問題或功能缺口
```

**One-line advice for Amy:**
NT$99 isn't "low enough" — it's a signal that damages the brand, and even at 100% conversion it wouldn't reach
the investors' target. NT$199 combined with aggressive user growth is the right path.
