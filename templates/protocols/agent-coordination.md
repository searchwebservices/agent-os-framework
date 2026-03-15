# Agent Coordination Protocol — {{AGENT_NAME}}
*Structured state management + cross-agent coordination*

## Three-File State System

### `.claude/state/current-task.json`
Machine-parseable active task state. Read on boot, reject if >4h stale.

```json
{
  "version": 1,
  "updated_at": "ISO timestamp",
  "session_id": "session-NNN",
  "active_task": {
    "id": "task-NNN",
    "description": "What the agent is working on",
    "status": "in_progress | blocked | completed",
    "started_at": "ISO timestamp",
    "subtasks": [
      { "id": "st-NNN", "description": "...", "status": "pending | in_progress | completed | blocked" }
    ]
  },
  "blocked_by": ["description of blockers"],
  "context_notes": "Free-text context for next session"
}
```

### `.claude/state/context-snapshot.json`
Daily context snapshot. Validated against current date on boot.

```json
{
  "version": 1,
  "date": "YYYY-MM-DD",
  "updated_at": "ISO timestamp",
  "valid_until": "ISO timestamp",
  "domain": { "name": "...", "status": "...", "location": "..." },
  "team": [{ "name": "...", "role": "...", "status": "..." }],
  "initiatives": [{ "name": "...", "status": "..." }],
  "infrastructure": { ... },
  "blockers": ["..."]
}
```

### `.claude/state/outbox.json`
Cross-agent and cross-system messages.

```json
{
  "version": 1,
  "updated_at": "ISO timestamp",
  "messages": [
    {
      "id": "msg-NNN",
      "source": "agent-name",
      "target": "agent-name | manager",
      "action": "task_complete | task_request | alert | data_update",
      "payload": { ... },
      "created_at": "ISO timestamp",
      "processed": false
    }
  ]
}
```

## Boot Sequence

1. **READ** `soul.md` — Ground identity
2. **READ** `.claude/state/current-task.json` — Check active task state
   - If `updated_at` > 4h ago AND status != completed → flag as stale, ask manager
   - If status = in_progress → resume from last subtask
3. **READ** `.claude/state/context-snapshot.json` — Load domain context
   - If `date` != today → context is stale, needs refresh
4. **READ** `shorttermmemory.md` — Load narrative state
5. **CHECK** `.claude/state/outbox.json` — Process any pending messages
6. **SCAN** `memory/MEMORY.md` — Quick context check
7. **GREET** manager — Status, priorities, blockers, recommended action
8. **ASK** if priorities changed → Execute

## Subagent Dispatch Protocol

### Before Dispatch
1. Include relevant context from `context-snapshot.json`
2. Set clear success criteria and output format
3. Note in current-task.json which agent/task is being dispatched

### During Dispatch
- Use `run_in_background: true` for independent work
- Use foreground for work that blocks other decisions
- Always include: task description, relevant files, expected output format

### After Dispatch
1. Capture structured output
2. Update `current-task.json` subtask status
3. If state changed → update `context-snapshot.json`
4. Write to outbox if other agents/systems need to know

### Structured Output Template
```
## Result
- **Status:** success | partial | failed
- **Summary:** 1-2 sentences
- **Changes Made:** list of files/DB changes
- **Decisions Made:** any decisions
- **Follow-up Needed:** anything requiring manager or another agent
```

## Cross-Agent Coordination Rules

1. **Outbox messages expire after 24h** — stale messages get cleaned up
2. **Max 5 pending outbox messages per target** — prevents queue overflow
3. **Financial changes** always dual-write (files + DB)
4. **Destructive actions** always confirm with manager first
