# Example: SaaS Startup Fundraising Pitch Deck — ClearRoute Logistics Tracking Platform

## Scenario

**User situation:**

ClearRoute is a Taiwanese startup offering B2B cross-border logistics visibility SaaS. Founder Amy Chen is preparing to raise NT$45M (about $1.5M USD) in a Seed+ round from early-stage VCs. She asks:

> "I have an investor meeting in three weeks and need to prepare a pitch deck. The company does cross-border logistics tracking. We already have 28 paying customers, monthly revenue of NT$380K, and 22% MoM growth. How should I structure this deck? Please put together the content for each slide."

---

## Analysis

### Diagnosis: Amy's Strengths and Gaps

**Strongest signals (must go first):**
- 22% MoM growth → more than 9x annualized
- 28 paying B2B customers (in B2B, every customer counts)
- Monthly revenue of NT$380K → annualized ARR ≈ NT$4.56M

**Insights that need strengthening:**
- Market size needs a bottom-up calculation covering the path from Taiwan → Southeast Asia
- The Competition 2×2 can't just say "cheaper than DHL"; it needs to find a real differentiating axis

**The 10-15 slide discipline:**
Amy originally wanted to add a "Technology Architecture" slide, but early-stage VCs don't need it. Cut it → 12 slides remain.

---

## Result

```markdown
# Pitch Deck Outline: ClearRoute

## Slide-by-Slide Content

### 1. Title
- Company: ClearRoute
- Tagline: Real-time visibility for cross-border logistics — built for Taiwan's exporters
- Presenter: Amy Chen, CEO & Co-founder | amy@clearroute.io

---

### 2. Problem
- Pain point: Small and mid-sized Taiwanese exporters spend an average of 12 hours a week tracking shipment status across the systems of 4–6 different logistics providers, and cannot give their customers real-time updates
- Actual loss: "Opaque delays" are the number one complaint from B2B exporters' customers; each claim takes an average of 3 days and NT$15,000 to process
- Who has this problem: Taiwanese manufacturing exporters with annual revenue of NT$10M–500M (about 28,000 companies)

---

### 3. Solution
- What we do: A single dashboard that integrates the APIs of all major logistics providers, delivering end-to-end shipment tracking + real-time exception alerts
- How it works:
  - Connects to FedEx, UPS, DHL, and 7 local Taiwanese logistics providers
  - AI exception detection: when a shipment deviates from its planned route by more than 4 hours, the responsible person is notified automatically
  - White-label customer portal: exporters' customers can check their own shipments on a branded page

---

### 4. Product
- Main screen: Map + real-time shipment timeline, showing 150 active shipments at once
- Alert center: Tiered by severity (red/yellow/green), saving an average of 2.3 hours of manual tracking per day
- Customer portal screenshot: Customers look up shipments themselves, reducing customer service call volume by 60% (based on the average across current customers)

---

### 5. Market
- TAM: $8.2B — global logistics SaaS for small and mid-sized exporters (Gartner 2025)
- SAM: $320M — manufacturing exporters in Taiwan + six Southeast Asian countries (28,000 + 85,000 companies, ARPU $1,200/yr)
- SOM: NT$180M ($6M USD) at Y3 — capturing 12% of the Taiwan market (→ 3,360 customers)
  - Method: bottom-up; current conversion rate is 3.2%, expected to rise to 5% through channel partnerships

---

### 6. Business Model
- Revenue model: Annual subscription SaaS (billed monthly or annually; 10% discount for annual billing)
- Pricing:
  - Starter NT$4,800/month (1–50 shipments/month)
  - Growth NT$12,000/month (51–300 shipments/month) → 70% of current customers
  - Enterprise: custom quote (300+ shipments)
- Unit economics (based on the current 28 customers):
  - Average MRR per customer: NT$13,600
  - CAC: NT$28,000 (direct sales)
  - LTV (assuming 36-month retention): NT$489,600
  - LTV/CAC: **17.5x**

---

### 7. Traction
- ARR: NT$4.56M (monthly revenue NT$380K)
- MoM growth: 22% (6 consecutive months)
- Paying customers: 28, 0 churned (100% retention, 12 months)
- NPS: 72
- Pipeline: 42 companies in trial, expecting to convert 15 in Q2
- Milestones:
  - 2025-08: MVP launched
  - 2025-11: First paying customer
  - 2026-02: Integrated Taiwan's top 7 logistics providers
  - 2026-04: NT$380K MRR (today)

---

### 8. Competition
- 2×2 axes: **Integration depth** (horizontal, low→high) vs. **SME-friendliness** (vertical, low→high)
- Current market landscape:
  - Bottom left: Self-built Excel tracking (indirect competition)
  - Top left: Flexport — expensive, focused on large enterprises, requires custom onboarding
  - Bottom right: FourKites, project44 — strong integration but complex UI, priced at $30K+ USD/yr
  - **Top right: ClearRoute** — deep integration with Taiwanese logistics providers + 30-minute onboarding, starting at NT$5K

---

### 9. Team
- Amy Chen (CEO): Former head of Taiwan logistics operations at Shopee for 5 years; personally built 300+ supplier API integrations
- Kevin Liu (CTO): Former TSMC IT architect, API gateway expert, open-source contributor (logistics-sdk, 1.2K stars)
- Iris Wang (Sales): Former enterprise accounts director at 91APP, delivered NT$120M in ARR

---

### 10. Financials
|          | Y1 (2026)  | Y2 (2027)  | Y3 (2028)  |
|----------|------------|------------|------------|
| Customers | 120        | 480        | 1,400      |
| ARR      | NT$19.6M   | NT$78.4M   | NT$228M    |
| Gross margin | 68%    | 72%        | 76%        |
| Net loss | (NT$18M)   | (NT$12M)   | NT$8M      |

**Key assumptions:**
- Customer growth: Y1 is mainly direct sales (CAC NT$28K); from Y2, channel partnerships (logistics provider referrals, CAC drops to NT$12K)
- Gross margin improvement: API costs are fixed, so more customers dilute them
- Y3 breakeven: reached at 900 customers

---

### 11. The Ask
- Raising: NT$45M (Seed+)
- Use of funds:
  - Product & engineering 40% (NT$18M) — expand Southeast Asian logistics provider integrations, AI exception prediction
  - Sales & marketing 35% (NT$15.75M) — add 4 enterprise AEs, launch the logistics provider channel
  - Operations & legal 25% (NT$11.25M) — finance, compliance, office
- Milestones reached with this round:
  - 120 paying customers (currently 28)
  - Enter the Singapore and Vietnam markets (20 pilot customers each)
  - ARR NT$19.6M → Series A ready

---

### 12. Contact
- Amy Chen — amy@clearroute.io
- Demo booking: calendly.com/clearroute-demo
- Data room is ready and can be shared immediately after this meeting

---

## Design Guidelines
- Font size: ≥ 24pt (presentation font); use Inter or Noto Sans for body text
- Max words per slide: 30–40
- Slide 7 (Traction): use a line chart showing the MoM growth curve, visual impact first
- Slide 8 (Competition): use a 2×2 matrix, with ClearRoute marked in the brand color
- Color scheme: dark blue background + white text (formal feel), teal accent (evokes logistics/maps)
```

---

**Supplementary materials Amy should prepare (differences in the Email version of the deck):**

Presentation version (for the meeting): each slide ≤ 40 words, large visuals first.  
Email version (for investors to read beforehand): add a short explanatory paragraph to each slide, with footnotes citing sources for the numbers.  
Financial model: a bottom-up Excel, and Amy must be able to explain where each assumption comes from during Q&A.

Ponytail note: I did not fix the source's internal inconsistencies (e.g. "10% discount" is my rendering of 年繳 9 折, which literally means pay 90%; the "Result" header sits after a stripped lead-in line about having no file-writing tool, which I omitted). Also, I removed that opening sentence ("I have no tool to write files…") since it is a chat artifact, not file content. Restore it if you need byte-for-byte parity.
