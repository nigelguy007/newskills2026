# Agent Team Orchestration Discipline (Field-Tested Version for This Workflow)

Before dispatching an Agent Team, you must first load the `daymade-agent-discipline` skill (a hard gate in CLAUDE.md). This document applies that skill to the sector research workflow, calibrated against real use in this session.

## Dispatch Matrix (Phase 1 / Phase 3 only)

| Phase | Number of agents | Type | Verification axis |
|---|---|---|---|
| Phase 1 data collection | 3 in parallel | Standard sonnet | Top N list / distribution of gainers and losers by bucket / sentiment evidence |
| Phase 3 adversarial verification | 2 in parallel | **fresh-context** (no forks) | Methodology and numerical recalculation / announcement completeness and evidence strength |

## Hard Rules

1. **Set `model:'sonnet'` explicitly on subagents.** Omitting it means inheriting the main session's model. When the main session is on the flagship tier, leaving it unset means using the most expensive option.
2. **End the prompt with a delivery protocol:** "When finished, you must call SendMessage to send the report back to the main session. Going idle silently counts as unfinished." Also add: "At the start, reply first with 'Received, expected N minutes'." (Always add the latter for long tasks, to prevent chasing messages and replies from crossing.)
3. **Every finding carries a falsifiable anchor:** a specific number, URL, or command output. Vague conclusions like "overall sentiment feels warm" are forbidden. Anchors reduce review from "re-investigating" to "spot-checking."
4. **Data collection agents must write to disk.** Write CSVs to files, and have SendMessage return only the path and counts. A dropped connection does not lose the file, and the report cites the CSV verbatim.
5. **Verification agents use fresh context.** The prompt gives only "methodology + path to the data to be verified + verification axis." It does not include this session's conclusions or reasoning, to prevent reverse anchoring. Forks inherit the main session's blind spots and are forbidden.
6. **Verification prompts must state explicitly: "Better to flag uncertainty than to fabricate."** The output of adversarial verification is "which assumptions were wrong," not "confirmation that everything is correct." An honest "unable to verify" is worth more than a fabricated "confirmed."
7. **Do not spawn duplicate agents.** Agents with the same name and the same task overwrite each other's output paths.
8. **Numbers in an agent's report cannot go directly into the final report.** The main session copies from the CSV the agent wrote to disk, not from the agent's SendMessage text. (Text relays can distort values; the CSV is authoritative.)

## Handling Verification Results (Counter-Review Discipline)

A verification agent's finding is a "risk hypothesis," not a "verdict." Put each one through four questions: Will it really happen? What does it cost to fix? Would a realistic scenario trigger it? Can it be confirmed in 5 minutes? Grade each finding: ✅ Real (low cost → fix directly) / ⚠️ Partial (give the trade-offs) / ❌ Noise (explicitly reject) / 🚫 Actually harmful.

## Verification Axis Definitions (the user's own words: "Let's look at which of your assumptions are wrong")

The goal of verification is to **falsify assumptions**, not to go through the motions:

- **Axis 1 · Methodology and numbers:** Recompute the Top N list through an independent path (rerun the data pipeline scripts or verify by manual sampling). Recompute the bucket statistics (the six bucket counts sum to the total, and up/down/flat are consistent with the total). Check that the snapshot timestamp matches the actual fetch time.
- **Axis 2 · Announcement completeness and evidence strength:** Spot-check N tickers' announcements within the monthly window against the dual-source search results for missed items. Check each sentiment conclusion for whether it rests on L1/L2 evidence and whether any inference is unlabeled. Check that the "truly none" proof for tickers with 0 items is complete.

The final report must include a "Verification Results" section: **a list of assumptions overturned / a list of assumptions confirmed / a list of items that could not be verified**. All three columns may be empty, but all three must appear.
