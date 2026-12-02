# Example: Blockchain Suitability Assessment for a Taiwan Seafood Traceability Platform

## Scenario

**Company:** FreshTrace Co. (鮮道科技), a Taiwanese startup founded in 2024  
**User question:**

> We are helping Taiwan's Fisheries Agency and five large seafood wholesalers build a "seafood traceability system". Every step is recorded: offshore catch, landing at port, cold-chain transport, wholesale market auction, and final delivery to restaurants.
>
> The government officials, wholesalers and restaurant owners don't trust one another, and each worries the others will falsify records (especially the origin label). The Fisheries Agency requires that no single party can unilaterally alter the data, and that the data be open to consumers for lookup.
>
> We're considering a blockchain. But our engineer says "PostgreSQL plus an audit log is enough", and our PM says "a blockchain is more convincing". Who is right?

**Background figures:**
- Participants: Fisheries Agency (1) + large wholesalers (5) + cold-chain logistics (2) + restaurants (300+)
- Expected write volume: about 4,000 traceability records per day
- Query volume: about 50,000 consumer QR-code lookups per day
- Required retention: 10 years
- GDPR / Taiwan Personal Data Protection Act: fishing vessel crew names must be stored (but need not be deleted, as they are operational records)

---

## Analysis

### Phase 1: Input Validation — The Four Blockchain Suitability Criteria

| Criterion | Question | Status in this case | Met? |
|------|------|----------|--------|
| Multiple mutually distrusting writers | Government, wholesalers, logistics and restaurants each upload data | ✅ The three parties clearly distrust one another, and the Fisheries Agency is the referee rather than a neutral party | ✅ |
| Need for immutability | Once the origin label is on-chain, no single party can change it | ✅ Explicitly required by the Fisheries Agency, to prevent businesses from retroactively altering records | ✅ |
| No trusted central authority | The Fisheries Agency is a government body, but wholesalers question its neutrality | ✅ Businesses do not trust a system maintained unilaterally by the government | ✅ |
| Need for public verifiability | Consumers must be able to verify for themselves, not merely "trust what the vendor says" | ✅ Consumers scanning a code need to see verifiable on-chain data | ✅ |

**Gate result: 4/4 criteria met → blockchain is justified.**

The engineer's "PostgreSQL + audit log" is technically feasible, but it cannot solve the **trust problem**: who maintains the audit log? The Fisheries Agency. Why would wholesalers believe the Fisheries Agency's audit log hasn't been tampered with? That is exactly the problem a blockchain exists to solve.

---

### Phase 2: Core Architecture Design

**Participant analysis (Who doesn't trust whom?)**

```
漁業署  ←→  不信任  ←→  批發商（懷疑產地造假）
批發商  ←→  不信任  ←→  物流（懷疑冷鏈斷鏈）
餐廳    ←→  不信任  ←→  批發商（懷疑以次充好）
消費者  ←→  不信任  ←→  整個供應鏈
```

(Fisheries Agency ←→ distrusts ←→ wholesalers (suspects origin fraud); wholesalers ←→ distrust ←→ logistics (suspect cold-chain breaks); restaurants ←→ distrust ←→ wholesalers (suspect substitution of inferior goods); consumers ←→ distrust ←→ the entire supply chain.)

**Choosing the blockchain type:**

- **Public chain (Ethereum)**: High write cost (a gas fee per transaction), so 4,000 writes per day on mainnet is unaffordable; TPS is insufficient; ❌
- **Private chain**: Anyone can reset it, which defeats immutability; ❌
- **Permissioned consortium chain**: Known participants (Fisheries Agency + 8 businesses), high TPS, low energy use, regulatory compliance; ✅

**Choosing the consensus mechanism:**

- PoW: High energy use, unnecessary; ❌
- PoS: Suited to public-chain scenarios; ❌
- **PBFT (Practical Byzantine Fault Tolerance)**: Known validator nodes, fast finality (2 seconds), tolerates malicious nodes up to f < n/3; ✅

**Platform choice: Hyperledger Fabric**
- Reasons: Supports Channel isolation for sensitive business data (wholesale prices need not be visible to everyone); natively supports MSP (Membership Service Provider) for managing each party's credentials; Linux Foundation open-source compliance is an advantage in Taiwan government IT procurement.

**Block structure (traceability records in this case):**

```
Block Header:
  prev_hash:       sha256(前一個區塊 header)
  merkle_root:     sha256(本批次所有溯源交易)
  timestamp:       2025-03-15T08:23:11+08:00
  block_number:    18472

Transaction (單筆溯源紀錄):
  tx_id:           "CATCH-20250315-002341"
  actor:           "批發商_大洋水產"  (MSP 憑證簽署)
  action:          "transfer"
  fish_batch_id:   "TUNA-20250315-KH001"
  location:        "高雄前鎮漁港"
  weight_kg:       320
  temperature_c:   -18
  prev_actor:      "漁船_永泰168號"
```

**Handling the Oracle Problem:**

The biggest risk in this case is not tampering with on-chain data, but data that is false before it ever goes on-chain.  
The remedy: the Fisheries Agency installs IoT sensors (scale + GPS + thermometer) at landing docks to upload data automatically, reducing manual entry. This is only a mitigation and cannot eliminate the risk entirely.

---

### Phase 3: Verification

**Re-check: would a simpler approach be enough?**

| Approach | Why it falls short |
|------|----------|
| PostgreSQL + audit log | Maintained unilaterally by the Fisheries Agency, which wholesalers distrust; can be altered by a DBA |
| Digital signatures (each party signs documents) | Solves authenticity but not traceable historical state; no consensus mechanism |
| Public cloud (AWS) as a neutral third party | Whoever pays has the final say; the Fisheries Agency does not want data stored on a foreign cloud |
| **Consortium chain (chosen)** | All parties jointly run the nodes, so no single point can tamper; meets all requirements ✅ |

**Scalability Trilemma check:**

This case chooses security + scalability, giving up some decentralization (a consortium chain is not fully decentralized). This is the right trade-off: the participants are known, so full decentralization is unnecessary.

---

## Result

```json
{
  "recommendation": {
    "use_blockchain": true,
    "type": "permissioned",
    "consensus": "PBFT",
    "platform": "Hyperledger Fabric",
    "network_nodes": 9,
    "node_operators": ["漁業署", "大洋水產", "中聯批發", "三和漁貨", "興隆冷鏈", "台灣冷運", "永豐批發", "南海水產", "東港漁業"]
  },
  "trade_offs": {
    "decentralization": "medium",
    "throughput_tps": 3000,
    "finality_seconds": 2,
    "energy": "low",
    "cost_per_tx": "< NT$0.01 (internal network, no gas fee)"
  },
  "metadata": {
    "use_case": "seafood provenance supply chain",
    "participants": 9,
    "trust_level": "low",
    "daily_writes": 4000,
    "daily_reads": 50000,
    "retention_years": 10
  },
  "risks": [
    "oracle_problem: The IoT sensors still require manual installation and acceptance checks, so the reliability of the first on-chain data depends on the quality of on-site execution",
    "regulatory: If fisheries data is deemed personal data, legal counsel must confirm that storing crew names is compliant",
    "governance: Consortium governance rules (who may join as a node, who may propose upgrades) must be fixed in a written contract before the system goes live"
  ]
}
```

**Reply to the engineer:** PostgreSQL is technically feasible, but it cannot solve the mutual-trust problem between the Fisheries Agency and the wholesalers. In this scenario, blockchain is an architectural requirement, not a marketing term.

**Reply to the PM:** Blockchain is indeed persuasive, but the persuasiveness comes from the architecture, not from the phrase "we used a blockchain". The consumer side still needs a clear QR-scan UI; the blockchain technology only needs to be transparent to end users.
