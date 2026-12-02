# Example: Assessing National Competitive Advantage for India's Entry into Logic Foundry

## Scenario

Priya Mehta, an analyst at a US private equity fund, is evaluating a co-investment opportunity: a new logic foundry in Gujarat, India, targeting the 28nm process node, with volume production planned for 2028.

The question: compared with Taiwan, is India's diamond for logic foundry strong enough to support a globally competitive operator between 2028 and 2035?

Data on hand: TSMC's 2023 annual report, the India Semiconductor Mission (ISM) policy white paper, and Gartner's 2024 semiconductor supply chain report.

---

## Analysis

### Step 1: Define the Industry Scope

**Industry**: Logic foundry, 28nm and below, excluding memory and OSAT (outsourced semiconductor assembly and test, i.e. back-end packaging and testing).

Rationale: 28nm is the dividing line for "advanced mature nodes." It requires a more complete local support ecosystem than 40nm and above, but unlike 5nm and below it does not depend entirely on EUV. This node is the explicit target of India's policy white paper and is the core of the project Priya is evaluating.

---

### Step 2: Analysis of the Four Determinants

#### 1. Factor Conditions

**Basic factors**:
- The average power outage rate in Indian industrial zones is about 4% (vs. <0.01% in Hsinchu Science Park); ultra-pure water infrastructure is nearly nonexistent and must be built entirely in-house, adding roughly $120M in capex
- Land acquisition at the Gujarat site is complete, but the environmental impact assessment (EIA) permit takes an average of 18 months

**Advanced factors**:
- The IIT system produces about 800 semiconductor-related engineers a year, but almost none have hands-on fab training (the "tacit knowledge" of Taiwan's 40 years of fabs cannot be transplanted)
- IC design talent is strong (Qualcomm and MediaTek R&D centers in Bangalore), but the manufacturing talent pool is thin
- Taiwan: NTU / NYCU / NTHU produce about 3,000 relevant engineers a year; ITRI provides cutting-edge process R&D support; the Hsinchu cluster creates a fluid engineer labor market

**Assessment**: Taiwan → **Strong**; India → **Weak** (the advanced-factor gap is the largest structural obstacle)

---

#### 2. Demand Conditions

**India**:
- Domestic semiconductor consumption is mainly mature-node (automotive MCUs, power devices) and is almost entirely imported
- No top-tier global fabless customer places 28nm orders in India yet; local IC design companies are small and technically less advanced
- The first batch of ISM-approved players (Tata, CG Power) are all positioned in 28–40nm mature nodes, not advanced logic

**Taiwan**:
- Apple, NVIDIA, AMD, and MediaTek supply the most technologically advanced orders, creating "demand that pulls the technology roadmap"
- Customers lock in advanced-node capacity 18–24 months ahead, which keeps TSMC investing in R&D
- Local fabless firms (MediaTek, Novatek, Realtek) provide a dense iteration training ground at mature nodes

**Assessment**: Taiwan → **Strong**; India → **Weak to Moderate** (volume exists but at a low technology level, with no local demand for advanced nodes)

---

#### 3. Related and Supporting Industries

**Taiwan** (within a 10 km radius of Hsinchu Science Park):
- Equipment: local suppliers such as Grand Plastic and ScientechA; ASML, TEL, and LAM all run service centers, with parts arriving at the fab in <24h
- Materials: photoresist, specialty gases, and CMP slurry are supplied locally, with customs clearance in <24h
- Packaging: ASE and SPIL can integrate front-end and back-end, supporting chiplet advanced packaging
- A complete EDA / IP licensing ecosystem

**India**:
- Almost no domestic semiconductor equipment makers; Applied Materials' India supplier program is still at an early stage
- Photoresist and specialty gases are entirely imported, with customs clearance averaging 3–5 days → high downtime cost for emergency repairs
- Micron's memory packaging plant (Gujarat) and CG Power (Sanand) are under construction and due to start production in 2026, but they are memory-oriented, not logic support
- The IC design EDA tool licensing ecosystem is complete, and it is the only genuine strength

**Assessment**: Taiwan → **Strong**; India → **Weak** (IC design periphery is strong but isolated; manufacturing periphery is almost empty)

---

#### 4. Firm Strategy, Structure & Rivalry

**Taiwan**:
- The vertical-disaggregation model (separate fabless and foundry) originated here, with deep management heritage
- UMC, PSMC, and VIS have competed with TSMC over the long term; process engineers move between fabs, giving high knowledge density
- TSMC's shift-based competition and yield-KPI culture have forged execution discipline that is unmatched globally

**India**:
- Tata Electronics and CG Power are both first-time entrants to foundry, with no mutual competitive pressure
- The conglomerates' long-term capital can absorb high capex, but they lack the process-management heritage of a foundry
- The software services industry is strong, but its culture is client-service oriented, and manufacturing competition is concentrated in labor-intensive sectors

**Assessment**: Taiwan → **Strong**; India → **Weak** (lacks competitive pressure and manufacturing management heritage)

---

### Step 3: Government and Chance

**Government**:
- India's ISM subsidy rate reaches 50% of fab cost, which is highly attractive; but the first phase ran 14 months late, and environmental permits take 18 months
- Taiwan's Chips Act gives a 25% R&D investment tax credit; science park land procedures take 6–9 months; power and water allocation is prioritized

**Chance**:
- The US-China technology war accelerates "China +1" demand, a positive for both Taiwan (mature ecosystem) and India (subsidy window)
- ASML EUV export controls: India's sub-7nm route is almost infeasible before 2030, while 28nm is unaffected
- Geopolitical risk premiums push global customers to seek alternatives to Taiwan, but "alternatives" require a mature ecosystem, and the time window is short

---

### Step 4: Assessing the Strength of the Diamond System

**Taiwan's reinforcing loop**:  
Advanced demand (Apple / NVIDIA) → drives advanced factors (more engineers, ITRI R&D) → attracts world-class equipment makers → denser supporting industries → more competitors → harder to replicate. This is a self-reinforcing positive-feedback system, and barriers to entry rise over time.

**India's lock-in problem**:  
Demand gap (no local advanced-node customers) × supporting-industry gap (no local equipment / materials suppliers) = chicken-and-egg deadlock. Subsidies can break the short-term funding barrier, but cannot close the gap in tacit knowledge and ecosystem density within 5 years.

---

## Result

```markdown
# Diamond Analysis: Logic Foundry (28nm) in India vs. Taiwan

## Determinant Ratings
| Determinant | India — Key Evidence | Rating |
|-------------|----------------------|--------|
| Factor Conditions (basic/advanced) | 電力不穩、超純水基礎設施缺乏；製造工程師人才池薄弱，隱性知識不可移植 | Weak |
| Demand Conditions | 國內需求集中成熟製程；無先進製程本地 fabless 客戶拉動技術路線 | Weak–Moderate |
| Related & Supporting Industries | IC 設計週邊強；製造設備、材料清關慢、封裝配套為記憶體導向非邏輯 | Weak |
| Firm Strategy, Structure & Rivalry | 首批廠商互無競爭、缺晶圓代工管理基因；軟體服務強但文化不同 | Weak |

## External Variables
- Government: ISM 補貼率高（50%）但執行延遲 14 個月；台灣補貼小但執行效率高、配套完整
- Chance: 地緣政治為印度開窗；EUV 管制限制先進製程路線但 28nm 不受影響

## System Assessment
- Reinforcing loops: 台灣三角強化（先進需求 ↔ 進階要素 ↔ 支援產業密度），進入障礙隨時間遞增
- Weak links (India): 製造支援產業缺口 × 先進製程需求缺口 → 雞蛋死鎖，補貼無法快速填補
- Overall: **India = Weak for 28nm logic foundry (2024–2030)**；40nm 以上成熟製程為 Moderate
- Recommendations:
  1. 短期：投資標的調整為 40nm 成熟製程或 OSAT，鑽石強度支撐，IRR 風險可控
  2. 中期：追蹤 ISM 第二期執行進度（預計 2027Q1）及本土設備供應商成熟度
  3. 長期：印度需求條件突破前（本土 fabless 崛起或全球大廠明確轉單），28nm 投資的製造 OEE 損失估計 8–12%（設備進口依賴），風險溢價過高
```

**Investment recommendation**: The current plan (28nm, volume production in 2028) lacks the diamond strength to support world-class competitiveness. If the plan is adjusted to 40nm + advanced packaging (chiplet integration), India's diamond can reach Moderate within the 2026–2032 window and the investment case holds. We recommend including a "process upgrade option" clause, to be evaluated for exercise once supporting industries have matured.
