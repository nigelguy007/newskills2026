# WeCom Technical Notification Message Best Practices

This checklist is distilled from repeated corrections on a backup-sync notification, plus two dedicated research efforts (notification best practices / alert best practices). Check every technical status or alert message sent through a WeCom (企业微信) group bot against it item by item before sending.

## 1. Lead with the headline and answer the core question first

The first sentence must say what happened. Do not bury the conclusion.

```
Claude Code backup sync complete ✅
```

If the user's core question is "Will anything be missed?", the answer must appear in the headline or on the line immediately after it, not at the end.

## 2. Distinguish "state" from "delta"

- **State**: the current total. For example: 1075 main sessions on the computer, 2328 in the backup.
- **Delta**: what actually changed this time. For example: since 03:00 today, 13 new main sessions + 230 other files.

Do not say "1075 synced today" unless all 1075 were new today.

## 3. Every number must carry a definition

```
- Main sessions in source directory: 1075
- Main sessions in backup: 2328
```

Avoid writing a bare "session: 1367". The reader cannot tell whether it means main conversations, sub-agent output, workflow logs, or all files.

## 4. Use concrete locations, not abstract words

| ✅ Recommended | ❌ Avoid |
|--------|--------|
| On the computer / source directory | current |
| In the backup / backup repository | backup repository (when unexplained) |
| Older conversations retained from the past | includes history / old sessions (when unexplained) |

## 5. Remove noise

By default, do not include:
- commit hashes
- absolute file paths
- references to internal documents
- technical details unrelated to the current issue

The exception is when the user explicitly asks for audit information, or the detail leads directly to a next action (such as a runbook/dashboard link).

## 6. Use precise technical terms, not "plain talk"

Prefer a technical term with a definition over a vague phrase meant to be "easy to understand".

```
✅ Main session: the file of a direct conversation between the user and Claude Code
❌ Those chat things, you know
```

## 7. Directly address the user's core concern

If the user asks "Will anything be missed?", the message must state it explicitly:

```
- Verification: 0 missing, 0 lagging
```

## 8. Give the next step, or state clearly that no action is needed

End by saying whether manual action is required:

```
- Next step: no action needed; next automatic sync at 03:00
```

For "completed" notifications, stating "no action needed" lets the reader tell immediately whether it concerns them.

## 9. Alerts vs. status updates: do not use the same format for both

| | Alert | Status Update |
|---|---|---|
| Purpose | Requires immediate action | Reports that everything is normal |
| Content | Symptom + impact + severity + timeline + next step | Headline + current state + changes + next step |
| Frequency | Sent only when action is needed | Sent on schedule |
| Closing | "Action required: yes" + suggested action | "No action needed" |

## 10. Additional rules for alert messages

### 10.1 Actionability first

If the recipient cannot take any concrete action after reading the message, do not send it as an alert. An alert must answer "What should I do first?"

### 10.2 Report symptoms, not causes

```
✅ API error rate > 10% for 5 minutes
❌ CPU usage 99%
```

Include a cause only when it directly lets the reader work out the impact duration.

### 10.3 Required fields

- **Impact**: who/what is affected, and to what degree
- **Severity**: P1–P5 or a similar scale, applied consistently
- **Timeline**: when it started, key milestones, expected time of the next update
- **Next step**: what is being done, or what the recipient should do
- **Related links**: dashboard, runbook, logs (optional but recommended)

### 10.4 Use a structured lifecycle

For ongoing incidents, use consistent statuses:

```
Investigating → Identified → Monitoring → Resolved
```

### 10.5 Avoid alert fatigue

- Do not send "FYI"-type alerts (such as "disk 60% full")
- Merge multiple alerts with the same root cause into a single incident message; do not send 4+ in a row
- Send "recovered" only for meaningful state changes, not for every transient flap
- When the root cause is uncertain, honestly say "investigating"; do not guess

### 10.6 Make the headline specific

```
✅ Billing service degraded — 500 errors rising
❌ Something went wrong
```

## 11. Common bad templates

| Bad wording | Problem | Fix |
|---------|------|------|
| 1367/1367 synced | Reads like a progress bar and does not state the backup total | Source directory: 1075, backup: 2328 |
| Currently 1367, backup repository 2620 (including historical old sessions) | Terms undefined; the reader has to do the classification | All 1075 main sessions on the computer are backed up. The backup also retains 1253 additional older conversations. |
| Everything backed up, nothing missed | Too terse; sounds perfunctory | Verification: 0 missing, 0 lagging |
| Full sync done today | Contradicts the daily incremental sync | This run's delta: 13 main sessions + 230 other files |
| Something went wrong | Vague headline | Specific component + symptom, e.g. "API latency > 500ms" |
| CPU 99% | Reports a cause, not a symptom | API error rate rising / response time slower |

## 12. Pre-send self-check questions

- What specific question does this message answer?
- Which number is a delta and which is a total?
- Was every term (session, backup, current) defined at its first appearance?
- Is this an alert or a status update? Did I use the matching format?
- Does the recipient need to act immediately? If not, does the message explicitly say "no action needed"?
- Is there anything the reader has to infer on their own to understand it?
- If the last paragraph is deleted, is the message still complete?
- Does it run longer than 5 lines on a phone? If so, is every line necessary?

Skipped: nothing; I did not verify the translation against any other file in the skill.
