# Reading Education Research for News — Effect Size & Replication

## Effect Size — The Core Number

**Question**: A paper says the result is "significant" (p < 0.05), but is the effect large?

**Answer**: Check the effect size, not the p-value.

### Common Effect Size Measures

| Measure | Calculation | Interpretation | Education example |
|------|------|------|--------|
| **Cohen's d** | (experimental group mean - control group mean) / pooled standard deviation | d=0.2 small, d=0.5 medium, d=0.8 large | A bilingual textbook effect of d=0.56 = a medium effect |
| **Odds Ratio (OR)** | Ratio of the odds of occurrence | OR=1.5 means the odds increase by 50% | A course raises the "pass rate" with OR=1.8 |
| **Percentage-point change (pp)** | Post % - pre % | ±5pp is usually small, ±15pp is significant | "Pass rate rose from 60% to 75%" = +15pp |
| **NNT (Number Needed to Treat)** | 1 / effect increase | The smaller the NNT, the more worthwhile | 1 in 100 people benefits = NNT=100 |

### News Writing: How to Report Effect Size

**❌ Wrong**: "The study found the course improved grades" (no quantification)
**✅ Right**: "The study shows that students using the new curriculum improved their grades by 0.5 standard deviations (a medium effect), with a sample of N=240 over 12 weeks."

---

## Sample Representativeness — Demographics Matter

### Sample Description Checklist

When reporting on education research, you **must check and report**:

- **N (sample size)**: Flag N < 50 as a "preliminary finding"; N=500+ is "more robust"
- **Grade level and school type**: "5 private bilingual classes in Taipei City" ≠ "public elementary schools nationwide"
- **Socioeconomic status (SES)**: Research samples are mostly upper-middle SES → rolling out to low-SES areas needs validation
- **Geographic distribution**: A single city, a single county, multiple counties, or nationwide → differing breadth
- **Gender ratio**: If not mentioned, there may be gender bias
- **Language background**: Studies of language of instruction need special care (monolingual vs. bilingual households)

### Example

**❌ Report**: "A study shows the new teaching materials improve reading ability."
- Cannot tell: whose ability? How large was the sample? Which groups in Taiwan does it represent?

**✅ Report**: "A study conducted by National Taiwan University, involving 240 fifth-graders at 5 public elementary schools in Taipei City over a 12-week trial, found that students using the new materials improved their English reading scores by 0.56 standard deviations. The researchers noted that the sample consisted mostly of upper-middle SES families, and the effect in low-SES or rural areas still needs to be verified."
- Clear: location, grade level, SES, sample size, follow-up period, limitations

---

## The Replication Crisis — Single Study ≠ Established Fact

### Replication Status Grades

| Status | Credibility | Reporting wording | Notes |
|------|--------|---------|------|
| **Single study** | Low | "One study found", "preliminary evidence" | Needs later verification |
| **Replicated by multiple independent teams** | Medium-high | "Multiple studies found", "consistent conclusions" | Samples/methods should differ across replications |
| **Meta-analysis** | High | "An analysis of 15 studies found", "average effect size..." | But check heterogeneity (I²) |
| **Unpublished or preprint** | Low | "Not yet formally published", "preprint" | Be especially cautious |

### Heterogeneity — Does the Effect Size Vary a Lot?

In meta-analyses you often see:
- **High heterogeneity (I² > 75%)**: Results differ widely between studies → an "average d=0.4" means little; report the "range from d=0.1 to d=0.7"
- **Low heterogeneity (I² < 50%)**: Results are consistent → higher credibility

**❌ Report**: "A meta-analysis found an effect size of 0.4" (hides heterogeneity)
**✅ Report**: "The meta-analysis covered 12 studies with an average effect size of 0.4, but individual studies varied widely (I²=72%), ranging from 0.1 to 0.7, depending on instructional intensity and sample background."

---

## Goodhart's Law in Education — The Trap of Substituting Targets

**Goodhart's Law**: When a measure becomes a target, it ceases to be a good measure.

### Application in Education

| Original measure | After becoming a target | News trap |
|---------|----------|---------|
| Advancement rate (reflects opportunity) | "90% advancement rate" becomes the goal | Schools push test-driven teaching in place of deep learning; disadvantaged students are screened out |
| Scholastic Ability Test (學測) scores | "High 學測 scores" becomes the goal | Cram schools proliferate; test-taking tricks beat thinking; humanities turn into multiple-choice drilling |
| PISA ranking | "Raising the PISA ranking" becomes the goal | Teaching skews toward test content; exam prep outweighs building competencies |
| Reading ability | "Raising reading scores" becomes the goal | Teachers teach to the test paper instead of teaching thinking; broad reading is displaced by test banks |

### News Writing Suggestions

- **Avoid**: "The new curriculum aims to raise student competencies, so the PISA ranking should rise" (conflates a policy goal with an indicator)
- **Instead**: "The new curriculum emphasizes competency-oriented teaching. The PISA ranking is an international reference indicator, and a short-term drop does not mean the curriculum has failed (trends usually take 3-5 years to observe); experts urge against over-focusing on rankings and call for examining the actual quality of student learning."

---

## Research Funding and Conflicts of Interest — Who Paid?

### Interpreting Funding Sources

| Source | Risk level | Reporting disclosure |
|------|---------|----------|
| Government agencies (Ministry of Education, National Science and Technology Council) | Low | "Research commissioned by the Ministry of Education" |
| University self-funded / researcher self-funded | Low | "Research conducted by the university itself" |
| Foundations (e.g., Commonwealth, Cheng Chih Education Foundation) | Low-medium | "Research funded by X Foundation" (note its stance) |
| Textbook publishers / education technology vendors | High | "Research funded by Company X (which produces the materials)" |
| Cram school operators / enrichment classes | High | "Research funded by X cram school" (clear conflict of interest) |

### Example

**❌ Report**: "A study found that cram schools work, raising student grades by 15%" (hides the cram school's funding)
**✅ Report**: "A study funded by X cram school and conducted by Y University found that students attending cram school improved their grades by 15 percentage points (d=0.7). The sample was N=150 over 1 year. Because the funding came from a cram school operator, readers should factor in the conflict of interest; independent studies and later replications are still needed."

---

## Common News Misreadings — Quick Checklist

### Misreading 1: "Statistically significant" = "Substantively effective"
- **Check**: p < 0.05 is easy to achieve (with large samples, even tiny differences pass)
- **Fix**: Always look at d, OR, or percentage points
- **Example**: With N=5,000, d=0.08 is statistically significant but educationally meaningless

### Misreading 2: No "follow-up replication" done
- **Check**: Citing a single paper yet saying "confirmed" or "research shows"
- **Fix**: Check whether multiple teams in the field have replicated it; if not, say only "preliminary finding"
- **Example**: "A course improves writing" but only one study has been published → not enough as a basis for policy

### Misreading 3: Confusing correlation with causation
- **Check**: "Students who attend more cram school get higher grades" → perhaps well-off families both pay for cram school and have other resources
- **Fix**: Causation requires randomized control or multivariate analysis; when reporting, label "correlation" vs. "causation"
- **Example**: "PISA ranking rose, so the education reform worked" → may be due to economic growth, increased education investment, and other factors

### Misreading 4: Treating year-to-year PISA ranking changes as a trend
- **Check**: PISA runs every 3 years; single-year swings are usually within the margin of error
- **Fix**: Look at the trend across the past two or three surveys, not a single year's rise or fall
- **Example**: "Ranking rose 2 places" → say "the ranking fluctuation is within the normal range, and the long-term trend needs more years of observation"

---

## Quick Way to Read an Education Research Paper

1. **Abstract**: Take the effect size, sample, and conclusion
2. **Introduction**: Understand the problem background and research hypotheses
3. **Methods**: Check the sample N, sample background (grade, location, SES), and study design (experimental vs. quasi-experimental vs. observational)
4. **Results**: Extract the effect size (d / OR / pp) and confidence intervals; note statistical significance
5. **Discussion**: Read the researchers' own discussion of limitations — often they candidly acknowledge shortcomings
6. **Skip**: You usually don't need to read word for word, and if the complex statistics section is unclear you can skip it (the abstract is enough)

**SOP for news writing**: Read the abstract → check the effect size → check the sample demographics → check the funding source → read the researchers' "limitations" section → when citing, always include the limitations and the effect size
