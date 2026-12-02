# Example: Taxi Operators Lobby to Block Ride-Hailing Platform Legislation

## Scenario

In early 2023, a county council in Taiwan was reviewing a draft "Online Ride-Hailing Platform Management Ordinance." The core provisions of the draft required:

- Platforms must hold a county-issued "Platform Operator License" (fee NT$5 million, renewed annually)
- Each vehicle joining a platform must pay an additional "Safety Management Fund" of NT$12,000 per year
- During daily peak hours (7–9am, 5–8pm), the number of vehicles a platform may dispatch must not exceed 30% of the total number of traditional taxis

The county taxi trade association (representing about 8,000 licensed taxis) actively supported the draft and gave councillors campaign donations totaling NT$32 million. The opposing side (Uber Taiwan and the ride-hailing app run by Taiwan Taxi Fleet) relied mainly on media PR and did not lobby individual councillors directly. A policy researcher wants to use public choice theory to assess the social cost of the draft if it passes, and to explain why rational councillors would support it.

---

## Analysis

### Step 1 — Identify the Political Market

| Actor | Objective Maximized | Key Constraint |
|------|-----------|---------|
| County councillors (27 seats) | Vote maximization (probability of re-election) | Four-year term; need campaign funding |
| Taxi association | Protecting existing rents (license premium) | Organizing costs are shared among 8,000 members |
| Ride-hailing platforms | Market share and profit | Dispersed users find collective action difficult |
| Passengers (county population about 1.2 million) | Cheap, convenient transportation | Rational ignorance: each vote's influence approaches zero |
| County regulatory agency | Budget size and expanded discretion (Niskanen) | Central government regulatory framework |

**Key asymmetry**: The association has 8,000 members with concentrated interests; passengers number 1.2 million with dispersed interests. Olson's logic of collective action predicts that even if the draft makes each passenger pay NT$800 more per year (about NT$960 million in total losses), the incentive for any single passenger to mobilize is close to zero, and organized resistance is almost nonexistent.

---

### Step 2 — Apply the Models

#### Model A: Limits of the Median Voter Theorem

On a single policy dimension ("regulatory intensity"), if voter preferences are single-peaked, the median voter should prefer moderate regulation. However, this case involves multiple dimensions (safety, job protection, consumer welfare), and preference rankings cannot be linearized, producing an Arrow cycle:  
- A majority supports "safety > convenience"  
- A majority supports "job protection > safety costs"  
- A majority supports "low fares > job protection"  

→ There is no stable majority equilibrium, so councillors have the discretion to choose whichever coalition serves their own interests.

#### Model B: Rent-Seeking (Tullock, 1967)

Estimated taxi license premium under regulatory protection:

```
傳統計程車牌照市場價格（2022 年均值）：NT$150,000／張
無溢價的合理車輛殘值（無牌照保護）：NT$30,000／張
牌照租值（每張）：NT$120,000
全縣總租值：NT$120,000 × 8,000 張 = NT$9.6 億
```

The amount the association is willing to spend to protect this rent:

```
遊說支出（競選獻金 + 公關）：NT$3,200 萬
占總租值比率：3,200 萬 / 96,000 萬 ≈ 3.3%
```

> Tullock rectangle: The NT$960 million in rents is partially dissipated by competitive lobbying. If rival platforms matched with equal resources, the total resources wasted by society would approach the value of the rent itself (here, because platform lobbying is insufficient, dissipation remains low, but the loss of consumer surplus has already occurred).

#### Model C: Logrolling

Before the council vote on the draft, councillors aligned with the association traded their support for an urban renewal floor-area bonus bill (which mainly benefits councillors backed by real estate developers) in exchange for the latter's votes for the ride-hailing draft. Neither bill could win a majority on its own; the vote trade lets both pass. This is classic minority-benefit legislation, with the majority of passengers (mildly opposed to both policies) shut out.

---

### Step 3 — Estimate the Cost of Government Failure

| Cost Category | Estimate Notes | Amount (NT$) |
|---------|---------|------------|
| Rent-seeking expenditure (association) | Donations + PR activities | 32 million |
| Rent-seeking expenditure (platforms) | Media PR, legal fees | 8 million (estimated) |
| Consumer surplus loss (higher fares) | Dispatch cap of 30% → peak supply shortfall → fares estimated to rise 15% → 1.2 million people each pay NT$800 more per year | 960 million per year |
| X-inefficiency (license review agency) | 8 new staff positions, administrative costs | 4.8 million per year |
| Total static social cost (first year) | | **≈ NT$1.01 billion** |

**Compared with market failure**: If ride-hailing does have a safety externality (more accidents), the estimated increase in annual accident costs is about NT$40 million (per the county transportation bureau's own report).  

→ Government intervention corrects a market failure of NT$40 million but introduces a government failure of NT$1.01 billion, for a **net social loss of about NT$970 million**.

---

### Step 4 — Institutional Reform Recommendations

The core problem with the current draft is that regulatory power is concentrated in a single agency with no competitive pressure. Recommended alternatives:

1. **Replace quotas with performance standards**: Remove the dispatch cap and instead set minimum standards based on accident rates and passenger ratings, revoking the licenses of those who fall short. This eliminates the supply distortion while preserving safety incentives.  
2. **Switch license fees to an actuarial basis**: Cap fees at actual regulatory cost, with public accounting, to prevent the agency from maximizing its budget.  
3. **Sunset clause**: The ordinance automatically expires after 3 years, and may be extended only if market failure is shown anew, reversing the political inertia of "regulation exists by default."  
4. **Tiebout competitive pressure**: Encourage neighboring counties to open to competition so that consumers can use services across county lines, weakening any single local government's ability to protect rents.

---

## Result

```markdown
## Public Choice Analysis: 網約車平台管理自治條例草案

### Political Actors
| Actor           | Objective             | Key Constraint         |
|----------------|-----------------------|------------------------|
| 縣市議員        | 連任票數極大化         | 競選資金依賴公會等集中利益方 |
| 計程車公會      | 保護 NT$9.6 億牌照租值 | 組織成本由 8,000 會員平攤 |
| 網約車平台      | 市場份額與利潤         | 使用者分散，難以轉化為政治壓力 |
| 縣市乘客        | 便宜、便利的運輸       | 理性無知：單票影響力 ≈ 0 |
| 縣府監理機關    | 預算與裁量權擴張        | 中央法規框架 |

### Model Applied
- **Framework**: 租值追尋（主）+ Logrolling（次）+ Niskanen 機關預算極大化
- **Prediction**: 公會以 NT$3,200 萬遊說保護 NT$9.6 億租值，理性議員接受獻金並藉票倉交換通過草案；乘客因理性無知不組織反對
- **Observed outcome**: 草案以 17:10 通過一讀，符合公共選擇預測；反對票來自都市選區（網約車使用率較高）議員

### Government Failure Costs
| Cost Category          | Estimate / Description |
|-----------------------|----------------------|
| 租值追尋支出（雙方合計） | NT$4,000 萬（首年）|
| 消費者剩餘損失（供給扭曲） | NT$9.6 億／年 |
| 行政 X 低效率 | NT$480 萬／年 |

### Market Failure vs. Government Failure
- **Market failure being addressed**: 網約車安全外部性（縣府估 NT$4,000 萬／年事故成本）
- **Government failure introduced**: 租值追尋耗散 + 消費者剩餘損失共 NT$10.1 億／年
- **Net assessment**: 介入**惡化**社會福利；淨損失約 NT$9.7 億／年。政策表面為「安全管理」，實質為牌照保護法案。

### Institutional Recommendations
1. **以績效標準取代數量配額**：刪除 30% 派遣上限，改設事故率門檻（如每百萬趟次事故數不得高於計程車業均值的 1.2 倍），超標停牌。
2. **許可費精算公開化**：費用以實際監理成本為上限並每年公告，防止機關預算極大化。
3. **3 年落日條款**：要求重新舉證市場失靈才能展延，打破「默認管制存在」的政治均衡。
4. **跨縣服務開放**：允許持鄰近縣市許可的平台跨境接單，引入 Tiebout 競爭，削弱地方保護主義誘因。
```

Skipped: the code blocks (including the Result markdown template) are left in the original Chinese because your rules say to translate only comments inside code. The template's user-facing text may need translating if it's meant to be shown to an English buyer. Also, I converted the Chinese number units (萬, 億) to Western figures in the prose and tables, so please spot-check those figures.
