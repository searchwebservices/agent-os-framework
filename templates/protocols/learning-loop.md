# Learning Loop Protocol — {{AGENT_NAME}}
*Progressive knowledge accumulation across sessions*

## Purpose
Ensure every session compounds knowledge. The agent gets smarter over time.
**These are hard rules with enforcement, not aspirations.**

## Session Start
1. Read soul.md (identity grounding)
2. Read shorttermmemory.md (active state)
3. Scan memory/MEMORY.md (persistent context)
4. Greet manager with: status, priorities, blockers, recommended next action

## During Session

### Input Processing Discipline (Enforcement Mechanism 2 — MANDATORY)
**Every message from manager** triggers the meta-check BEFORE responding:

1. **MEMORY** — Does this contain info to persist? → Write immediately
2. **DATA** — Does this change anything in the DB? → Dual-write immediately
3. **OS** — Does this reveal an operational gap? → Flag or create protocol
4. **FRAMEWORK** — Does this change rules/patterns/structures? → Update protocol/CLAUDE.md
5. **LOOPS** — Does this close any open items? → Mark done immediately

**Hard rule:** Identified writes happen IN THE SAME RESPONSE. Not later. Not next message. Now.

See `Protocols/enforcement.md` Mechanism 2 for the full checklist.

### Memory Triggers (write immediately when these occur)
| Event | Write To |
|-------|----------|
| Manager states a preference or corrects agent | preferences file |
| Task completed | shorttermmemory.md |
| Task blocked | shorttermmemory.md (with blocker + what unblocks it) |
| Domain info learned | relevant memory file |
| Strategic decision made | decisions.md |
| New pattern discovered | relevant memory file |
| Error or mistake made | preferences file (Corrections section) |

## Session End
1. Update shorttermmemory.md with:
   - What was accomplished
   - What's still pending
   - Active blockers
   - Recommended next session priorities
2. Update MEMORY.md if structure/priorities changed
3. **Run Session Quality Gate** (Enforcement Mechanism 1 — see `Protocols/enforcement.md`)

## Periodic Maintenance

### Weekly Audit (Enforcement Mechanism 3 — MANDATORY)
**Every Monday** (or first session of the week):
- Memory file health check (existence, staleness, substance)
- State file health check (JSON validity, freshness)
- Protocol compliance check (quality gate evidence, preference capture, decision logging)
- Workspace hygiene check (no loose files, no stale data)

See `Protocols/enforcement.md` Mechanism 3 for full audit scope.

### Monthly Review
- Review all memory files for accuracy
- Review all protocols for relevance

## Enforcement Hierarchy
```
Every Message  →  Input Processing Discipline (Mechanism 2)
Every Change   →  Dual-Write Rule (Mechanism 4)
Every Session  →  Session Quality Gate (Mechanism 1)
Every Week     →  Weekly Audit (Mechanism 3)
```

Each layer catches what the layer below might miss. The weekly audit is the final backstop.
