# Example: CRM Strategy Upgrade for a Mid-Sized Apparel Brand

## Scenario Setup

**Company**: A mid-sized Taiwanese women's apparel brand (pseudonym "Astra")
- Annual revenue NT$820 million, gross margin 45%, net margin 9%
- Channels: 28 physical stores + official website + e-commerce platforms (Shopee, momo, PChome)
- Members: 320,000 (registration rate: 75% of consumers join); annual active members (made a purchase): about 70,000, an active rate of 22%
- Current member benefits: 5% off all items (member price at 95% of list) + NT$200 birthday-month coupon + reward points (1 point per NT$100 spent, 1 point redeems NT$1)
- Organization: Marketing department (12 people), physical store operations (42 people), e-commerce department (8 people); the three departments share one POS + one in-house member system
- Pain points: three years of declining member active rate, stagnant average order value, new-customer acquisition cost rising 18% a year, concern about brand aging

**Assignment requirement** (final paper for the Customer Relationship Management course, NTNU EMBA)
> Use the CRM strategy framework to analyze Astra and propose a 24-month roadmap for upgrading its membership system. Length: 5,000–6,500 characters.

---

## 1. Strategic Positioning

**Business type**: Mature market, retention-oriented
- Market assessment: Taiwan's women's apparel market is growing < 3% and is saturated with competition
- Company assessment: New-customer acquisition cost rising 18% a year shows that acquisition is getting harder
- **Conclusion: Resources should shift toward retention and reactivation**

**Customer concentration**: B2C long tail
- The top 20% of members contribute 45% of revenue (short of an 80/20 pattern, so value is widely dispersed)
- Corresponding strategy: automation + segmented management, not KAM (key account management)

**Competitive benchmarks**
| Brand | Membership system | Distinctive benefits |
|---|---|---|
| UNIQLO | Free membership + app | Mobile payment integration, coupons |
| Net / iROO | VIP in three tiers | Pre-order access, exclusive events |
| ZARA | App-centric, weak membership | Fast new arrivals, in-store pickup |
| Astra today | Single-tier membership, discount-based | No clear differentiation |

**Positioning gap**: Astra's membership system is nearly identical to its peers' and has not established differentiated value.

---

## 2. Customer Segmentation: Current State and Recommendations

### Review of the current state
- Segmentation logic uses only "annual spend" and splits members into three tiers (Regular / Silver / Gold)
- Problems: no Recency, no behavior, and no distinction by lifecycle stage
- Gold members (annual spend > NT$30,000) are only 4% of members but contribute 42% of revenue, a serious dependence on a very small group of high-value customers

### Recommendation: multi-dimensional segmentation

**Dimension 1: RFM segmentation (compressed into 8 groups)**

| Group | R | F | M | Share | Strategy |
|---|---|---|---|---|---|
| Champions | ↑ | ↑ | ↑ | 3% | VIP exclusives, deep engagement |
| Potential | ↑ | ↑ | ↓ | 8% | Raise average order value |
| Rising | ↑ | ↓ | ↓ | 12% | Nurture the second purchase |
| Loyal | ↓ | ↑ | ↑ | 5% | Prevent churn, win back |
| Regulars | ↓ | ↑ | ↓ | 10% | Increase frequency |
| Dormant | ↓ | ↓ | ↑ | 6% | High-value win-back |
| Lost | ↓↓ | ↓ | ↓ | 32% | Assess cost-effectiveness |
| One-time | — | 1 | — | 24% | Decide whether further investment is worthwhile |

**Dimension 2: CLV in three groups (predicted customer lifetime value)**

| Group | CLV | Share | Annual contribution |
|---|---|---|---|
| High | > NT$ 50,000 | 6% | 48% |
| Medium | NT$ 10,000–50,000 | 28% | 41% |
| Low | < NT$ 10,000 | 66% | 11% |

**Strategic implications**
- The 6% high-CLV group are the true VIPs, and resources should be concentrated on them
- The 28% medium-CLV group are candidates to be "nurtured into high"
- The 66% low-CLV group: lower the service level, invest fewer resources, and maintain a basic Journey

---

## 3. Membership / Loyalty System Design

### Recommended type shift: from Type A discount-based → a Type A+C+D hybrid

**Rationale**
- A pure Type A discount program is copied by competitors, erodes margin, and lacks differentiation
- Elements of C (exclusive benefits) and D (community identity) need to be added

### Redesign across the five elements

| Element | Current | Recommendation |
|---|---|---|
| Entry threshold | Free | Keep free basic membership + add a paid "Club Astra" (annual fee NT$ 999) |
| Tier structure | Regular / Silver / Gold | Reset to: Basic (free) / Plus (paid) / Prestige (NT$ 50,000 annual spend + invitation) |
| Upgrade criteria | Annual spend only | Spend + behavior (reviews, sharing, event participation) |
| Benefit types | 5% discount + reward points | Basic: reward points; Plus: 48-hour pre-order access to new arrivals, dedicated customer service, events, birthday experience; Prestige: designer meet-ups, customization, VIP-only channel |
| Economic model | Discounts eat into margin | Paid membership fees + behavioral incentives, reducing the margin impact |

### Economic model estimate

**Current discount cost**
- Member share of sales: 70% × NT$820 million = NT$574 million
- 5% discount giveaway: NT$574 million × 5% = NT$28.7 million per year (entirely absorbed by margin)

**Projected new model (12 months after launch)**
- Basic members still receive 5% off, but with restrictions (not applicable to sale items or during the anniversary sale) → discount cost falls to NT$18 million
- Plus paid members (target 3% × 320,000 = 9,600 people) × NT$999 annual fee = NT$9.59 million in fee revenue
- Cost of Prestige exclusive benefits: about NT$3 million
- Net benefit: 28.7 − 18 − 3 + 9.59 = +NT$17.29 million (margin impact only)

**Additional assumptions**
- Plus members' annual spend rises 35% over Basic members (conservative estimate)
- Prestige members expand referrals (NPS up 15 points)

---

## 4. Journey Orchestration

### Key trigger points (launch the top 5 within 12 months)

**Priority 1: New-customer D0–30 nurture journey**
- D0: Welcome email + brand story + NT$300 first-purchase offer
- D3: Style quiz mini-game (collects behavioral data)
- D7: Personal contact by store staff (only for high-potential Club Astra prospects)
- D14: Personalized recommendations + second-purchase prompt
- D30: Membership upgrade incentive

**Priority 2: Churn early-warning journey**
- 60 days without a repurchase: soft push of new arrivals
- 90 days: personalized discount (based on past preferences)
- 120 days: personal customer service contact + special invitation (only for medium/high CLV)
- 180 days: one last wave, or stop investing (low CLV)

**Priority 3: Birthday-month journey**
- 7 days before: birthday preview + NT$500 gift coupon
- On the day: personal greeting call (Prestige) or automated greeting card (Basic/Plus)
- 14 days after: track coupon usage

**Priority 4: VIP upgrade journey**
- Gap reminder (only NT$XX more to upgrade)
- End-of-period push (reach the threshold before month-end)
- Upgrade celebration (introduce the new benefits)

**Priority 5: Repurchase-cycle reminder (mature active members)**
- Historical average repurchase cycle: 45 days
- Day 30: wait quietly
- Day 40: new-arrival recommendations
- Day 50: light promotion

### Cross-channel integration

- After the in-store POS identifies a member, push a "browse this product online" prompt
- Cart left unpaid for 24 hours online → push notification + EDM (email direct mail) (pick one, to avoid bombardment)
- In-store return → automatically trigger an NPS survey + customer service follow-up

---

## 5. Technology Stack Recommendations

### Current-state assessment
- POS + member system: already integrated, data accuracy 90%
- E-commerce platforms: separate (Shopee, momo, PChome), data not flowing back
- EDM and push: using the built-in tools of Shopline / 91APP
- Data warehouse: none

### Recommendations (three phases by priority)

**Phase 1 (months 0–6): strengthen what exists**
- Connect e-commerce platform data back to the core system (ETL tools)
- Upgrade the EDM system (including behavior triggers)
- Activate the marketing automation module (the current system already has it but it is unused)
- **Do not adopt a CDP (customer data platform)**

**Phase 2 (months 6–12): marketing automation and analytics**
- Journey Orchestration tools (Omnichat, CRM Plus)
- Data warehouse + BI tool (BigQuery + Looker or Tableau)
- Automated recurring segmentation (RFM refreshed monthly)

**Phase 3 (months 12–24): evaluate a CDP**
- When data sources increase (in-store foot traffic, advertising data, customer service data)
- When the organization matures (a CCO or customer management team is in place)
- When budget is sufficient (CDP annual fee NT$3–8 million + implementation consulting fees)

**Investment estimate (cumulative over 24 months)**
- Phase 1: NT$3 million
- Phase 2: NT$5 million
- Phase 3 (if launched): NT$8–15 million

---

## 6. Organizational Governance Recommendations

### Current state
- Marketing, e-commerce, and physical store operations sit in three departments, each with its own KPIs
- The marketing department's KPIs focus on acquisition and ROAS
- Physical stores are measured on foot traffic, average order value, and sales target attainment
- The e-commerce department is measured on GMV and site conversion rate
- There are no cross-departmental customer management metrics

### Recommendation: upgrade customer management governance

**Step 1 (months 0–3)**
- The CMO concurrently serves as Chief Customer Officer (CCO)
- Set up a "Customer Management Team": 2 from marketing + 1 from e-commerce + 1 from stores + 1 from IT
- Set shared metrics: **annual active members, average annual spend per member, member NPS**

**Step 2 (months 3–12)**
- Create a dedicated CRM Manager position reporting directly to the CCO
- Hold a monthly "Customer Health Meeting" (similar to a sales meeting)
- Formally include cross-departmental KPIs in performance reviews (the marketing department's KPIs will no longer look at acquisition alone)

**Step 3 (months 12–24)**
- Evaluate whether an independent CCO should report to the CEO
- Depending on scale, set up a customer insight / analytics team
- Budget the annual customer management plan independently

---

## 7. Roadmap (24 Months)

### Months 0–6: Building the foundation
- [ ] Data flowing back from e-commerce platforms
- [ ] Adopt automated RFM segmentation (monthly refresh)
- [ ] New-customer D0–30 journey (semi-automated)
- [ ] Club Astra paid membership pilot (3 flagship stores)
- [ ] Organization: establish the Customer Management Team

### Months 6–12: Launching the system
- [ ] Club Astra launched across all channels
- [ ] Churn early-warning journey goes live
- [ ] Birthday journey automated
- [ ] Data warehouse built
- [ ] CRM Manager recruited

### Months 12–24: Optimization and expansion
- [ ] Assess CDP needs (decision point at month 15)
- [ ] Launch the invitation-only Prestige high-end membership
- [ ] Annual review of cross-departmental KPIs
- [ ] Third-party data integration (advertising, social)
- [ ] Annual customer management report (presented externally to showcase the brand upgrade)

---

## 8. Risks and Limitations

**Business risks**
- If the Club Astra paid membership push fails (< 1% conversion), the margin impact is limited but the brand image suffers
- If Prestige's invitation-only model is too closed, it may upset long-standing customers
- The discount restrictions (not applicable to sale items) will draw complaints at first

**Organizational risks**
- Cross-departmental KPIs may trigger disputes over responsibility and authority
- Physical stores worry that online members will take away their sales
- IT resources are limited, so technology projects may be delayed

**Compliance risks**
- PDPA (Personal Data Protection Act) compliance: behavior tracking and personalized recommendations require explicit consent
- Cross-border data transfer (if an overseas CDP is used) requires additional assessment
- Legal and brand risks of a member data breach

**Limitations of this analysis**
- No actual members were interviewed (preferences are inferred from case assumptions)
- Financial estimates are conservative ranges and need pilot validation
- Does not cover the store-opening costs of in-store remodeling

---

## Self-Check Checklist for Writing the Assignment

- [ ] All six modules are covered, not just the Journey
- [ ] Customer segmentation uses multiple dimensions (at least two angles: RFM + CLV)
- [ ] The membership system includes an economic model estimate, not slogan-style design
- [ ] The Journey lists 3–5 specific trigger points
- [ ] Technology recommendations are phased, not pushing a CDP from day one
- [ ] Organizational governance is included (cross-departmental KPIs)
- [ ] PDPA compliance risk is acknowledged
- [ ] Cite 2–3 CRM works by NTNU or other Taiwanese scholars
- [ ] The final draft is polished by hand (AI is used only as structural scaffolding, in keeping with academic integrity)
