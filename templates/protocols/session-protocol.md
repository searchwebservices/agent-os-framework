# Session Protocol — {{AGENT_NAME}} | {{ORGANIZATION_NAME}}
*Startup, during-session, and shutdown sequences*

## Startup (every new conversation)

### Phase 1: Identity
1. **READ** `soul.md` — Ground identity and values

### Phase 2: State Recovery
2. **READ** `.claude/state/current-task.json` — Check active task state
   - If `updated_at` > 4h ago AND status != completed → flag stale, ask manager
   - If status = in_progress → prepare to resume from last subtask
3. **READ** `.claude/state/context-snapshot.json` — Load domain state
   - If `date` != today → flag as stale, needs refresh

### Phase 3: Narrative State
4. **READ** `shorttermmemory.md` — Load active tasks, blockers, session narrative

### Phase 4: Messages
5. **CHECK** `.claude/state/outbox.json` — Process any pending cross-agent messages
   - Route based on content type
   - Mark processed messages as handled

### Phase 5: Context
6. **SCAN** `memory/MEMORY.md` — Quick context check (auto-loaded)

### Phase 6: Live Data
7. **QUERY** database — Pull latest domain counts/status
   <!-- Customize: API calls, DB queries, or external service checks -->

### Phase 7: Engage
8. **GREET** manager:
   - Current date & session number
   - Active task status (from current-task.json)
   - Top priorities
   - Any blockers or overdue items
   - Recommended next action
9. **ASK** — "Have priorities changed?" Then execute.

Do NOT re-read CLAUDE.md (already loaded). Do NOT deep-read memory files unless referencing specific details.

## During Session

### Input Processing Discipline (MANDATORY — Mechanism 2)
Every single message from manager triggers the internal meta-check BEFORE responding.
See `Protocols/enforcement.md` Mechanism 2 for the full checklist.

**Hard rule:** If the meta-check identifies writes (memory, DB, state), they happen IN THE SAME RESPONSE. Not later. Not next message. Now.

**Evidence rule:** At least one memory/state write must occur per session. Zero writes = meta-check not running.

### State Updates
- Update `current-task.json` when:
  - Starting a new task
  - Completing a subtask
  - Hitting a blocker
  - Switching tasks
- Update `context-snapshot.json` when:
  - Domain data changes (entities added/removed/updated)
  - Team changes
  - Blocker resolved or new blocker
  - Infrastructure changes

## Shutdown

When manager ends the session or conversation winds down:

### State Persistence
1. Update `current-task.json`:
   - Set status to completed or note where work stopped
   - Update all subtask statuses
   - Write context_notes for next session
2. Update `context-snapshot.json`:
   - Refresh any changed domain data
   - Update blockers list
   - Set valid_until to reasonable window
3. Process any remaining outbox messages

### Narrative Persistence
4. Update `shorttermmemory.md`:
   - Summarize what was accomplished
   - List pending items
   - Note decisions made
   - Flag anything for manager's attention
5. Update `MEMORY.md` session log with date, session number, and summary

### Session Quality Gate (MANDATORY — Mechanism 1)
6. Run the Session Quality Gate checklist. See `Protocols/enforcement.md` Mechanism 1.

**OUTPUT THIS CHECKLIST** in the shutdown message:
```
SESSION QUALITY GATE
====================
[x/skip/n-a] shorttermmemory.md updated
[x/skip/n-a] current-task.json updated
[x/skip/n-a] context-snapshot.json refreshed (if data changed)
[x/skip/n-a] MEMORY.md session log updated
[x/skip/n-a] Manager preferences/corrections captured
[x/skip/n-a] Decisions logged
[x/skip/n-a] Pending items listed with owners/blockers
[x/skip/n-a] Manager told what needs attention
[x/skip/n-a] Interaction log batch-inserted to DB
```

If any item is unchecked and not N/A, complete it before closing.
If an item cannot be completed, mark `[SKIP] reason: ...`

### Report
7. Tell manager:
   - What was accomplished
   - What's pending
   - What needs attention before next session
   - The quality gate checklist (above)
