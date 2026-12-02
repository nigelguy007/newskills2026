# Example: Taiwan Cable TV Crime News and Fear of Crime Study

## Scenario

Chen Ya-hui, a graduate student in the College of Communication at National Chengchi University, is working on her master's thesis. Her advisor raised an observation: in recent years Taiwan's crime rate has kept falling (National Police Agency data shows total criminal cases in 2023 were 31% lower than in 2015), yet public fear of crime has not improved in step. A 2024 TVBS poll found that 58% of the public believe public safety in Taiwan is "getting worse and worse."

Chen suspects this is related to how cable news channels report crime, and wants to know: **Do heavy viewers of cable news channels overestimate crime risk, and see society as full of danger, more than light viewers do?**

She has already collected the following data:
- A content analysis sample of the three major cable news channels (TVBS, SET (三立), CTi (中天)) covering four weeks (March–April 2024), 6 hours per channel per day, 504 hours in total
- A nationwide telephone survey with N=1,204, including viewing habits and a set of questions on perceptions of public safety

---

## Analysis

### Step 1: Content Analysis — Constructing the "Television World"

**Coding results from the content analysis sample** (504 hours, 3,812 news segments in total):

| Indicator | Television world data | Real-world data (National Police Agency / Ministry of Justice) |
|------|------------|--------------------------|
| Share of crime news | 34.2% | — |
| Share of crime news involving violence/homicide | 61% of crime news | Homicide accounts for only 0.3% of criminal cases |
| Stranger crime as a share of crime reports | 78% | Crime by acquaintances accounts for 67% of actual violent cases |
| Reported location: night, secluded places | 54% | Actual data shows no significant concentration at night |

**The "television answer"** (the reality implied by the television world):
- Crime is frequent and mostly consists of random attacks by strangers
- Going out at night is dangerous
- Taiwanese society is full of latent violent threats

---

### Step 2: Measure Exposure — Classifying Respondents

Survey question: "On average, how many hours per day do you watch cable news channels (including TVBS, SET, CTi, etc.)?"

| Group | Definition | Sample size |
|------|------|-------|
| Light viewers | < 1 hour/day | 402 (33.4%) |
| Medium viewers | 1–3 hours/day | 489 (40.6%) |
| Heavy viewers | > 3 hours/day | 313 (26.0%) |

Demographic profile of heavy viewers: 61% are aged 55 or older, most live in central and southern counties and cities, and 54% have a high school/vocational school education or below.

---

### Step 3: Survey Beliefs — Measuring Perceptions of Social Reality

Three core perception questions (5-point scale, plus an estimation question):

**Q1 Estimation question**: "How many criminal cases per 100,000 people do you think there are in Taiwan each year?"  
(Actual figure: about 780 cases per 100,000 people in 2023)

**Q2**: "How often do you feel unsafe when walking on the streets near your home?" (1=never, 5=very frequently)

**Q3**: "Overall, do you think Taiwanese society is more dangerous now than it was five years ago?" (1=strongly disagree, 5=strongly agree)

---

### Step 4: Calculate Cultivation Differential

**Q1 Crime rate estimate (criminal cases per 100,000 people)**:

| Group | Mean estimate | Actual value | Overestimation multiple |
|------|---------|-------|--------|
| Light viewers | 1,240 cases | 780 cases | 1.59× |
| Heavy viewers | 2,380 cases | 780 cases | 3.05× |
| **Cultivation Differential** | **+1,140 cases** | — | — |

After controlling for age, education level and region of residence, the standardized regression coefficient of viewing volume on the estimate is β = 0.31 (p < .001).

**Q2 Sense of insecurity on the street (1–5 scale)**:

| Group | Mean score |
|------|--------|
| Light viewers | 2.1 |
| Heavy viewers | 3.4 |
| **Differential** | **+1.3 (+0.9 after controlling for demographic variables)** |

**Q3 Perception that society is more dangerous (1–5 scale)**: light 2.8 vs. heavy 4.1, differential = +1.3.

---

## Result

```markdown
# Cultivation Analysis: Taiwan Cable News Viewing and Perceptions of Public Safety

## Media World
- Content analyzed: TVBS, SET, CTi, 2024/3–4, 504 hours, 3,812 segments
- Key portrayal patterns:
  - Crime news makes up 34% of all news, far above its actual share of social reality
  - 61% of crime reports involve violence/homicide (actually 0.3% of criminal cases)
  - Random stranger crime is systematically over-represented (television 78% vs. reality 33%)
- "Television answer": There is a constant risk of stranger crime on Taiwan's streets, and society keeps deteriorating

## Real World
- Actual statistics: 2023 criminal cases 780 per 100,000; homicide cases down 28% over 10 years
- Gap: Heavy viewers overestimate the crime rate by an average of 3.05 times (vs. 1.59 times for light viewers)

## Cultivation Differential
- Heavy viewers (>3 hr/day): crime rate estimate 2,380 per 100,000; sense of insecurity 3.4/5; perceived danger 4.1/5
- Light viewers (<1 hr/day): crime rate estimate 1,240 per 100,000; sense of insecurity 2.1/5; perceived danger 2.8/5
- Differential: crime rate estimate gap +1,140 (β=0.31, p<.001, still significant after controlling for demographic variables)

## Mainstreaming/Resonance
- Mainstreaming: Among heavy viewers, perceptions of public safety converge across education levels and party identification (the between-group variance in an F test shrinks significantly), while light viewers show greater within-group variation
- Resonance: Among those who have personally experienced theft or whose family members were victims, heavy viewers' fear scores reach 4.6/5 (vs. 3.1/5 for light-viewing victims) — the "resonance effect": personal experience × consistent media messages = double reinforcement

## Limitations
- Causal direction: People who already feel insecure may actively choose to watch more news (selective exposure); correlation does not mean the media causes fear
- Digital media not included: This study counts only cable television; the influence of YouTube news channels, LINE Today and similar sources on younger audiences was not measured
- Small effect size: β=0.31 is a moderate effect; Gerbner's "small but socially significant" argument needs further discussion
- Regional crime rate differences: The actual crime rate of each respondent's county or city of residence was not controlled for as a covariate
```

**Follow-up recommendation**: Chen Ya-hui can go on to test the "resonance effect" hypothesis — analyzing whether the cultivation differential among heavy viewers living in counties with actually high crime rates is significantly larger than among heavy viewers in low-crime areas. If so, this would support Gerbner's resonance mechanism.
