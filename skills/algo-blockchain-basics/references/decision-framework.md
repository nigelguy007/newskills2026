# Blockchain Decision Framework

## Core Question: Who Doesn't Trust Whom?

Before any technical evaluation, answer this:

> **"Which participants don't trust each other, yet must share the same data?"**

If you can't point to a specific party that isn't trusted, you don't need a blockchain.

---

## The 4-Criteria Gate (Phase 1)

From SKILL.md Phase 1: **meet at least 3 of 4 before moving on to a blockchain evaluation**.

| # | Criteria | Yes / No |
|---|----------|----------|
| 1 | **Multiple untrusting writers** — Several organizations or individuals need to write data, and they don't fully trust each other | |
| 2 | **Immutability required** — Historical records must be tamper-proof, and the audit trail must be verifiable | |
| 3 | **No trusted central party** — There is no central authority that all participants are willing to trust | |
| 4 | **Public verifiability** — External verifiers need to check the data independently (regulators, end consumers, etc.) | |

**Score 0-2 → Stop. Use a database.**  
**Score 3-4 → Continue to Step 2.**

---

## Step 2: Permissioned vs. Permissionless

After passing the Phase 1 Gate, the second decision is the type of chain.

```
Are participant identities known and controlled?
│
├── YES (a known list of companies/institutions)
│   └── → Permissioned (許可鏈)
│       e.g. Hyperledger Fabric, R3 Corda, Quorum
│
└── NO (anyone can participate)
    └── → Permissionless (無許可鏈)
        e.g. Ethereum, Bitcoin, Solana
```

### Key Differentiators

| Dimension | Permissioned | Permissionless |
|-----------|-------------|----------------|
| Participants | Known, invited | Anonymous, public |
| Consensus mechanism | BFT / PBFT (voting-based) | PoW / PoS |
| TPS | 1,000 – 10,000+ | 7 – 4,000 (depends on the chain) |
| Finality | Seconds (immediate finality) | Minutes (probabilistic finality) |
| Privacy | Access control can be configured | Public by default |
| Energy use | Low | PoW is extremely high; PoS is low |
| Suitable scenarios | B2B supply chains, financial clearing, consortia | Public tokens, decentralized applications |

---

## Step 3: Simpler Alternatives Checklist

Blockchain is a high-cost solution. First confirm that these simpler options have been ruled out:

### Alternative A: Shared Database with Audit Log
- **When it fits**: All writers trust the same company (a SaaS vendor, a bank, etc.)
- **How to recognize it**: Participants are willing to contract with a third party to hold the data
- **Tools**: PostgreSQL + append-only audit table, AWS QLDB

### Alternative B: Digital Signatures + Timestamp Authority
- **When it fits**: You need non-repudiation but not shared state
- **How to recognize it**: Each party only needs to sign its own documents; there is no cross-party state synchronization problem
- **Tools**: PKI, RFC 3161 timestamp, DocuSign API

### Alternative C: Multi-party Database with Access Controls
- **When it fits**: Multiple parties read and write, but a trusted consortium or regulator can arbitrate
- **How to recognize it**: An "arbiter" role exists, and even if it is unpopular, its decisions can still be legally enforced

**If any of the three above is feasible → choose it first and skip the blockchain.**

---

## Decision Tree (Complete)

```
Do multiple parties need to share data?
│
├── NO → A single database is enough
│
└── YES
    │
    Do the participants trust each other, or is there a central authority they all trust?
    │
    ├── YES → Shared DB / QLDB / traditional PKI
    │
    └── NO (a trust gap exists)
        │
        Is a tamper-proof audit trail required?
        │
        ├── NO → Consider an append-only log + digital signatures
        │
        └── YES
            │
            Are participant identities known?
            │
            ├── YES → Permissioned Blockchain
            │         → Choose BFT-based consensus
            │         → Platforms: Hyperledger Fabric, Corda
            │
            └── NO → Permissionless Blockchain
                      → Choose PoS (for energy reasons) or PoW (for maximum security)
                      → Platforms: Ethereum, Solana
```

---

## Step 4: Consensus Mechanism Selection (Permissioned Path)

Once on the Permissioned Blockchain path, choose consensus based on node count and fault-tolerance needs:

### PBFT (Practical Byzantine Fault Tolerance)
- **Fault tolerance**: Tolerates up to ⌊(n-1)/3⌋ malicious nodes
- **Formula**: Requires n ≥ 3f + 1, where f = the expected number of malicious nodes
- **Example**: 5 nodes → tolerates 1 malicious node. 10 nodes → tolerates 3.
- **Limitation**: With more than 100 nodes, O(n²) communication complexity degrades performance
- **Fits**: Consortium chains, fewer than 20 nodes, immediate finality required

### Raft (Crash Fault Tolerance only)
- **Fault tolerance**: Tolerates crashes only, not malicious behavior
- **Formula**: Requires n ≥ 2f + 1 nodes
- **Fits**: All nodes come from the same trust domain (e.g. multiple data centers of one company)

### Selection Guide

```
Do the nodes come from multiple organizations that don't trust each other?
├── YES → PBFT or Istanbul BFT (IBFT)
└── NO  → Raft is enough (faster, simpler)

More than 50 nodes?
├── YES → Consider HotStuff or Tendermint (O(n) complexity)
└── NO  → PBFT is workable
```

---

## Worked Example: Seafood Traceability System

**Scenario**: Five organizations (a fishing company, a processing plant, a logistics provider, a supermarket, and a regulator) need to track seafood's full history from catch to shelf.

### Phase 1 Gate Evaluation

| Criteria | Assessment | Conclusion |
|----------|------------|------------|
| Multiple untrusting writers | 5 different companies in competitive business relationships | ✅ YES |
| Immutability required | Food safety incidents require traceable, tamper-proof records | ✅ YES |
| No trusted central party | No single institution is trusted by all participants | ✅ YES |
| Public verifiability | Consumers scan a code to verify authenticity, and regulators audit | ✅ YES |

**Score: 4/4 → Proceed to evaluation**

### Step 2: Chain Type

Participants are known (a fixed set of 5 companies) → **Permissioned**

### Step 3: Rule Out Alternatives

- Shared DB: Which company hosts it? The other parties won't accept that. ❌
- Digital signatures only: Cross-party state is needed ("who currently holds this shipment?"). ❌
- Multi-party DB with arbiter: The regulator could arbitrate, but this is politically sensitive and the parties are unwilling. ❌

**Conclusion**: None of the alternatives is feasible

### Step 4: Consensus Mechanism

5 nodes, all from different organizations → **PBFT**  
Check: n=5, f=1, 3(1)+1=4 ≤ 5 ✅

### Final Recommendation

```json
{
  "recommendation": {
    "use_blockchain": true,
    "type": "permissioned",
    "consensus": "PBFT",
    "platform": "Hyperledger Fabric"
  },
  "trade_offs": {
    "decentralization": "medium",
    "throughput_tps": 3000,
    "finality_seconds": 2,
    "energy": "low"
  },
  "metadata": {
    "use_case": "supply chain provenance",
    "participants": 5,
    "trust_level": "low"
  }
}
```

---

## Anti-Patterns: Common Misuses

### "We need blockchain to keep our data secure"
**Problem**: A traditional database with encryption and access control can be just as secure.  
**Diagnostic question**: A security requirement is not a trust gap. Ask "who doesn't trust whom?"

### "We need blockchain to make the process more transparent"
**Problem**: Transparency can be achieved with a public API or read-only replicas, no blockchain required.  
**Diagnostic question**: Who needs the transparency? If it's just "management wants a dashboard," a BI tool will do.

### "Our competitors are all doing blockchain"
**Problem**: This is no basis for a technical decision.  
**Diagnostic question**: Go back to the 4-Criteria Gate. What is the score?

### "We have a lot of data to store"
**Problem**: Blockchain is one of the most expensive databases in the world. Every node stores a full copy of the data.  
**Diagnostic question**: Keep high-volume data off-chain (IPFS or traditional storage) and store only hashes on-chain.

---

## Oracle Problem Addendum (Extra Considerations for the Decision)

Blockchain guarantees the integrity of on-chain data, but **it cannot guarantee that the data entering the chain is true**.

```
Real world  →  Oracle  →  Blockchain
(temperature, weight)   (sensors, APIs)   (tamper-proof record)
                ↑
          The trust gap is here
```

**Decision impact**: If the core trust problem in the use case is "whether the input data is real" (e.g. organic certification of farm produce), a blockchain alone can't solve it. You need additional IoT verification, third-party audits, or zero-knowledge proofs.

When deciding, you must answer explicitly: **How will the Oracle's trust problem be handled?**

---

## Quick Reference Card

```
Score 0-2/4  → Database
Score 3-4/4, a central arbiter is acceptable  → QLDB or append-only DB
Score 3-4/4, participants known, no central arbiter  → Permissioned (Fabric/Corda)
Score 3-4/4, participants unknown, public verification needed  → Permissionless (Ethereum/Solana)
Data must be deletable in any case (GDPR)  → Re-evaluate; blockchain is fundamentally incompatible
```
