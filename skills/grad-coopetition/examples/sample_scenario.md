# Example: TensorScale vs. the AI Inference Stack

## Scenario

**TensorScale** (fictional, a Taiwanese AI inference chip startup, Series C in 2025, valued at $1.2 billion) is drafting its 2026 market strategy. Its flagship chip, the TS-X1, delivers about 2.2x the price-performance of the NVIDIA H100 on LLM inference workloads, but its market share is under 3%.

The CEO puts a question to the strategy team: "How should we think about NVIDIA? Are they our ceiling, or a partner we can work with? AWS buys our chips, but they're also building Trainium themselves. What kind of relationship is that?"

---

## Analysis

### Step 1: Map the Value Net

**Center node**: TensorScale (TS-X1 inference chip)

| Role | Players | Dual-role notes |
|------|---------|-----------------|
| **Customers** | AWS, Azure, GCP, CoreWeave, Lambda Labs | AWS is both a customer (buys TS-X1) and a competitor (builds Trainium in-house) |
| **Suppliers** | TSMC (wafer fabrication), Quanta (board assembly), NVIDIA (indirect dependency via the CUDA ecosystem) | NVIDIA does not supply directly, but its software standard effectively controls TensorScale's interoperability costs |
| **Competitors** | NVIDIA (H100/B200), AMD (MI300X), AWS Trainium, Google TPU | Pure competition: they fight for the same inference workload budgets |
| **Complementors** | PyTorch / vLLM / TensorRT-LLM open-source communities, Anthropic / Mistral / Meta AI (model developers), MLPerf benchmark maintainers | The more smoothly their models and frameworks run on TS-X1, the more valuable TS-X1 becomes in the market |

**Key dual roles identified**:
- **NVIDIA**: Competitor (takes orders) plus indirect "rule-setter" (the CUDA ecosystem determines software porting costs) → can be exploited at the Tactics level
- **AWS**: Customer (38% of 2025 revenue) plus competitor (Trainium erodes TS-X1 orders inside AWS)
- **Meta AI**: Complementor (Llama models optimized to run on TS-X1) plus potential customer (builds its own inference clusters)

---

### Step 2: Assess Added Value

**Define the "total value of the game"**: the AI inference infrastructure market is estimated at $42 billion in 2026 (Gartner estimate)

| Player | Total value with player | Total value without player | Added Value | Assessment |
|--------|------------------------|---------------------------|-------------|------------|
| **TensorScale** | $420B | $415B (H100 fills the gap, but at +30% cost) | **~$5B** | Medium; replaceable, but replacement cost is significant |
| **NVIDIA** | $420B | $210B (inference performance collapses, market shrinks) | **~$210B** | Extremely high; nearly irreplaceable |
| **AWS (as customer)** | $420B | $378B (loses the largest deployment channel) | **~$42B** | High; but single-customer concentration risk for TensorScale is too high |
| **vLLM community** | $420B | $390B (inference throughput drops, adoption slows) | **~$30B** | High; a free contribution with enormous impact |

**Conclusion**: TensorScale's Added Value is low, because NVIDIA can replace it and it lacks a software moat. The core strategic goal is to **raise its own Added Value**, not to compete head-on with NVIDIA.

---

### Step 3: Apply PARTS Framework

| Lever | Current State (2025 Q4) | Recommended Change (2026) |
|-------|------------------------|--------------------------|
| **Players** | The market is dominated by NVIDIA; independent clouds (CoreWeave, Lambda Labs) are still small | Actively nurture the growth of independent clouds (discounted pricing, joint marketing); bring model makers such as Mistral and Cohere in as design partners to add complementor nodes |
| **Added Value** | TS-X1's cost advantage is real, but software porting costs eat up 40% of it | Launch **TS Inference Runtime (TIR)**: a CUDA-compatible API layer that lets existing PyTorch models run on TS-X1 with zero changes. Goal: reduce porting cost to $0 so the full 2.2x advantage lands |
| **Rules** | CUDA is the de facto standard; MLPerf benchmarks are defined by the big vendors | Co-propose an **Open Inference Standard (OIS)** with AMD and Intel Habana, shifting the evaluation focus from training throughput to "inference dollar efficiency", which is TensorScale's strength |
| **Tactics** | TensorScale avoids talking about NVIDIA, and the market perceives it as "just another challenger" | Publicly announce an **NVIDIA compatibility strategy** (a cooperation signal) to remove customers' switching concerns; at the same time, quietly deepen the model-optimization partnership with Meta AI to build a differentiated barrier |
| **Scope** | Focused on cloud data center inference | Expand the game to **edge inference** (automotive, industrial IoT), where NVIDIA's presence is fragmented and TensorScale's low-power design has a structural advantage; establish a beachhead in edge to reinforce the cloud brand in return |

---

### Step 4: Design Co-opetition Strategy

**Counterparty: NVIDIA**
- **Cooperate**: Accept the reality of the CUDA ecosystem, invest in the TIR compatibility layer, and coexist with NVIDIA DGX Cloud (different workloads)
- **Compete**: Target budgets for pure inference scenarios (not training), leading with the TCO advantage
- **Boundary rules**: Technical exchange is limited to public APIs; never disclose TS-X1 microarchitecture details or customer lists to NVIDIA

**Counterparty: AWS**
- **Cooperate**: Maintain the AWS Marketplace listing; jointly publish a benchmark whitepaper for TS-X1 on EC2
- **Compete**: Proactively build optimized versions for AWS's rival clouds (Azure ML, GCP Vertex) to avoid single-customer dependency
- **Boundary rules**: AWS's purchase contracts contain no exclusivity clauses; roadmap information is shared 90 days in advance rather than 180 days

**Counterparty: vLLM / Meta AI (complementors)**
- **Cooperate**: Go all in; assign 3 engineers to work embedded in the vLLM open-source community, and fund official optimization of Meta's Llama on TS-X1
- **Compete**: Not applicable. The stronger the complementors, the stronger TensorScale
- **Boundary rules**: Contributed optimization kernels are open-sourced, but TIR's underlying scheduling algorithm stays closed-source

---

## Result

```markdown
# Co-opetition Analysis: TensorScale (TS-X1 inference chip, 2026 strategy)

## Value Net Map
- Customers: AWS (38% of revenue), Azure, GCP, CoreWeave, Lambda Labs
  → AWS dual role: customer + Trainium competitor
- Suppliers: TSMC, Quanta
- Competitors: NVIDIA H100/B200 (primary), AMD MI300X, AWS Trainium, Google TPU
  → NVIDIA dual role: competitor + de facto rule-setter (CUDA standard)
- Complementors: PyTorch/vLLM communities, Anthropic/Mistral/Meta AI (model makers), MLPerf
  → Meta AI dual role: complementor + potential large customer

## Added Value Assessment
| Player | Added Value | Leverage |
|--------|-------------|----------|
| TensorScale | ~$5B (medium; replaceable) | Low; needs to be raised to High via TIR |
| NVIDIA | ~$210B | Extreme |
| AWS (customer role) | ~$42B | High |
| vLLM community | ~$30B | High (and free) |

## PARTS Analysis
| Lever | Current State | Recommended Change |
|-------|---------------|-------------------|
| Players | NVIDIA dominates; independent clouds are tiny | Nurture independent clouds such as CoreWeave; bring model makers in as design partners |
| Added Value | 2.2x price-performance diluted by porting costs | Launch the TIR compatibility layer, bringing porting cost to zero |
| Rules | CUDA is the de facto standard | Co-propose OIS to shift the evaluation axis toward inference dollar efficiency |
| Tactics | Fuzzy market perception | Publicly announce NVIDIA compatibility (lowers customer concerns) + quietly deepen Meta Llama optimization (differentiated barrier) |
| Scope | Cloud data centers only | Expand into the edge inference market, where NVIDIA's presence is fragmented |

## Co-opetition Strategy
- **With NVIDIA**: Cooperate on API compatibility ｜ Compete for inference-specific budgets ｜ Boundary: never share microarchitecture or customer lists
- **With AWS**: Cooperate on Marketplace exposure ｜ Compete on multi-cloud presence (proactively serve Azure/GCP) ｜ Boundary: no exclusivity clauses, roadmap shared 90 days ahead
- **With vLLM/Meta AI**: Full cooperation, no competitive dimension ｜ Boundary: optimization kernels open-sourced, TIR scheduling algorithm closed-source
```

**Core insight**: TensorScale's biggest mistake is treating NVIDIA purely as an enemy. The real leverage lies in **changing the rules of the game**: use TIR to let the CUDA ecosystem endorse TS-X1, use OIS to move evaluation standards toward its own strengths, and use complementors (vLLM, Meta AI) to amplify its own Added Value. Competing head-on with NVIDIA means losing at a game the other side designed.
