```markdown
# Example: MedLink — The Chicken-and-Egg Dilemma of a Taiwanese Healthcare Booking Platform

## Scenario

MedLink is a Taiwanese startup founded in late 2025. It aims to build a two-sided booking platform between clinics and patients. Clinics can manage their waiting rooms, and patients can see open slots in real time and register online.

Founder Kevin came for a consultation with the following problem:

> "We've signed 80 clinics in Taipei, but only 1,200 patients use the platform each month, and the booking completion rate is under 15%. The clinics are starting to complain that nobody is using it, and a few have threatened to leave. I'm not sure whether the problem is pricing, features, or the underlying business logic. Our fee structure is: clinics pay a SaaS fee of NT$1,500 per month, and patients use it for free."

---

## Analysis

### Step 1: Identify the platform type and the value proposition for each side

**Platform type**: Transaction platform (matches patients to appointments)

| Side | User group | Core value proposition |
|------|-----------|------------------------|
| Supply side | Clinics / physicians | Reduce no-shows, cut phone volume, fill open slots |
| Demand side | Patients | See open slots instantly, skip the queue, keep a record of appointments and medical history |

⚠️ **Immediate red flag**: Kevin says the "booking completion rate is 15%". This is exactly where the IRON LAW gets tested. The platform has 80 clinics and 1,200 patients, but if only 180 bookings are completed each month, then:

- Successful interactions per clinic per month = 180 ÷ 80 = **2.25**
- Interactions per patient per month = 180 ÷ 1,200 = **0.15**

→ **The platform delivers almost no value.** User count is a vanity metric; the interaction rate reveals the real problem.

---

### Step 2: Map the network effects

| Effect | Type | Direction | Strength | Explanation |
|--------|------|-----------|----------|-------------|
| Clinic → Clinic | Same-side (direct) | Negative | Medium | More clinics in the same area compete for the same patients, making open slots harder to fill |
| Patient → Patient | Same-side (direct) | Positive | Low | Patients barely interact with each other, so community effects are very weak |
| Clinic → Patient | Cross-side (indirect) | Positive | High | More clinics means more choice, which raises patient stickiness |
| Patient → Clinic | Cross-side (indirect) | Positive | High | Higher patient traffic makes clinics more willing to stay listed |

**Key finding**: The cross-side effects are strong, but neither side has reached critical mass. The 80 clinics are concentrated in three Taipei districts, and that coverage is too thin for patients to feel the network effect of "there's always an open slot."

---

### Step 3: Diagnose the root cause of the chicken-and-egg problem

**Current mistake**: MedLink prioritized signing clinics (the supply side) without building patient-side traffic in parallel.

Clinics pay NT$1,500 per month, but patient traffic is almost zero. The "reduce no-shows" value proposition cannot be delivered, so clinics have a growing incentive to leave.

This is a classic chicken-and-egg failure: **supply first, demand missing**.

**Comparing five strategies for breaking it**:

| Strategy | Feasibility | Fits MedLink? |
|----------|-------------|---------------|
| Subsidize one side | High | ✅ Offer patients an incentive to book |
| Single-player mode | Medium | ✅ Give clinics value up front through waiting-room management (independent of patient volume) |
| Seeding | Low | ✗ The platform can't manufacture "fake patients" |
| Marquee users | Medium | ✅ Sign one or two well-known chain clinics (e.g., United Dental) |
| Piggybacking | Medium | ✅ Partner with NHI Express (健保快易通) / the Line healthcare channel to route traffic in |

**Recommended combination**: Single-player mode + Marquee users + Piggybacking

1. **Single-player mode**: Immediately turn on a "waiting-room display SaaS" feature for every clinic. Clinics use MedLink to manage internal scheduling, so it has value even if patients never open the app. This makes the NT$1,500 monthly fee worthwhile and stops the exodus.
2. **Marquee users**: Sign United Dental (which has multiple branches) in Taipei as an anchor. Offer zero monthly fees in exchange for 6 months of exclusivity, and require them to actively steer their patients to book through MedLink.
3. **Piggybacking**: Negotiate API integration with the Line healthcare channel or the NHI Express (健保快易通) app, embedding MedLink clinics' open slots into existing high-traffic entry points. Goal: grow patient MAU from 1,200 to 15,000 within 3 months.

---

### Step 4: Redesign the pricing structure

**Problem**: Under the current structure, clinics bear the full cost, but patient traffic is too low for them to see any return.

**Price elasticity vs. demand elasticity analysis**:

- Clinics (supply side): Low price elasticity. They already use SaaS tools for management, and NT$1,500 is a reasonable IT expense. But if patient volume is zero, they won't want to pay even NT$0.
- Patients (demand side): High price elasticity. Taiwanese patients are used to free registration, so any fee would sharply reduce conversion.

→ **Keep patients free**; switch the clinic side to **performance-based billing**:

| Plan | Fee | Condition |
|------|-----|-----------|
| Basic SaaS (waiting-room management) | NT$800 / month | Fixed, regardless of patient volume |
| Performance add-on | NT$50 per completed booking | Billed only after the first 20 bookings |
| Growth plan cap | NT$3,000 / month | Fee ceiling, which removes risk for clinics |

This lowers clinics' risk while patient volume is low (NT$800 < NT$1,500), and once the platform brings in real traffic, MedLink shares in the upside.

---

## Result

# Platform Analysis: MedLink

## Platform Architecture
- **Type**: Transaction Platform
- **Sides**:
  - Supply side: Clinics / physicians — need to fill open slots, reduce no-shows, and cut administrative phone calls
  - Demand side: Patients — need to see open slots instantly, avoid waiting, and register conveniently

## Network Effects Map
| Effect | Type | Direction | Strength |
|--------|------|-----------|----------|
| Clinic → Clinic | Same-side | Negative | Medium |
| Patient → Patient | Same-side | Positive | Low |
| Clinic → Patient | Cross-side | Positive | High |
| Patient → Clinic | Cross-side | Positive | High |

## Chicken-and-Egg Strategy
- **Recommended approach**: Single-player mode (give clinics standalone SaaS value first) + Marquee users (United Dental as the anchor) + Piggybacking (traffic from Line / NHI Express (健保快易通))
- **Subsidy side**: Patients (demand side) — permanently free; cross-side effects are strong, so each additional patient adds significant value for clinics
- **Money side**: Clinics (supply side) — move to a base fee plus performance-based billing, capped at NT$3,000/month

## Key Metrics
- **Core interaction**: A completed online booking (patient selects a time slot → clinic confirms → patient attends the visit)
- **Interaction rate**: Target ≥ 3 completed bookings / clinic / month after 90 days (currently: 2.25)
- **Liquidity threshold**: ≥ 15 clinics + ≥ 500 active patients per district before growth can become self-sustaining

**90-day action priorities**:
1. Weeks 1-2: Launch the waiting-room display feature to stop the exodus
2. Weeks 3-4: Sign United Dental and switch to the performance-based pricing plan
3. Month 2: Complete the Line healthcare API integration, targeting patient MAU above 5,000
4. Month 3: Use the interaction rate (not the number of clinics) as the core metric in fundraising presentations
```

Skipped: no check against the source for any other files or terminology conventions beyond this one file. I also dropped the opening line "直接產出範例檔案內容：" and the outer code fence the source wraps around the content, since the file is a Markdown document and the instructions say not to fence the whole file. However, I kept the fence, because the source's own content is itself fenced; if the fence was an artifact of the original generation, remove it.
