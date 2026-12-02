# Example: Market Diffusion Forecast for an AI Legal Research Tool in Taiwan

## Scenario

LexMind AI is a Taiwanese legal-tech startup about to launch a subscription platform for AI-assisted legal research. Its target customers are law firms and in-house legal departments across Taiwan. The product is priced at NT$3,500 per seat per month.

Jason, the product owner, asked:

> "We estimate Taiwan has 15,000 effective target users (lawyers + in-house legal staff). Initially we plan to reach early adopters through bar association events and LinkedIn ads, but in the long run we believe word of mouth matters more. What will the adoption curve roughly look like? When will it peak? How should we plan our marketing resources?"

Jason supplied one analogy for reference: early sales data from a Taiwanese e-signature SaaS product launched in 2019 (similar target customers, about 6,000 seats), which reached its peak in roughly 2.5 years.

---

## Analysis

### Step 1 — Define the Market Potential (m)

```
Target population breakdown:
- Practicing lawyers (registered with the bar association): about 9,500
- In-house legal staff (estimated): about 5,500
- Total effective TAM: 15,000 seats

Assumption: excludes law students and retired lawyers.
Jason confirmed that this figure already excludes light users who are clearly a poor fit.

m = 15,000
```

### Step 2 — Estimate the p and q Coefficients

**Analogy method** (Sultan et al. 1990 meta-analysis benchmark: p=0.03, q=0.38)

Adjustment rationale:

| Factor | Direction | Notes |
|------|------|------|
| Inertia in adopting B2B professional tools | p ↓ | The legal industry is conservative and slow to decide |
| Novelty of / skepticism toward AI tools | p ↓ | Lawyers doubt the accuracy of AI |
| Dense legal community in Taiwan | q ↑ | Peer recommendations spread quickly |
| Validation from the e-signature analogy | q ↑ | The analogous product showed a pronounced word-of-mouth effect |

**Back-solving from the analogy**: the e-signature tool had 6,000 seats and a peak at about t*=2.5 years.

Using t* = [ln(q) - ln(p)] / (p + q) ≈ 2.5:

If p=0.015, q=0.35:
- t* = [ln(0.35) - ln(0.015)] / (0.015 + 0.35) = [(-1.050) - (-4.200)] / 0.365 = 3.15 / 0.365 ≈ **8.6 quarters** (about 2.15 years)

If p=0.012, q=0.30:
- t* = [ln(0.30) - ln(0.012)] / (0.012 + 0.30) = [(-1.204) - (-4.423)] / 0.312 = 3.219 / 0.312 ≈ **10.3 quarters** (about 2.6 years)

Since the analogy targets 2.5 years (10 quarters), we take **p = 0.012, q = 0.30** as the baseline estimate.

```
Final coefficients:
p = 0.012 (below the industry average, reflecting the conservatism of the legal profession)
q = 0.30 (close to the industry average, a moderate word-of-mouth effect)
q/p = 25 → word of mouth dominates, so the peak is relatively sharp
```

### Step 3 — Generate the Adoption Curve

**Key time-point calculations**:

```
t* = [ln(0.30) - ln(0.012)] / (0.012 + 0.30)
   = 3.219 / 0.312
   ≈ 10.3 quarters (quarter 11 ≈ month 33 after launch)

Peak adoption rate:
f(t*) = m(p+q)² / (4q)
       = 15,000 × (0.312)² / (4 × 0.30)
       = 15,000 × 0.0973 / 1.20
       ≈ 1,216 seats/quarter

Inflection point (F(t) = (q-p)/(2q)):
F = (0.30 - 0.012) / (2 × 0.30) = 0.288 / 0.60 = 48%
→ Once cumulative seats reach 7,200, quarterly new additions begin to decline
```

**Quarter-by-quarter forecast summary**:

| Time point | Cumulative seats | Cumulative penetration | New seats in the quarter |
|--------|----------|------------|----------|
| Quarter 4 (end of Year 1) | ~800 | 5.3% | ~270 |
| Quarter 8 (end of Year 2) | ~4,200 | 28% | ~980 |
| Quarter 11 (peak)      | ~7,600 | 51% | ~1,216 |
| Quarter 16 (end of Year 4) | ~11,500 | 77% | ~640 |
| Quarter 20 (end of Year 5) | ~13,500 | 90% | ~240 |

### Step 4 — Sensitivity Analysis (Impact of m)

Jason admitted that m=15,000 is uncertain, so we ran a ±30% sensitivity test:

| Scenario | m | Time to peak | Peak quarterly additions | 5-year cumulative |
|------|---|----------|-----------|---------|
| Conservative | 10,500 | Quarter 11 | 852 seats/quarter | 9,450 |
| Baseline | 15,000 | Quarter 11 | 1,216 seats/quarter | 13,500 |
| Optimistic | 19,500 | Quarter 11 | 1,580 seats/quarter | 17,550 |

> Note: changing m does not affect the time to peak (t* is independent of m), but it scales all seat figures proportionally.

---

## Result

```markdown
## Bass Diffusion Forecast: LexMind AI Legal Research Platform

### Parameters
- Market potential (m): 15,000 seats (9,500 lawyers + 5,500 in-house legal staff)
- Innovation coefficient (p): 0.012 (source: e-signature analogy, adjusted downward to reflect the conservatism of the legal profession)
- Imitation coefficient (q): 0.30 (source: e-signature analogy, estimate of word of mouth in Taiwan's legal community)
- q/p ratio: 25 — word of mouth strongly dominates; the peak is pronounced and the curve skews sharp

### Forecast
- Time to peak sales: t* ≈ quarter 11 (about month 33 after launch)
- Peak adoption rate: ~1,216 seats/quarter (roughly NT$4.3M of new MRR)
- Time to 50% penetration: quarter 11 (coincides with the peak)
- Time to 90% penetration: quarter 20 (about month 60 after launch)

### Strategic Implications
1. **Prioritize seeding early adopters in the first 8 quarters**: q/p=25 means word of mouth is the main engine.
   Each early adopter you win generates follow-on word-of-mouth effects of up to roughly 25x (q/p).
   Recommendation: in the first 2 years, put 70% of the marketing budget into targeted outreach to
   bar association opinion leaders and managing partners of large firms, rather than broadcast-style digital advertising.

2. **Concentrate ad spend in Years 1-2**: after Year 3 word of mouth drives itself,
   so cut paid advertising and shift the budget to customer success (lower churn, more referrals).

3. **Post-peak fallback strategy**: new additions shrink from quarter 11 to 20, so prepare
   (a) new segments (law schools, arbitration institutions) to expand m,
   or (b) new feature lines to drive a second adoption wave.
```

### Key Warnings

- **The biggest risk is the estimate of m**: if in-house legal purchasing decisions are concentrated in a few large corporate groups (hundreds of seats per deal), the actual distribution of m will pull the model off course. We recommend tracking actual Year 1 growth and re-fitting p/q with NLS (nonlinear least squares) after 3-4 quarters.
- **AI regulatory risk**: if Taiwan's courts or bar associations impose usage restrictions on AI legal tools, m could shrink abruptly. The Bass model cannot predict this scenario, so a separate scenario plan is needed.
- **Cross-geography extrapolation warning**: do not apply these p/q estimates directly to the Hong Kong or Singapore markets; legal culture and the structure of referral networks differ significantly.
