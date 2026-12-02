# Example: Picking Efficiency Drops After Warehouse Automation Goes Live

## Scenario

**Meihua Logistics (梅花物流)** is a mid-sized third-party warehousing operator in Taiwan. It serves about 40 e-commerce brand clients and ships an average of 8,000 items per day. In Q3 2025 it rolled out WMS 2.0 (a warehouse management system upgrade), whose core features include:

- System-assigned tasks replace manual judgment of picking routes
- Electronic labels (Put-to-Light) replace paper pick lists
- A real-time inventory visibility dashboard

Six weeks after go-live, the IT department reported that the system was running normally, with an error rate below 0.3%. But the warehouse supervisor reported:

- Average daily shipments fell from 8,000 items to 6,200 items (-22%)
- Overtime hours for pickers rose by 35%
- Veteran employees submitted transfer requests, and 3 have already left
- Informal "system workaround" behavior has appeared: employees privately note batch sequences on paper and then back-fill them into the WMS

Management is puzzled: "The system is technically perfectly fine. Why is it slower instead?"

---

## Analysis

### Step 1 — Social Subsystem Inventory

We interviewed the picking team lead and 12 senior employees to map out the social subsystem before go-live:

| Element | Pre-go-live state | Potential problem |
|---------|-----------|------------|
| Roles and skills | Senior employees have "warehouse spatial memory" and know where products are stored and which items are exceptions; new hires need 2 weeks of shadowing | WMS 2.0 hands route decisions to the system, stripping this skill away |
| Team structure | Picking is organized by "team": veterans mentor new hires, cover for one another, and the team lead can coordinate in real time | The system assigns tasks to individuals, breaking up team collaboration and removing the team lead's room to coordinate |
| Culture and norms | Before peak season, employees voluntarily "pre-stage stock" to buffer the peak; word-of-mouth blacklists of problem items | The system cannot absorb tacit knowledge; pre-staging conflicts with WMS inventory |
| Employee autonomy | High: employees decide picking order, batch merging and exception handling themselves | The system locks down the task-assignment logic, so employees cannot make legitimate adjustments |

### Step 2 — Technical Subsystem Inventory

| Element | Post-go-live state | Problem |
|---------|-----------|------|
| Technical tools | The WMS 2.0 algorithm assigns tasks by FIFO + shortest path; Put-to-Light gives real-time feedback | The algorithm ignores the picker's current location, so route efficiency is lower than veterans' intuitive judgment |
| Process | The system forces order-by-order confirmation and does not allow batch picking | In e-commerce peak hours (evening 19:00-22:00), 60% of orders are concentrated, and the order-by-order mode becomes a bottleneck |
| Physical environment | Put-to-Light indicators are densely packed; employees report visual fatigue | Light-recognition error rates rise after 3 consecutive hours of work |
| Key variance points | Item relocation (vendors changing SKU locations), customer-noted shipments (specified packaging materials), damaged-item replacement | All require human judgment, but the WMS process has no exception-handling node, so employees can only "finish first and fix the order afterward" |

### Step 3 — Interdependency and Misalignment Analysis

| Technical change | Impact on social subsystem | Severity |
|---------|--------------|--------|
| System assignment replaces autonomous route judgment | Senior employees' spatial memory and batching skills are forced into idleness; high frustration triggers resignations | 🔴 High |
| Mandatory order-by-order confirmation | Breaks up the existing "team collaboration + batch picking" culture; peak-hour capacity bottleneck worsens | 🔴 High |
| No exception-handling node | Employees are forced to develop "off-system workarounds" for everyday variance, accumulating an informal dual-track workload | 🔴 High |
| Put-to-Light indicator design | Replaces verbal communication and paper batches, but visual fatigue reduces reliability over long shifts | 🟡 Medium |
| Real-time inventory dashboard | Helpful to the warehouse supervisor, with no direct benefit to pickers' daily work | 🟢 Low |

**Core diagnosis**: The technical-subsystem optimizations in WMS 2.0 (algorithmic task assignment, real-time tracking) took no account of the social subsystem's collaboration patterns and tacit knowledge. Responsibility for variance control was "moved up" into the system, but the system lacks the flexibility of human judgment, so variance is actually handled less efficiently.

### Step 4 — Joint Optimization Recommendations

| Principle | Current gap | Recommended action |
|------|---------|---------|
| **Minimal critical specification** | The WMS locks all task-assignment logic, leaving employees zero autonomy | Open up a "batch-merge picking" mode (let employees merge up to 5 orders in the same aisle); the system keeps tracking but does not force the sequence |
| **Variance control at the source** | For exceptions such as item relocation, damaged-item replacement and customer-specified packaging, employees must handle them outside the system and back-fill later | Add an "exception-handling node" to the WMS so employees can flag and resolve issues on the spot; the system records them automatically for later analysis |
| **Boundary management** | Orders concentrate in peak hours but the system has no flexible capacity scheduling | Introduce "Wave Picking": the system releases orders in batches every 30 minutes, and team leads can see the whole team's load and reallocate, restoring room for team coordination |
| **Support congruence** | Performance KPIs are still measured as "items per person per hour", which contradicts the system's forced order-by-order mode | Change the KPI to "wave completion rate + error rate", including contribution to exception handling; redesign a "system super-user" role for senior employees to institutionalize their tacit knowledge |

---

## Result

```markdown
## Sociotechnical Analysis: 梅華物流 WMS 2.0 導入

### Social Subsystem
| Element | Current State | Issues |
|---------|-------------|--------|
| 角色與技能 | 資深員工具備高價值空間記憶與批次判斷能力 | 技能被系統剝奪，觸發離職 |
| 團隊結構 | 組協作 + 老帶新模式 | 個別派單打散協作，組長失去調度權 |
| 文化與規範 | 高度自主的隱性知識共享文化 | 系統無法承接，轉為繞道行為 |
| 員工自主性 | 上線前高，上線後接近零 | 心理挫折 + 效率下降的雙重損失 |

### Technical Subsystem
| Element | Current State | Issues |
|---------|-------------|--------|
| 技術工具 | WMS 2.0 演算法派單；Put-to-Light | 路徑演算法效率低於老鳥判斷；燈號視覺疲勞 |
| 流程 | 強制逐單確認 | 旺峰瓶頸，日均產能 -22% |
| 環境 | Put-to-Light 密集燈號陣列 | 長時間後辨識錯誤率上升 |
| 關鍵變異點 | 品項換位、破損替換、客指包材 | 無例外節點，員工被迫雙軌作業 |

### Interdependency Map
| Technical Change | Social Impact | Severity |
|-----------------|--------------|----------|
| 演算法鎖死派單順序 | 資深技能閒置 → 離職潮 | 🔴 高 |
| 逐單強制確認 | 組協作解體 → 旺峰瓶頸 | 🔴 高 |
| 無例外處理節點 | 合法繞道消失 → 非正式雙軌作業 | 🔴 高 |
| Put-to-Light | 取代口語協調 → 視覺疲勞 | 🟡 中 |

### Joint Optimization Recommendations
| Principle | Current Gap | Recommended Action |
|-----------|-----------|-------------------|
| 最小關鍵規格 | 系統鎖死所有決策 | 開放批次合併揀貨（5 單/批次），系統追蹤不強制順序 |
| 變異就源控制 | 例外只能系統外補登 | WMS 新增例外處理節點，就地標記並自動記錄 |
| 邊界管理 | 無彈性產能調度 | 導入 30 分鐘波次釋單，恢復組長調度空間 |
| 支持一致性 | KPI 與新流程矛盾 | 改為波次達成率 KPI；設立資深員工超使用者角色 |

### Implementation Priorities
1. **立即（Week 1-2）**：開放批次合併模式 + 例外處理節點（系統設定調整，無需二次開發）
2. **短期（Month 1）**：上線波次揀貨排程；更新 KPI 計算邏輯
3. **中期（Month 2-3）**：系統化資深員工隱性知識（超使用者訪談 → 內建系統提示）；評估 Put-to-Light 燈號佈局是否需調整
4. **驗收指標**：日均出貨量回升至 7,500 件以上；加班時數降回基準線；離職率回穩
```

> **Key insight**: WMS 2.0 is technically sound: the algorithm is correct and the error rate is low. The problem is that it moves the responsibility for "variance control" away from the employees closest to the point of variance and hands it to a system with no human flexibility of judgment. The resistance is not Luddism; it is a rational response by employees to the substantive downgrading of the social subsystem.
