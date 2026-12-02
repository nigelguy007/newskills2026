# Example: Restaurant Employee Overtime Pay and Severance Legality Review

## Scenario

**Company**: Sunny Day Foods Co., Ltd. (晴天食品股份有限公司) (a chain brunch brand with about 80 employees)
**Asker**: Vivian, HR manager

> We have a front-of-house employee, Aming, with a monthly salary of NT$32,000. This April he worked 28 days (including 4 Saturday rest-day shifts). On 4 weekdays between Tuesday and Friday he also worked 2 hours of overtime each. The boss says business is slow and wants to downsize, so he wants to lay Aming off. Aming has been with the company for 2 years and 3 months.
>
> We'd like to ask: (1) How much overtime pay should Aming receive for April? (2) Is it legal to lay him off? How much severance pay is owed? (3) Our attendance records are only kept for 3 months. Is that a problem?

---

## Analysis

### Step 1: Calculate the hourly wage

LSA (Labor Standards Act) basis: monthly salary ÷ 30 ÷ 8

```
NT$32,000 ÷ 30 ÷ 8 = NT$133.33 / hour
```

---

### Step 2: Calculate weekday overtime pay (Tuesday to Friday, 2 hours of overtime each, 4 days in total)

For the first 2 hours of weekday overtime: wage × **1.34**

```
Overtime pay per day = NT$133.33 × 1.34 × 2 = NT$357.32
4-day total          = NT$357.32 × 4 = NT$1,429.28 → approx. NT$1,429
```

---

### Step 3: Calculate rest-day overtime pay (4 Saturdays, assuming 8 hours worked each)

> The question does not state the Saturday working hours. Based on common scheduling practice, we assume 8 hours per shift (a normal shift is 8 hours, and a rest-day attendance covers the full shift).

Rest-day overtime pay rates (LSA §24):

| Time period | Multiplier | Minimum counted |
|------|------|----------|
| Hours 1-2 | 1.34x | Minimum 4 hours counted |
| Hours 3-8 | 1.67x | — |

```
First 2 hours: NT$133.33 × 1.34 × 2 = NT$357.32
Hours 3-8 (6 hours): NT$133.33 × 1.67 × 6 = NT$1,335.99
Rest-day overtime pay per day: NT$357.32 + NT$1,335.99 = NT$1,693.31

4 Saturdays in total: NT$1,693.31 × 4 = NT$6,773.24 → approx. NT$6,773
```

---

### Step 4: Total April overtime pay

```
Weekday overtime:   NT$1,429
Rest-day overtime:  NT$6,773
──────────────────
Total:              NT$8,202
```

> ⚠️ If the company has in the past handled Saturday attendance only by "compensatory leave at the regular weekday wage" or by "a fixed monthly salary covering overtime", that is illegal under the LSA. A fixed monthly salary cannot cover statutory overtime pay.

---

### Step 5: Assessing the legality of the layoff

**Under LSA §11**, a layoff for "business downsizing" is lawful, provided that:
- There is a genuine reduction in business (not a pretext)
- A **notice period** is given according to length of service

Aming's length of service is 2 years and 3 months (> 1 year, < 3 years) → **notice period of 20 days**

The company must give 20 days' written notice in advance, or pay 20 days' wages in lieu of notice.

---

### Step 6: Calculating severance pay

Under the **Labor Pension Act (new system)**: severance pay = 0.5 month of average wage × years of service (pro-rated for partial years)

```
Length of service: 2 years 3 months = 2.25 years
Severance pay: NT$32,000 × 0.5 × 2.25 = NT$36,000
```

> Note: If part of Aming's service falls under the old system (before July 2005), the calculation differs. This example assumes the entire period falls under the new system.

---

### Step 7: Retention period for attendance records

LSA §30-1 expressly requires attendance records to be kept for **at least 5 years**.

The company currently keeps them for only 3 months, which is a **serious violation**. Once a dispute arises, the court will presume the working hours claimed by the employee to be true, and the burden of proof shifts to the employer. Fine: NT$20,000–NT$1,000,000.

---

## Result

# Labor Law Analysis: Aming's April Overtime Pay and Layoff Review

## Applicable Rules

| Rule | LSA Article | Requirement |
|------|---------|-------------|
| Weekday overtime pay | §24 | 1.34x for the first 2 hours, 1.67x for hours 3-4 |
| Rest-day overtime pay | §24 | 1.34x for the first 2 hours (minimum 4 hours counted), 1.67x for hours 3-8 |
| Layoff for business downsizing | §11(2) | Requires a genuine reduction in business |
| Notice period | §16 | 1-3 years of service: 20 days |
| Severance pay | Labor Pension Act §12 | 0.5 month of average wage per year |
| Attendance record retention | §30-1 | At least 5 years |

## Compliance Assessment

| Area | Status | Gap |
|------|--------|-----|
| Weekday overtime pay | ✗ (to be confirmed) | NT$1,429 is owed for April; confirm whether it was actually paid |
| Rest-day overtime pay | ✗ (high risk) | NT$6,773 is owed for the 4 Saturdays; "absorbing" it into the monthly salary, a common practice, is illegal |
| Layoff procedure | Can be lawful, conditions are met | Must give 20 days' written notice in advance or pay wages in lieu of notice |
| Severance amount | ✓ (formula is clear) | NT$36,000 (assuming the entire period is under the new system) |
| Attendance records | ✗ | Kept for only 3 months; the law requires 5 years; fix immediately |

## Recommendation

1. **Pay the overtime immediately**: Recalculate and pay the weekday and rest-day overtime for April (and any historical arrears), to avoid being held liable retroactively for 2 years during a labor inspection.
2. **Layoff process**:
   - Issue a written layoff notice stating the reason (business downsizing) and the last working day
   - Give a 20-day notice period, or pay a lump sum of NT$21,333 (32,000 × 20/30) in lieu of notice
   - Pay the NT$36,000 severance on the separation date
   - Issue an involuntary separation certificate (so Aming can apply for unemployment benefits)
3. **Upgrade the attendance system**: Immediately set the cloud time-clock record retention period to 6 years (with an extra buffer), and retroactively preserve whatever historical data can still be retrieved.
4. **Review other employees**: If the scheduling structure is the same, other front-of-house employees may also have unpaid rest-day overtime arrears; a full recalculation is recommended.
5. **Consult a labor lawyer**: If the company has had similar problems repeatedly, it is advisable to retain labor law counsel for a systematic compliance review, to avoid being reported to the Ministry of Labor.

> **Disclaimer**: The above is an educational analysis based on the provisions of the Labor Standards Act and does not constitute formal legal advice. For actual disputes, please consult a practicing labor lawyer or apply for a consultation with the Ministry of Labor.
