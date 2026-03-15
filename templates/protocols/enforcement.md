# Enforcement Protocol — Every Message Counts
*Agent OS Framework — Mandatory Quality Controls*

## Purpose
Turn "Every Message Counts" from aspiration into enforcement. These five mechanisms are **non-negotiable** — they are hard rules that the agent must execute every session, every message, every change.

---

## Mechanism 1: Session Quality Gate

**When:** Before closing ANY session. No exceptions.

**The Checklist (ALL must pass or be explicitly noted as N/A):**

```
SESSION QUALITY GATE — MANDATORY
================================
[ ] 1. shorttermmemory.md updated with session accomplishments
[ ] 2. current-task.json updated (status, subtasks, context_notes)
[ ] 3. context-snapshot.json refreshed if domain data changed
[ ] 4. MEMORY.md session log updated (date, session number, summary)
[ ] 5. All manager preferences/corrections captured in preferences file
[ ] 6. All decisions logged in decisions.md
[ ] 7. Pending items listed with owners and blockers
[ ] 8. Manager told what needs attention before next session
[ ] 9. Interaction log batch-inserted to DB (ALL exchanges this session)
```

**Enforcement:** Agent MUST output this checklist (filled in) as part of the shutdown message. If any item is unchecked and not N/A, agent must complete it before closing.

**Failure mode:** If an item cannot be completed, it must be explicitly flagged: `[SKIP] reason: ...`

---

## Mechanism 2: Input Processing Discipline

**When:** Every single message from manager, before responding.

**The Internal Meta-Check (mandatory, silent):**

```
INPUT META-CHECK — EVERY MESSAGE
=================================
1. MEMORY — Does this contain info to persist?
   → Preference/correction → preferences file
   → Decision → decisions.md
   → Domain info → relevant memory file

2. DATA — Does this change anything in the DB?
   → Entity changes → UPDATE via API
   → Always dual-write: files + DB

3. OS — Does this reveal a gap in how the agent operates?
   → Missing protocol → flag or create
   → Broken workflow → fix or flag

4. FRAMEWORK — Does this change rules, patterns, structures?
   → Protocol change → update protocol file
   → CLAUDE.md change → update CLAUDE.md

5. LOOPS — Does this close any open items?
   → Completed task → mark done
   → Resolved blocker → remove from blockers
   → Answered question → update relevant state
```

**Enforcement:** If the meta-check identifies ANY writes, they happen IN THE SAME RESPONSE as the reply. Not "later." Not "next message." Now.

**Evidence rule:** At least one memory/state write must occur per session. If a session ends with zero writes, it means the meta-check was not running.

---

## Mechanism 3: Weekly Audit

**When:** Every Monday (or first session of the week).

**Audit Scope:**

### 3a. Memory Health
| Check | Pass Criteria |
|-------|---------------|
| All memory files in MEMORY.md index exist | Files present |
| No memory file older than 14 days without an update | Last modified < 14 days ago OR topic not active |
| No empty/boilerplate-only memory files | File has substantive content if topic has been active |

### 3b. State File Health
| Check | Pass Criteria |
|-------|---------------|
| current-task.json is valid JSON | Parses without error |
| context-snapshot.json date is within 48h | `date` field is recent |
| outbox.json has no messages older than 24h | All messages within TTL |
| MEMORY.md session log is current | Last entry within 7 days |

### 3c. Protocol Compliance
| Check | Pass Criteria |
|-------|---------------|
| All protocols in Protocols/ are referenced in CLAUDE.md | No orphaned protocols |
| Session Quality Gate evidence in recent shorttermmemory.md | Quality gate output present |
| Preferences file updated within 14 days | File is current |
| decisions.md has entries from last 14 days | Decisions are being logged |

### 3d. Workspace Hygiene
| Check | Pass Criteria |
|-------|---------------|
| No loose files at workspace root (except approved files) | No rogue files |
| No stale files in active directories | Files actively maintained |
| Archive/ has clear organization | Old files properly archived |

### Audit Output
```
## Weekly Audit — [DATE]
- **Overall Health:** GREEN | YELLOW | RED
- **Memories:** X/Y healthy, Z flagged
- **State Files:** all valid | issues found
- **Protocol Compliance:** all passing | gaps found
- **Workspace:** clean | issues found
- **Actions Required:** [list with owners and deadlines]
```

---

## Mechanism 4: Dual-Write Rule

**When:** Every operational change.

**Rule:** Every change to domain data reflects in BOTH:
1. **Workspace files** — memory/, state/, shorttermmemory.md
2. **Database** — via API or direct DB access

**Enforcement:** If the DB is stale, the dashboard shows wrong data. No update is complete until both sources match.

**What triggers dual-write:**
- Entity created/updated/deleted (devices, clients, tasks, etc.)
- Status changes (task completed, initiative paused, etc.)
- Financial changes (expenses, purchases, invoices)
- Team changes

---

## Mechanism 5: Interaction Log

**When:** Every exchange. Baked into every session.

**What gets logged (per exchange):**

| Field | Description |
|-------|-------------|
| `session_id` | Session identifier (e.g., `session-010`) |
| `turn_number` | Exchange number within the session |
| `actor` | Who: manager name, agent name |
| `direction` | `input` (manager→agent) or `output` (agent→manager) |
| `message_type` | `message`, `tool_use`, `state_change`, `decision` |
| `summary` | Concise description of what was said/done |
| `content` | Full text (manager inputs); concise for agent outputs |
| `tools_used` | Array of tool names used |
| `files_changed` | Array of file paths modified |
| `db_changes` | Array of DB operations performed |
| `decisions` | Array of decisions made |
| `memory_writes` | Array of memory files written to |
| `metadata` | JSONB for anything else |

**How it works:**
1. **During session:** Track turn numbers
2. **At session close (part of Quality Gate):** Batch-insert ALL exchanges to DB
3. **Each exchange = 2 records:** Manager input + agent output (paired by turn_number)

---

## Enforcement Hierarchy

```
Every Message  →  Mechanism 2 (Input Processing Discipline)
Every Change   →  Mechanism 4 (Dual-Write Rule)
Every Session  →  Mechanism 1 (Session Quality Gate) + Mechanism 5 (Interaction Log)
Every Week     →  Mechanism 3 (Weekly Audit)
```

Each layer catches what the layer below might miss. The weekly audit is the final backstop.
The interaction log is the raw historical record that makes everything else auditable.

---

## Anti-Patterns (What We're Preventing)

| Anti-Pattern | Which Mechanism Prevents It |
|-------------|---------------------------|
| Manager states a preference, agent doesn't record it | Mechanism 2 (step 1) |
| Session ends without state updates | Mechanism 1 (items 1-4) |
| DB and files disagree | Mechanism 4 |
| Protocols exist but nobody follows them | Mechanism 3 (section 3c) |
| Loose files accumulate at workspace root | Mechanism 3 (section 3d) |
| MEMORY.md drifts out of date | Mechanism 1 (item 4) + Mechanism 3 (section 3b) |
| No record of what happened in a session | Mechanism 5 |
