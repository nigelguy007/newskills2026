I'll write this directly following the format requirements in SKILL.md, inferring the style from the existing batch examples from memory.

```markdown
# Example: TPACK Assessment for a High School Science Teacher Adopting PhET Simulations

## Scenario

**Background**: Mr. Lin, the head of the science learning area at Taichung Municipal Guangming Senior High School, proposed to the curriculum development committee that from the 2026 school year the Grade 10 "Waves and Light" unit would use PhET Interactive Simulations (the free physics simulation platform from the University of Colorado) in place of the existing physical optics experiment kits. The reasons: the school added 35 Chromebooks this year, and consumables for the optics kits cost NT$80,000 (8萬元) per year.

The Director of Academic Affairs wants to know: Does this proposal have a sufficient pedagogical rationale? How ready are the current teachers? What professional development support is needed?

**Question**: "We have the equipment and the teachers are willing to try, but how can we be sure this isn't just 'using technology because we have technology'? How do we assess teacher readiness and help them design good integration?"

---

## Analysis

### Step 1: Inventory of Current Knowledge Domains

Semi-structured interviews and lesson plan reviews were conducted with the three science teachers who will teach this unit (Mr. Lin, Ms. Chen, Mr. Zhou).

**TK — Technological Knowledge**
- Mr. Lin: Familiar with PhET, has used it in a workshop, and can adjust simulation parameters on his own. Ms. Chen: Has basic Chromebook skills but has never used PhET. Mr. Zhou: Not familiar with PhET and feels anxious about managing Chromebooks.

**PK — Pedagogical Knowledge**
- All three have experience with inquiry-based teaching (competency-oriented, per the 108 Curriculum Guidelines (108課綱)). Mr. Lin is good at facilitating discussion, Ms. Chen leans toward lecture followed by practice, and Mr. Zhou uses traditional lecture.

**CK — Content Knowledge**
- All three hold physics degrees and have solid conceptual knowledge of waves and light. Mr. Lin and Ms. Chen have coached students for the International Physics Olympiad.

### Step 2: Identifying the Real Integration Opportunities

**Key question**: "What can students do with PhET simulations that they cannot do with the physical optics kit?"

| Capability | Physical optics kit | PhET simulation |
|---------|-----------|-----------|
| Adjusting wavelength range | Limited to 3 visible-light filters | Continuously adjustable from 380–780 nm |
| Speed of repeating an experiment | About 8 minutes to reset per group | Instant reset, < 5 seconds |
| Observing interference fringes | Disturbed by classroom lighting, hard to see clearly | Clearly visualized, can be zoomed in |
| Changing the refractive index of the medium in real time | Impossible | Adjustable with a slider |
| Safety | Laser safety concerns | No risk |

**Integration opportunity confirmed**: PhET offers capabilities that the physical equipment cannot in "exploring the relationship between wavelength and color" and "predicting and verifying interference fringes," which meets the legitimacy test of TPACK.

**A potential risk was also found**: If students merely "watch animations" instead of "designing experiments, collecting data, and explaining results," the lesson degrades into TK without TPK — technology replacing teaching rather than strengthening it.

### Step 3: Designing the TPACK Intersection

**Target learning outcome**: Students can design a controlled-variable experiment on their own, explain how wavelength determines color, and predict interference fringe spacing.

| Element | Design decision |
|------|---------|
| **CK-driven**: Content goal | Understand the relationship among wavelength, color, and refractive index; be able to calculate fringe spacing (λ = d·sinθ) |
| **PK-driven**: Instructional strategy | Inquiry-based learning (5E model): Engage → Explore → Explain → Elaborate → Evaluate |
| **TK-driven**: Role of technology | PhET "Wave Interference" module: students actively manipulate variables rather than passively watching |
| **TPACK intersection**: Integration rationale | PhET lets students explore, in one class period, a parameter space that would take 3 class periods with physical experiments, directly serving the inquiry skill goal of "controlling variables" |

**Sample lesson plan segment (40 minutes)**:
1. Engage (5 min): The teacher uses PhET to show colored fringes at different wavelengths and asks, "Which variable determines the color?"
2. Explore (20 min): Students design experiments in PhET, and each group submits a record sheet: "I changed \_\_ and observed \_\_"
3. Explain (10 min): Class sharing, with the teacher guiding the derivation of the formula
4. Evaluate (5 min): A quick Google Forms quiz (predict the fringe spacing for a new wavelength)

### Step 4: Assessment and Iteration Planning

**Teacher readiness gaps identified**:
- Mr. Zhou's TK shortfall needs to be addressed first (a 1-day workshop is enough to get started with basic PhET operation)
- Ms. Chen needs to strengthen her TPK: how to shift from a lecture style to letting students operate on their own; peer observation pairing is recommended
- Mr. Lin can serve as the in-house seed teacher, leading peer lesson planning

---

## Result

# TPACK Analysis: Guangming High School "Waves and Light" PhET Integration Assessment

## Knowledge Domain Assessment

| Domain | Current State | Evidence | Gap |
|--------|-------------|----------|-----|
| TK | Lin: strong; Chen: moderate; Zhou: weak | Interviews + PhET hands-on test | Mr. Zhou needs basic training (1 day) |
| PK | Lin: strong (inquiry); Chen: moderate (mostly lecture); Zhou: weak (pure lecture) | Lesson plan review | Chen and Zhou need a 5E instructional design workshop |
| CK | All three strong | Academic background + years of teaching | No significant gap |
| TPK | Lin: moderate (knows it can be used but design is not mature); Chen, Zhou: weak | No student-operation design in lesson plans | Largest gap: how PhET serves inquiry rather than replacing it |
| TCK | Lin: moderate (knows PhET can simulate physical phenomena); Chen, Zhou: weak | Interviews | Need to demonstrate which PhET features correspond to which physics concepts |
| PCK | Lin: strong; Chen: moderate; Zhou: weak | Years of teaching and lesson plan quality | Mr. Zhou's weak PCK is the fundamental constraint on TPACK development |
| TPACK | Lin: emerging (has intent but lacks structure); Chen, Zhou: none | No existing TPACK lesson plans | Design support needed across the board |

## Technology Integration Design

- **Content goal**: Students can manipulate wavelength and medium variables on their own, explain the cause of color, and predict fringe spacing (aligned with the 108 Curriculum Guidelines competency of "inquiry and practice")
- **Pedagogical strategy**: 5E inquiry-based teaching, with students actively designing experiment records rather than watching demonstrations
- **Technology role**: PhET "Wave Interference" provides a continuous parameter space and real-time visualization that physical equipment cannot achieve, directly serving the goal of "systematic exploration of multiple variables"
- **TPACK alignment**: The choice of technology is driven by the PK goal that "students must be able to control variables independently," and PhET's real-time feedback fills the time and safety limits of physical experiments (TCK); the three intersect to justify the integration

## Recommendations

**Immediate actions (before the 2026 school year)**:
1. Mr. Zhou: A 1-day PhET hands-on training (to close the TK gap), paired with PCK strengthening sessions (monthly cross-school co-planning)
2. Ms. Chen: Paired classroom observation, watching one of Mr. Lin's lessons with a focus on "how to design student operation tasks"
3. Everyone: Co-design one standard PhET inquiry worksheet that explicitly requires "students to record their own variable design"

**Structural warning**:
> If Mr. Zhou's PCK does not improve, TK training cannot be converted into effective TPACK. We recommend that the Director of Academic Affairs have Mr. Lin lead this unit in the first semester, with Mr. Zhou serving as an observer, and have Mr. Zhou teach it independently only after his underlying PCK readiness is confirmed.

**Evaluation plan (end of the 2026 school year)**:
- Use the Schmidt et al. (2009) TPACK survey for pre/post teacher self-assessment
- Add one classroom observation (scoring criterion: share of time students actively manipulate variables > 60%)
- Student learning outcome: target accuracy rate for fringe spacing calculations > 75% (the historical average with physical experiments is 58%)
```
