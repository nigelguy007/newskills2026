The following is the complete content of `tw-fintech-compliance/examples/sample_scenario.md`. Please create this file directly:

---

```markdown
# Example: Compliance Assessment for a Crypto Exchange Entering the Taiwan Market

## Scenario

CoinBridge is a spot cryptocurrency exchange incorporated in Singapore and holds an MPI license issued by the MAS.
Its founder, Kevin, plans to formally enter the Taiwan market in 2025 Q3, targeting Taiwanese retail investors.
Product features include:

- Fiat (TWD) deposits and withdrawals (via Taiwan bank transfer)
- Spot trading and order matching for major coins such as BTC, ETH and SOL
- Users can store crypto assets on the platform (platform custody)
- Referral rewards program: users who refer new users receive USDT rewards

Kevin asks: "We already have a license in Singapore, so serving Taiwanese users directly shouldn't be much of a problem, right? What extra procedures do we need?"

---

## Analysis

### Step 1: Product Classification

CoinBridge's business maps to a **VASP (Virtual Asset Service Provider)** under Taiwan's regulatory framework:

| Feature | Regulatory implication |
|------|---------|
| TWD fiat deposits and withdrawals | Involves payment flows; must be compliantly integrated with banks |
| Spot trading and order matching | Core VASP business |
| Platform custody of user assets | Asset custody obligations; assets must be held in segregation |
| Referral rewards (USDT) | May be deemed a "promise of returns" and subject to marketing restrictions |

**Applicable regulations:** Regulations Governing Virtual Asset Service Providers (2024), Anti-Money Laundering Act (洗錢防制法)  
**Competent authority:** Financial Supervisory Commission (FSC) — Securities and Futures Bureau

---

### Step 2: Can the Singapore MAS License Be Carried Over?

**No.** A foreign institution entering the Taiwan market must:

1. Establish a local legal entity in Taiwan (a subsidiary or branch)
2. Obtain a VASP registration issued by Taiwan's FSC
3. Establish local AML/KYC procedures in accordance with Taiwan's Anti-Money Laundering Act

The Singapore MAS license has **no mutual recognition** with the FSC and cannot serve as a basis for lawful operation in Taiwan.  
Providing services to Taiwanese users beforehand constitutes unlawful operation as an unregistered VASP and gives rise to **criminal liability**.

---

### Step 3: VASP Registration Requirements

| Item | Requirement |
|------|---------|
| Entity | Legal entity registered in Taiwan (capital depends on business scale; NT$30 million or more recommended) |
| AML/CFT framework | A complete anti-money laundering program, including KYC, transaction monitoring and STR procedures |
| Asset segregation | Customer virtual assets must be held separately from the company's own assets |
| Information security | Must comply with FSC information security requirements |
| Responsible persons' qualifications | Declaration of no adverse record; review for financial crime convictions |
| Application documents | Business plan, internal control system, AML manual, IT architecture description |

---

### Step 4: Tiered AML/KYC Requirements

| KYC level | Trigger | Information to collect |
|---------|---------|-----------|
| **Standard** | Account opening, ordinary transactions | National ID number, name, DOB, address, occupation, source of funds |
| **Enhanced** | Daily transactions exceeding NT$500,000, suspected PEP, high-risk nationality | + Source-of-assets declaration, ongoing monitoring, senior management approval |

**Ongoing obligations:**
- Daily automated screening against OFAC, UN and EU sanctions lists
- Automated detection of abnormal transactions (large-amount structuring, high-frequency small amounts, large withdrawals from new accounts)
- Suspicious transaction report (STR) → file with the Ministry of Justice Investigation Bureau within 30 days
- Retain transaction records for at least 5 years after account closure

---

### Step 5: Risks of the Referral Rewards Program

The VASP regulations expressly prohibit **using promises of returns as a marketing tactic**.  
If "rewarding users with USDT for referring new users" is deemed "inducing investment with returns," it may violate the marketing restrictions.

**Recommendation:** Engage legal counsel to confirm whether the reward structure is compliant, or switch to non-virtual-asset rewards (such as fee rebates) to reduce the risk of such a finding.

---

### Step 6: Feasibility of the Regulatory Sandbox

CoinBridge's business model (spot trading + custody) is a business already expressly regulated by the 2024 VASP regulations,  
and therefore **does not meet the sandbox application criterion of "an innovative service to which existing regulations cannot apply."**  
It should go through the VASP registration process directly rather than the sandbox route.

---

## Result

```markdown
# Fintech Compliance Assessment: CoinBridge Taiwan Market Entry

## Product Classification
- Service type: crypto exchange (spot crypto trading + fiat deposits/withdrawals + custody)
- Regulatory category: VASP (Virtual Asset Service Provider)
- License required: FSC VASP registration (Regulations Governing Virtual Asset Service Providers, 2024)

## Licensing Pathway
| Step | Action | Timeline | Cost (Est.) |
|------|--------|----------|-------------|
| 1 | Establish a Taiwan subsidiary (capital NT$30 million+) | 1–2 months | NT$30 million+ |
| 2 | Build the AML/CFT framework (engage a compliance consultant) | 2–3 months | NT$500,000–1 million |
| 3 | Adjust IT systems (KYC, sanctions screening, STR workflow) | 3–4 months | NT$1–3 million |
| 4 | Submit the VASP registration application to the FSC Securities and Futures Bureau | 60 working days for review | Fee NT$10,000 |
| 5 | Complete registration and open to Taiwanese users | About 9–12 months in total | — |

## AML/KYC Requirements
- KYC level: Standard (ordinary users) / Enhanced (high-risk customers, large-value transactions)
- Transaction monitoring: Required (automated detection of abnormal patterns)
- STR reporting: Required (file with the Ministry of Justice Investigation Bureau within 30 days)
- Sanctions screening: Required (OFAC, UN, EU; updated daily)

## Key Risks
| Risk | Impact | Mitigation |
|------|--------|-----------|
| Serving Taiwanese users without registration | H (criminal liability) | Do not accept Taiwanese users until VASP registration is obtained |
| Referral rewards deemed a promise of returns | M | Have counsel review the marketing structure; switch to non-crypto rewards |
| VASP regulations continue to be amended | M | Subscribe to FSC announcements; keep the compliance framework flexible |
| Limited bank cooperation for fiat deposits/withdrawals | M | Discuss willingness to integrate APIs with local banks early |

## Recommendation
Pursue the formal VASP registration route; the sandbox does not apply.  
The Singapore MAS license is not valid in Taiwan. CoinBridge must establish a local Taiwan entity and complete FSC registration before it can serve Taiwanese users.  
We recommend immediately retaining legal counsel familiar with Taiwan's financial regulation (not a general tech lawyer) and allowing a 12-month preparation period.
```

> **Disclaimer:** This analysis is educational guidance and does not constitute legal or regulatory advice. Penalties under Taiwan's fintech regulations (including criminal liability) depend on the specific facts of each case. Before making any market entry decision, consult a lawyer who specializes in Taiwan financial regulation.
```

---
