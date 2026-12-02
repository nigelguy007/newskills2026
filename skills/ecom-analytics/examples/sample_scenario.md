# Example: Q4 Revenue Decline Diagnosis for the Maternal and Infant Brand "BearNest" (小熊窩)

## Scenario

BearNest (小熊窩) is a mid-to-high-end maternal and infant e-commerce brand in Taiwan, focused on organic cotton bedding and baby skincare products. Marketing director Vivian found that November 2025 revenue was NT$1,820,000 for the month, down 21% from NT$2,310,000 in the same period last year, and nearly 30% short of the Double 11 (雙 11) push target. She asked: "Why did sales drop so much? How should we read our GA4 data?"

GA4 export (2025/11/01–11/30 vs 2024/11/01–11/30):

| Metric | 2025/11 | 2024/11 |
|------|---------|---------|
| Sessions | 48,200 | 44,100 |
| Product Views | 31,330 | 30,870 |
| Add to Cart | 3,856 | 4,939 |
| Begin Checkout | 2,120 | 3,210 |
| Purchase | 910 | 1,287 |
| Revenue | NT$1,820,000 | NT$2,310,000 |
| AOV | NT$2,000 | NT$1,795 |

---

## Analysis

### Phase 1: Traffic Check

Sessions **rose 9.3%** (48,200 vs 44,100), so traffic itself is not the problem. This means ad spend and SEO have not visibly declined, and the problem is not on the acquisition side.

Next, check traffic quality: Product Views / Sessions = 65% vs 70%, a slight drop but not significant. A major deterioration in traffic quality can be ruled out.

> Conclusion: the acquisition stage ✅ is normal, even slightly better than last year.

---

### Phase 2: Conversion Check — Find the Biggest Break Point

Calculate the conversion rate at each layer of the funnel:

| Stage | 2025/11 | 2024/11 | YoY Change |
|------|---------|---------|----------|
| Sessions → Product View | 65.0% | 70.0% | −5.0 pp |
| Product View → Add to Cart | **12.3%** | **16.0%** | **−3.7 pp** ← biggest break point |
| Add to Cart → Checkout | 55.0% | 65.0% | −10.0 pp |
| Checkout → Purchase | 42.9% | 40.1% | +2.8 pp |
| **Overall Conversion** | **1.89%** | **2.92%** | **−1.03 pp** |

**Product View → Add to Cart** fell from 16% to 12.3%, the largest absolute drop of any gate in the whole funnel. There were 1,083 fewer add-to-cart events, and estimating the downstream revenue gap:

1,083 × 55% (ATC→Checkout) × 42.9% (Checkout→Purchase) × NT$2,000 = **about NT$511,000**

This almost fully explains the NT$490,000 revenue gap.

The Checkout → Purchase conversion rate actually rose slightly this year (42.9% vs 40.1%), indicating that the checkout flow and payment experience are fine. AOV also rose from NT$1,795 to NT$2,000 (+11.4%), which rules out product pricing and discounts eroding profit.

> Conclusion: the problem is concentrated at the **product page → add to cart** gate.

---

### Phase 3: Revenue Check

| Metric | 2025/11 | 2024/11 |
|------|---------|---------|
| Revenue per Session | NT$37.8 | NT$52.4 |
| AOV | NT$2,000 | NT$1,795 |
| Orders | 910 | 1,287 |

Revenue per Session fell 27.9%, mainly because the number of orders dropped sharply, not because AOV declined. The rise in AOV may reflect stronger promotion of higher-priced items (bedding sets) and a falling share of sales from lower-priced items (skincare).

> Conclusion: the revenue structure itself is still healthy, but the output per unit of traffic has fallen sharply, and the root cause still lies in the conversion break point.

---

### Phase 4: Root Cause Hypotheses

Product View → Add to Cart worsened during the Double 11 peak season. Combined with the rise in AOV, the likely causes are:

1. **Double 11 promotion design problem**: Last year there may have been single-item discounts or a spend-threshold gift. If this year it was changed to "NT$300 off orders over NT$3,000", the incentive is too weak for hesitant visitors (especially for skincare products with a basket value of NT$1,500–2,000).
2. **Product page A/B test or redesign**: If there was a redesign in early November, it may have affected the willingness to add to cart (recommend breaking down the GA4 `view_item` event by `item_category` to confirm which product category saw its conversion rate fall).
3. **Competitors taking volume**: Competition in Taiwan's organic cotton maternal and infant market has intensified during Double 11. If competitors offered deeper discounts, visitors may have compared prices and left.

---

## Result

```markdown
# E-Commerce Performance Report: 小熊窩 BearNest

## Summary Dashboard
| Metric | 2025/11 | 2024/11 | Change | Status |
|--------|---------|---------|--------|--------|
| Sessions | 48,200 | 44,100 | +9.3% | 🟢 |
| Conversion Rate | 1.89% | 2.92% | −1.03 pp | 🔴 |
| AOV | NT$2,000 | NT$1,795 | +11.4% | 🟢 |
| Revenue | NT$1,820,000 | NT$2,310,000 | −21.2% | 🔴 |

## Funnel Analysis
| Stage | Volume | Rate | Drop-off vs LY | Benchmark |
|-------|--------|------|----------------|-----------|
| Sessions | 48,200 | 100% | — | — |
| Product Views | 31,330 | 65.0% | −5.0 pp | — |
| Add to Cart | 3,856 | 12.3% | **−3.7 pp** | 5–10% |
| Checkout | 2,120 | 55.0% | −10.0 pp | 40–60% of ATC |
| Purchase | 910 | 1.89% | −1.03 pp | 1–3% overall |

## Diagnosis
- Primary issue: **Engagement → Conversion (product page add-to-cart)** — Add to Cart rate fell from 16% to 12.3%
- Root cause: The Double 11 promotion threshold may not be attractive enough to skincare visitors with a basket value of NT$1,500–2,000;
  or the product page redesign affected purchase intent. AOV rose but order count dropped sharply, indicating that promotion of high-priced items worked, but conversion of the core SKUs failed.

## Recommendations
1. **Immediately**: In GA4, break down the `add_to_cart` event by `item_category` to find which
   category's add-to-cart rate dropped the most (skincare vs. bedding).
2. **This month**: Add a low-threshold promotion for the skincare line (e.g. "15% off when you buy any 2 items") to reduce the decision cost for hesitant visitors.
3. **Next month**: Run an A/B test on the product page: add a social review count, a stock countdown, or a "Double 11 add-to-cart instant discount"
   banner, giving visitors a conversion incentive directly on the product page.
4. **Long term**: Build a Revenue per Session by Channel dashboard so that warning signs appear two weeks before Double 11,
   instead of discovering the problem only at the end of the month.
```
