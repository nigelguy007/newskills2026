# Example: Cross-Border Art Trading Escrow Contract

## Scenario

ArtVault is a Taiwanese startup that helps collectors trade physical artworks on-chain. Their flow is:

1. The buyer deposits USDC into the platform
2. The seller ships the physical work
3. The buyer confirms receipt, and the funds are released to the seller
4. If a dispute arises, a third-party arbiter steps in to rule on it

They already have a basic Solidity escrow contract, but the founder is worried about three things:
- "Does the contract have a reentrancy problem?"
- "Can the arbiter run off with the funds?"
- "If we upgrade the contract, will the existing funds get stuck?"

---

## Analysis

### Phase 1: Input Validation

**Contract purpose**: Three-party escrow (buyer / seller / arbiter), with release conditions being buyer confirmation or an arbiter ruling.

**Logic that must live on-chain:**
- Fund custody (USDC transferFrom / release)
- State machine (AWAITING_DELIVERY → COMPLETE / DISPUTED)
- Access control (who may call confirm, dispute, resolve)

**Logic that can live off-chain:**
- Shipping tracking number (only its hash needs to go on-chain)
- Text explaining the arbitration outcome (stored on IPFS, with only the CID on-chain)

**Gate passed**: The business logic is clear, and the need for on-chain placement is justified.

---

### Phase 2: Core Algorithm

#### State Variable Design (4 variables)

```solidity
address public buyer;
address public seller;
address public arbiter;
EscrowState public state; // AWAITING_DELIVERY | COMPLETE | DISPUTED | REFUNDED
```

Storage is kept to a minimum: no shipping information is stored, only a `bytes32 trackingHash`.

#### Function Design (5 functions)

| Function | Caller | Action |
|------|--------|------|
| `deposit(uint256 amount)` | buyer | Transfers USDC into the contract, state → AWAITING_DELIVERY |
| `confirmDelivery()` | buyer | state → COMPLETE, releases USDC to seller |
| `raiseDispute()` | buyer or seller | state → DISPUTED |
| `resolve(bool releaseTo Seller)` | arbiter | Arbiter ruling, releases the funds |
| `refund()` | arbiter | Refunds the buyer (timeout or seller breach) |

#### Applying Security Patterns

**Issue 1: Reentrancy risk**

Original code (dangerous):
```solidity
// ❌ Transfers first, then changes state — a reentrancy entry point
function confirmDelivery() external {
    require(msg.sender == buyer);
    token.transfer(seller, balance);  // transfer first
    state = EscrowState.COMPLETE;     // change state afterward
}
```

Fixed by applying Checks-Effects-Interactions:
```solidity
// ✅ Change state first, then transfer
function confirmDelivery() external {
    require(msg.sender == buyer, "only buyer");
    require(state == EscrowState.AWAITING_DELIVERY, "wrong state");
    // Checks ↑  Effects ↓
    state = EscrowState.COMPLETE;
    uint256 amount = deposited;
    deposited = 0;
    // Interactions ↓
    bool ok = token.transfer(seller, amount);
    require(ok, "transfer failed");
}
```

**Issue 2: Risk of the arbiter absconding with funds**

The arbiter can only decide where the funds go (buyer or seller) and cannot send them to themselves:

```solidity
function resolve(bool releaseToSeller) external {
    require(msg.sender == arbiter, "only arbiter");
    require(state == EscrowState.DISPUTED, "not disputed");
    state = releaseToSeller ? EscrowState.COMPLETE : EscrowState.REFUNDED;
    address recipient = releaseToSeller ? seller : buyer;
    uint256 amount = deposited;
    deposited = 0;
    bool ok = token.transfer(recipient, amount);
    require(ok, "transfer failed");
}
```

The arbiter role is held by a multisig wallet (a 2-of-3 Gnosis Safe), not a single EOA.

**Issue 3: Upgrading the contract without trapping funds**

We recommend the **transparent proxy pattern (EIP-1967)**:

```
ProxyContract (holds funds + storage)
    ↓ delegatecall
LogicContract v1 → v2 → v3
```

- An upgrade replaces only the LogicContract; the Proxy's storage and balance are untouched
- Upgrade authority is locked to a 2-of-3 multisig, not a single owner
- Upgrades must pass a 48-hour timelock first (to prevent surprise-upgrade attacks)

---

### Phase 3: Verification

**Test coverage:**

| Test case | Result |
|---------|------|
| Normal flow: deposit → confirm → release | ✅ |
| Arbitration flow: deposit → dispute → resolve(seller) | ✅ |
| Reentrancy attack simulation | ✅ Blocked |
| Non-buyer calls confirmDelivery | ✅ revert |
| Arbiter tries to send funds to themselves | ✅ Impossible (the function does not support it) |
| Repeated confirm call in COMPLETE state | ✅ revert |

**Automated scan (Slither):**
- Original version: 3 high severity (2 reentrancy + 1 unchecked return)
- After fixes: 0 high, 1 info (gas optimization suggestion)

**Testnet deployment**: Sepolia, transaction hash 0x3a7f…d209, actual gas used 187,432.

**Gate passed**: All tests pass, Slither is clean, and the testnet run is normal.

---

## Result

```json
{
  "contract": {
    "name": "ArtVaultEscrow",
    "functions": 5,
    "state_variables": 4,
    "access_roles": ["buyer", "seller", "arbiter"]
  },
  "security": {
    "audit_status": "passed",
    "patterns_used": [
      "checks_effects_interactions",
      "pull_payment",
      "transparent_proxy_eip1967",
      "multisig_arbiter"
    ],
    "known_risks": [
      "oracle_dependency: none, this contract does not depend on external data",
      "upgrade_risk: mitigated — 48h timelock + 2-of-3 multisig"
    ]
  },
  "metadata": {
    "platform": "ethereum",
    "language": "solidity_0.8.24",
    "estimated_gas": 187432,
    "testnet": "sepolia",
    "proxy_pattern": "EIP-1967 transparent proxy"
  }
}
```

**Conclusions on the three original concerns:**

1. **Reentrancy**: Eliminated by switching to the CEI pattern. The old DAO-hack path is closed.
2. **Arbiter absconding**: Impossible at the function-design level; the arbiter role is also held by a multisig, giving double protection.
3. **Upgrade trapping funds**: Under the transparent proxy pattern, funds always stay in the Proxy, and an upgrade swaps only the logic layer, leaving balances unaffected.

> **Note**: This contract still needs a formal security audit (Certik, OpenZeppelin Audits) before mainnet deployment. Testnet verification ≠ production readiness.
```

That is the full content of `sample_scenario.md`. Should I write it directly to `algo-blockchain-smart-contract/examples/sample_scenario.md`?
