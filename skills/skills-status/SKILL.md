---
name: skills-status
description: 'Shows the state of an AgentHub session: each agent''s branch, commit count, frontier status, and recent board posts, plus DAG analysis. Suggests running the eval step once every agent has posted a result. Use when you say ''/hub:status'', ''how are the agents doing'', or ''check the AgentHub session''.'
command: /hub:status
license: MIT
---

## When to use

- Checking which agents in a session have finished and posted results
- Reading recent progress posts from the board during a long competition
- Deciding whether to wait or to run the eval step
- Looking up a past session by its ID

# /hub:status — Session Status

Display the current state of an AgentHub session: agent branches, commit counts, frontier status, and board updates.

## Usage

```
/hub:status                        # Status for latest session
/hub:status 20260317-143022        # Status for specific session
```

## What It Does

1. Run session overview:
```bash
python {skill_path}/scripts/session_manager.py --status {session-id}
```

2. Run DAG analysis:
```bash
python {skill_path}/scripts/dag_analyzer.py --status --session {session-id}
```

3. Read recent board updates:
```bash
python {skill_path}/scripts/board_manager.py --read progress
```

## Output Format

```
Session: 20260317-143022 (running)
Task: Optimize API response time below 100ms
Agents: 3 | Base: dev

AGENT    BRANCH                                        COMMITS  STATUS     LAST UPDATE
agent-1  hub/20260317-143022/agent-1/attempt-1         3        frontier   2026-03-17 14:35:10
agent-2  hub/20260317-143022/agent-2/attempt-1         5        frontier   2026-03-17 14:36:45
agent-3  hub/20260317-143022/agent-3/attempt-1         2        frontier   2026-03-17 14:34:22

Recent Board Activity:
  [progress] agent-1: Implemented caching, running tests
  [progress] agent-2: Hash map approach working, benchmarking
  [results]  agent-2: Final result posted
```

Example output for a content task:

```
Session: 20260317-151200 (running)
Task: Draft 3 competing taglines for product launch
Agents: 3 | Base: dev

AGENT    BRANCH                                        COMMITS  STATUS     LAST UPDATE
agent-1  hub/20260317-151200/agent-1/attempt-1         2        frontier   2026-03-17 15:18:30
agent-2  hub/20260317-151200/agent-2/attempt-1         2        frontier   2026-03-17 15:19:12
agent-3  hub/20260317-151200/agent-3/attempt-1         1        frontier   2026-03-17 15:17:55

Recent Board Activity:
  [progress] agent-1: Storytelling angle draft complete, refining CTA
  [progress] agent-2: Benefit-led draft done, testing urgency variant
  [results]  agent-3: Final result posted
```

## After Status

If all agents have posted results:
- Suggest `/hub:eval` to rank results

If some agents are still running:
- Show which are done vs in-progress
- Suggest waiting or checking again later

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills) (commit `aa8d778811a5`), licensed under **MIT**. The original licence text is in `LICENSES/alirezarezvani__claude-skills.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
