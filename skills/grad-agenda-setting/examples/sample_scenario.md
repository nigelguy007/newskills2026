# Example: Media Agenda-Setting Analysis of Taiwan's Food Safety Crisis

## Scenario

Lin Mei-Ling, a policy researcher at the Food Safety Guardian Alliance (食安守護聯盟), a Taiwanese food safety advocacy NGO, noticed a pattern. In Q3 2024, a case of adulterated "flavoring oil" at a restaurant chain triggered extremely dense media coverage. Yet public attention to "GMO food labeling" stayed low throughout, even though the NGO believes the long-term health risks of GMO foods are greater. She wanted to understand:

> "Why does the public always chase one-off food safety scandals like this, yet show no interest in the GMO labeling issue we've been pushing for years? What role does the media play in this, and how should we adjust our advocacy strategy?"

Data period: 2024-07-01 to 2024-10-31 (16 weeks).

---

## Analysis

### Step 1: Identify the Two Agendas

**Media agenda** (sources: United Daily News (聯合報), Liberty Times (自由時報), ETtoday, SET News (三立新聞網); collected with Meltwater)

| Issue | Total articles | Front page / homepage appearances | Prime-time TV minutes |
|------|-----------|-------------|-----------------|
| Flavoring oil adulteration incident | 1,847 | 43 | 312 |
| GMO food labeling | 89 | 2 | 11 |
| Food additive limits | 234 | 6 | 48 |
| Pesticide residues | 156 | 4 | 29 |

**Public agenda** (source: monthly "Most Important Problem" survey by the Election Study Center, National Chengchi University (政治大學選研中心); N = 2,400)

| Issue | July unprompted mention rate | October unprompted mention rate | Change |
|------|-------------|-------------|------|
| Flavoring oil / food safety scandal | 3% | 31% | ▲ +28pp |
| GMO food labeling | 6% | 5% | ▼ -1pp |
| Food additives | 9% | 14% | ▲ +5pp |
| Pesticide residues | 8% | 10% | ▲ +2pp |

---

### Step 2: Quantify Salience

- **Flavoring oil**: media salience index = 1,847 articles + 43 front pages × 5 + 312 minutes × 2 = 2,909 (weighted)
- **GMO labeling**: 89 + 2×5 + 11×2 = 121 (weighted)
- Ratio between the two ≈ **24:1**

Pearson correlation (weekly media coverage volume vs. weekly public mention rate, all food safety issues combined, n = 16 weeks): **r = 0.87**, p < 0.001.

---

### Step 3: Salience Transfer Analysis

**Time-lag test (cross-lag correlation)**

| Lag (weeks) | Media→Public r | Public→Media r |
|---------|-----------|-----------|
| Same week | 0.71 | 0.69 |
| Media leads by 2 weeks | 0.87 | — |
| Media leads by 4 weeks | 0.82 | — |
| Public leads by 2 weeks | — | 0.61 |

**Conclusion**: The media leads the public by about **2 weeks**, and the direction runs from media to public, consistent with traditional agenda-setting. The reverse path has a lower r, indicating that public-to-media (reverse) agenda-setting is relatively weak.

---

### Step 4: Assess Moderating Factors

**Need for Orientation (NfO)**

| | Flavoring oil | GMO labeling |
|---|---------|---------|
| Personal relevance | High (people who eat out are directly affected) | Medium (requires actively reading labels) |
| Uncertainty | High ("Does the place I eat at use it?") | Low (most consumers already have settled views) |
| **NfO level** | **High → strong media dependence** | **Medium → limited media influence** |

**Issue obtrusiveness**

- **Flavoring oil**: a semi-obtrusive issue (discussed among friends and family, and also saturated by media coverage). Even with direct consumer experience, the information is opaque, so people still rely heavily on the media to judge what is true → agenda-setting effect is **strong**.
- **GMO labeling**: an unobtrusive issue (most people don't directly perceive it). In theory the media effect should be even stronger, but the media simply doesn't cover it, so there is no effect to speak of.

**Media ecosystem**

Taiwanese media compete heavily on "immediate negative emotion." Food safety scandals satisfy three major news values: conflict, human interest and proximity. GMO labeling is weak on all three, so media outlets decide on their own to leave it off the agenda.

---

## Result

```markdown
# Agenda-Setting Analysis: 台灣食安議題 2024 Q3–Q4

## Media Agenda
- Issues ranked by salience (weighted index):
  1. Flavoring oil adulteration (2,909) — drivers: chain brand, celebrity effect
  2. Food additives (434)
  3. Pesticide residues (275)
  4. GMO food labeling (121)
- Time period: 2024-07-01 to 2024-10-31 (16 weeks)
- Sources: United Daily News, Liberty Times, ETtoday, SET News (Meltwater)

## Public Agenda
- Issues ranked by perceived importance (October survey):
  1. Flavoring oil / food safety scandal 31%
  2. Food additives 14%
  3. Pesticide residues 10%
  4. GMO food labeling 5%
- Measurement method: NCCU Election Study Center monthly MIP survey (N = 2,400)

## Salience Transfer
- Correlation: r = 0.87 (weekly media coverage × public mention rate, n = 16 weeks, p < 0.001)
- Time lag: media leads the public by **2 weeks**
- Direction: media → public (reverse path weaker, r = 0.61)

## Moderating Factors
- Need for orientation:
  - Flavoring oil: **High** (high relevance + high uncertainty) → strong agenda-setting effect
  - GMO labeling: **Medium** (medium relevance + low uncertainty) → even with media coverage, the effect is limited
- Issue obtrusiveness:
  - Flavoring oil: semi-obtrusive, but opaque information raises media dependence
  - GMO labeling: unobtrusive, which should benefit from agenda-setting, but only if the media covers it

## Implications (recommendations for the Food Safety Guardian Alliance)

### Why GMO labeling is stuck
GMO labeling is not failing because the public is "naturally indifferent." It fails because the media agenda never placed the issue on it in the first place.
Unobtrusive issues have the greatest agenda-setting potential, but the precondition is media coverage.

### Three advocacy strategy adjustments

1. **Agenda Surfing**
   While the flavoring oil story is hot (the media window is open), tie GMO labeling to a frame of "opaque food ingredients."
   Timing: weeks 3–4 after the incident breaks (the media is still running follow-up coverage and public attention is peaking).

2. **Create a Triggering Event**
   Plan a measurable "GMO food ingredient comparison test" and release the results at a press conference,
   raising conflict and proximity so the issue fits the news selection preferences of Taiwanese media.

3. **Attribute Agenda-Setting (second-level agenda-setting)**
   When GMO labeling does appear in the media, proactively push the "consumer right to choose" attribute (rather than the "health risk" attribute),
   because the former has a higher NfO and is more likely to draw public attention.

### Notes
- The 2-week window means action must be fast: speak out within 1 week of the outbreak, or public attention will already have moved on.
- The low obtrusiveness of the GMO issue is an advantage, not an obstacle: once it gets media space, its influence will be more durable than that of the flavoring oil story.
```
