# Example: Is Deliberate IPO Underpricing by Macronix Semiconductor a Credible Signal?

## Scenario

WanHong Semiconductor (WHS; a fictitious company based on Macronix) plans to list on the Taiwan Stock Exchange in Q2 2026. The underwriters' internal valuation range is NT$120–140 per share, but management wants to price the IPO at NT$95 per share, expecting the first-day closing price to land between NT$130 and NT$145.

The company's CFO proposes to the board: "We are deliberately underpricing the IPO by 30% to signal the company's quality to the market." An outside director asks: "Can deliberately leaving money on the table really make institutional investors trust us? Or are we just giving up underwriting proceeds for nothing?"

Analyze whether this underpricing strategy constitutes a credible signal, and assess its equilibrium type.

---

## Analysis

### Step 1 — Identify the Information Asymmetry and the Parties

| Role | Identity | Private Information |
|------|------|----------|
| Sender | WHS management | True foundry yield (92%), an undisclosed Samsung order, capacity utilization forecast for the next 18 months |
| Receiver | Institutional investors (institutional placement), retail investors | Can see only the public prospectus; cannot verify the accuracy of the yield figure |

**Key decision**: During bookbuilding, institutional investors must decide whether to subscribe and at what price to bid. If they overestimate WHS's quality, they lose money when the share price later falls; if they underestimate it, they miss out on returns.

---

### Step 2 — Identify the Signal and Its Cost Structure

**Signal**: IPO price of NT$95 (a discount of about 32% relative to the underwriters' median valuation of NT$130)

**Cost calculation**:

- Shares in this public offering: 80 million
- Discount cost = (NT$130 − NT$95) × 80,000,000 = **NT$2.8 billion**
- Equivalent to 21.5% of the total valuation

**Differential cost principle (Single-Crossing Property)**:

| Company Type | Cost of First-Day Underpricing | Later Benefits from SEO / Higher Share Price |
|----------|-------------|---------------------------|
| High quality (WHS: 92% yield, Samsung order) | NT$2.8 billion (affordable; recouped through a future SEO premium) | Refinancing at NT$160+ in the next 12–18 months, with a positive net benefit |
| Low quality (75% yield, no major customers) | NT$2.8 billion (hard to bear; the share price will not recover) | A later SEO at a high premium is impossible, so the net benefit is negative |

**Conclusion**: For a low-quality firm, the cost of mimicking this signal exceeds the benefit → the differential cost condition holds.

---

### Step 3 — Assess the Equilibrium Type

**Feasibility test for a Separating Equilibrium**:

1. **High-quality firm's strategy**: Underprice → first-day price jump → build reputation → run an SEO at NT$165 twelve months later
2. **Low-quality firm's strategy**: If it mimics the underpricing, the NT$2.8 billion discount cost cannot be recouped through a later share price recovery (because the fundamentals do not support it) → it will not mimic

**Equilibrium verdict**: A separating equilibrium holds. High-quality firms signal; low-quality firms do not (they price near valuation or do not list).

**Stability assessment**:

- If institutional investors know that underpricing is itself a signal, they will subscribe aggressively → first-day price jump → the signal is reinforced
- Risk: If the market falls into a herding effect in which "all companies underprice," the cost of signaling escalates in a race, and the outcome may degrade into a pooling equilibrium

---

### Step 4 — Signal Credibility Checklist

| Signal Credibility Condition | Assessment |
|--------------|------|
| Observable by the receiver? | ✅ Yes — the IPO price is public, and the first-day gain is visible to everyone |
| Costly to the sender? | ✅ Yes — the NT$2.8 billion discount directly reduces underwriting proceeds |
| More costly for low-quality firms? | ✅ Yes — low-quality firms cannot recoup the discount through later financing |
| Hard to fake? | ⚠️ Conditional — underpricing itself is easy to imitate, but if the share price does not hold up afterward, fakers will be exposed |

**Overall verdict**: **Credible signal**, but its credibility depends on a verification mechanism, namely the later share price performance.

---

## Result

## Signaling Analysis: Macronix Semiconductor IPO Underpricing Strategy

### Information Structure
- Sender: WHS management, who hold private information such as wafer yield and customer orders
- Receiver: Institutional investors, who decide whether to bid high during IPO bookbuilding

### Signal Assessment
| Criterion | Assessment |
|-----------|------------|
| Observable? | Yes — the price and first-day gain are fully public |
| Costly? | Yes — NT$2.8 billion discount on underwriting proceeds (21.5% of valuation) |
| Differentially costly? | Yes — low-quality firms have no later SEO premium to support them, so the net benefit of mimicking is negative |
| Credible? | Yes (conditional) — a later SEO is needed as corroboration to close the signaling loop |

### Equilibrium
- Type: **Separating (Separating Equilibrium)**
- Stability: **Fragile** — if the market sees a wave of copycat underpricing, signal costs inflate and it may collapse into a pooling equilibrium; in addition, if WHS does not run an SEO within 18 months, the market will reassess the signal's effect

### Implications
- **What a rational receiver should infer**: A firm that voluntarily gives up NT$2.8 billion in underwriting proceeds has management with high confidence in future cash flows; otherwise the move is a pure loss
- **Recommended strategy for the sender**:
  1. Make sure to run an SEO at a high premium within the following 12–18 months to complete the signal's verification
  2. During the roadshow, communicate clearly that the underpricing is "a deliberate decision" and not an underwriter pricing error
  3. Avoid heavy insider selling during the signaling period (the 12 months after listing), or the signal will contradict itself
- **Board decision**: Approve the underpricing strategy, but set internal SEO timeline milestones as the trigger conditions for completing the signal

---

Skipped: the opening line "我將直接根據 SKILL.md 規格撰寫範例。" and the outer code fence wrapper are not in the output, since the instructions require no preface and the source's outer fence was just wrapping the file. Check before use: the source's outer fence pair is dropped, so the fence count is lower by two than the source. Also, I wrote "Macronix" in the title as an English gloss for 旺宏, while the body keeps the file's fictitious WanHong/WHS name.
