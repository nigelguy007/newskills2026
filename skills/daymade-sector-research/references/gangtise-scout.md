# Gangtise Data Capability Scouting and Pivot Decisions

Notes distilled from hands-on pharma-sector investment research on 2026-08-13. Gangtise's official skills live at `~/.claude/skills/gangtise-*` (a five-skill set: dashboard/data/file/kb/private).

## Scouting Conclusions (measured 2026-08-13)

| Capability | Endpoint/script | Measured result |
|---|---|---|
| Real-time quotes | `quote.py` | ✅ Works |
| Stock pool | `stockpool.py` | ✅ Works |
| Industry list | `get_industries.py` | ✅ Works |
| Content search (all) | each search endpoint | ❌ Always `POINT_NOT_ENOUGH` (insufficient points) |

## How to Diagnose "Insufficient Points": A Controlled Comparison

When the same credentials show "some endpoints work, others fail," **do not jump straight to an "quota exhausted" conclusion.** That is a blanket explanation, and the fact that some endpoints work contradicts it. The correct moves:

1. **Same credentials, different endpoint**: if all content search fails but quote endpoints work, the points system is restricting content search specifically; it is not an account-wide problem
2. **Shrink the parameters to the minimum**: use the smallest possible request body to confirm the parameters are not the cause
3. **Separate reading the message text from reading the decision logic**: "insufficient points" is operational wording; determine the root cause from the controlled comparison above, not from the message text

Measured conclusion: the insufficient-points condition on content search endpoints is stable and cannot be bypassed by changing parameters. **Do not wait for a top-up; pivot immediately.**

## Pivot Mapping Table

| Original Gangtise use | Public-source replacement |
|---|---|
| Top N sector gainers | Eastmoney (东财) push2 constituent stocks (`b:BKxxxx`) + Sina (新浪) hq.sinajs.cn real-time snapshots → [market-data.md](market-data.md) |
| Company announcements | CNINFO (巨潮, cninfo) + Eastmoney (东财) np-anotice, dual-source → [cninfo-announcements.md](cninfo-announcements.md) |
| Industry sentiment/news | Public market indices + media search → [sentiment-evidence.md](sentiment-evidence.md) |

## Iron Rules

- **A pivot must be disclosed to the user.** After scouting finds that a data source is unavailable and you switch, state at the opening of the report which sources you used, which were unavailable, and why you pivoted. A silent source switch means the user believes the data came from Gangtise when it actually came from elsewhere, which destroys traceability.
- Scouting is a fixed step of Phase 0, not something to handle "after an error appears": when the user names Gangtise, first run an availability matrix (a few minutes), then settle the Phase 1 data chain.
