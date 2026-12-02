# Journey Orchestration Case Library

## Architecture Recap

**Journey Orchestration ≠ Journey Map**

| Journey Map | Journey Orchestration |
|---|---|
| Static visualization | Dynamic execution system |
| Usually a single diagram | Multiple journeys in parallel, with priorities |
| Produced during the design phase | Run continuously during operations |
| Goal: uncover pain points | Goal: drive behavior |

**The Four Elements of Orchestration**
1. **Trigger**: when it starts (time / behavior / event)
2. **Content**: what is sent (content, discount, human contact)
3. **Channel**: which channel carries it (EDM (email newsletter), SMS, app push, phone call)
4. **Logic**: execution rules (priority, frequency caps, A/B split)

## Retail / E-commerce Cases

### Case 1: Apparel E-commerce New-Customer First 30 Days Journey

```
D0 (sign-up)   → Welcome email + brand story + first-purchase coupon
D1             → Style quiz (collect preferences)
D2             → Personalized product recommendations
D4             → Social content (real customer outfits)
D7             → If no purchase yet: stronger offer / customer service outreach
D10            → If purchased: post-purchase how-to content
D14            → Cross-sell of related products
D21            → Membership upgrade incentive
D30            → Exclusive second-purchase discount
```

**KPIs**
- D7 first-purchase conversion rate: > 15%
- D30 repeat-purchase rate: > 25%
- D30 unsubscribe rate: < 5%

### Case 2: Abandoned Cart Recovery

```
Cart abandoned 1h   → App push (if the customer has the app)
Cart abandoned 3h   → LINE message or SMS
Cart abandoned 24h  → EDM: product reminder + limited-time offer
Cart abandoned 72h  → Final wave: discount / low-stock warning
No checkout in 7 days → Move into general retargeting ads
```

**Optimization Points**
- Frequency cap: no more than 3 touches
- A/B test: discount vs. low-stock warning vs. social proof
- Cost-effectiveness: recovery rate × average order value > cost of intervention

### Case 3: Full Birthday-Month Journey

```
14 days before → Birthday preview (a sense of ceremony)
7 days before  → Birthday coupon (500) + exclusive recommendations
3 days before  → If not yet used: reminder
Birthday       → Greeting card + small gift (free item) + app push
3 days after   → If coupon still unused: final reminder
14 days after  → Track results + NPS
```

**Key Points**
- Don't send coupons alone (too little emotional value)
- Add a personal phone call for high-CLV customers
- Surprise elements (such as a gift included with an order) work better than pure discounts

## Finance / Insurance Cases

### Case 4: Credit Card New-Card Activation Journey

```
Card approved        → Congratulations email + card delivery notice
Card delivered       → Activation tutorial + first-swipe reward details
D7 no first swipe    → First-swipe reminder + bonus rewards boost
D14 no first swipe   → Specialist follow-up call
D30 no first swipe   → Last offer + card cancellation option
D90 active           → Introduce advanced benefits (airport transfers, travel accident insurance)
```

**Special Considerations in Finance**
- Compliance: offer terms must comply with Financial Supervisory Commission (金管會) regulations
- Service hours: limited by bank operating hours
- Cost: credit card acquisition cost is high (about NT$3,000–5,000), so the value of winning a customer back is very high

### Case 5: Life Insurance Premium Reminders and Upgrades

```
30 days before due   → Friendly heads-up
7 days before due    → Multi-channel reminder (SMS + EDM)
Overdue D1           → First reminder
Overdue D15          → Financial planner reaches out proactively
Overdue D30          → Formal collection + grace-period reminder
Annual check-up time → Policy review + upgrade suggestions
Family-change signal → Tailored advice (newborn, mortgage, etc.)
```

## B2B Cases

### Case 6: B2B SaaS Subscription Renewal Journey

```
90 days before renewal → Usage health report (auto-generated)
60 days before renewal → CS Manager engagement (1-on-1 meeting)
30 days before renewal → Present renewal options (upgrade, flat, downgrade)
14 days before renewal → Executive-level communication with decision-makers
7 days before renewal  → If no response: urgent intervention
Renewal fails          → Offboarding + churn-reason interview
Renewal succeeds       → Expansion discussion (more seats, module upgrades)
```

**Special B2B Points**
- Decision chain: user ≠ payer ≠ decision-maker
- Long contract cycles (annual / multi-year)
- Depth of relationship matters more than short-term offers

### Case 7: B2B New-Customer Nurturing (ABM Style)

```
Target account list → LinkedIn + email outreach
First meeting       → Customized agenda, decision-chain mapping
During POC          → Weekly usage analytics report
POC ends            → Results report + formal proposal
Contract signed     → Onboarding plan (30/60/90 days)
90 days live        → Expansion discussion
```

## Customer Service / Experience Cases

### Case 8: Post-Complaint Recovery Journey

```
Complaint received    → Fast response (within 1 hour)
Complaint in progress → Progress update every 24h
Resolution complete   → Apology + compensation + manager follow-up
3 days after          → Satisfaction survey
7 days after          → If satisfied: invite to write a review; if dissatisfied: manager follows up again
30 days after         → No marketing messages at all (cooling-off period)
60 days after         → Return to the normal Journey
```

**Key point**: A customer who complained may become a "super promoter" if handled well, or may end up on a public blacklist. Journey design decides which way it goes.

### Case 9: Return Recovery Journey

```
Return initiated   → Process quickly (no hassle)
Refund completed   → Proactive call / message to understand the reason
After 7 days       → If the reason was the product: recommend other products
                     If the reason was service: apology + service-improvement commitment
After 30 days      → If no repurchase: stronger signals (new arrivals, personalized offers)
After 60 days      → Decide whether the customer is worth retaining (based on CLV)
```

## Advanced Orchestration Techniques

### Frequency Capping
- Weekly cap per channel (e.g., push 3 times, EDM 2 times)
- Total contact cap (5 per week across all channels)
- Differentiate by segment (Champions can receive more; At Risk should be handled sparingly)

### Priority Resolution
When multiple Journeys trigger at the same time:
```
Priority 1: Contract / legal compliance (renewal reminders)
Priority 2: Complaint handling (progress responses)
Priority 3: Personalized recommendations (cart recovery)
Priority 4: Promotional campaigns (anniversary sale)
Priority 5: Content marketing (new arrivals / tutorials)
```

### A/B Test Matrix
Every Journey should test at least:
- Subject line (3 versions)
- CTA button copy (2 versions)
- Send time (2 time slots)
- Channel (2 combinations)

### Machine Learning Optimization
**Send-time Optimization**
- Predict the best send time from each person's past open times
- Raises open rates by 10–30%

**Content Personalization**
- Dynamically generate product recommendations from browsing history
- Personalize discount depth by RFM segment

**Next-best-action**
- Predict the action this customer is most likely to take next
- Dynamically decide the next Journey node

## Failure Cases and Lessons

### Failure 1: The Bombardment Journey
**Symptom**: Five sends per week, unsubscribe rate soars
**Cause**: The marketing team chased KPIs without regard for customer feelings
**Lesson**: Frequency caps are the floor; unsubscribe rate should be tracked as a negative KPI

### Failure 2: Cross-Channel Duplication
**Symptom**: The same message sent once each by EDM, SMS and app push
**Cause**: Each channel was planned independently, with no integration
**Lesson**: The "O" in Journey Orchestration is Orchestration, meaning coordination

### Failure 3: Over-Automation
**Symptom**: Promotional messages sent automatically right after a complaint
**Cause**: The Trigger logic did not account for a "cooling-off period"
**Lesson**: Automation needs "emotional intelligence" and must know when to stay silent

### Failure 4: Content Fatigue
**Symptom**: Results drop sharply six months after the Journey goes live
**Cause**: Content was never refreshed and customers became familiar with it
**Lesson**: A Journey needs regular "fresh packaging," not just parameter tuning

### Failure 5: Unintegrated Data
**Symptom**: A customer has already purchased online, yet offline channels still promote the same product
**Cause**: No CDP (customer data platform) was built and data was not synced
**Lesson**: The technical foundation sets the ceiling on Journey quality

Skipped: nothing; the file was translated in full. Risk: the NT$ currency symbol and "LINE" were kept as-is, and the 金管會 name was rendered as the Financial Supervisory Commission, which I assumed refers to Taiwan's regulator.
