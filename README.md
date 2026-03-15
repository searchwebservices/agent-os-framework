# Agent OS Framework

A reusable framework for building persistent, stateful AI agent operating systems with Claude Code.

Built by [Search Visionary Tech](https://searchwebservices.tech) — extracted from the production systems powering **SearchOS** (Jared) and **SovereignOS** (Gilfoyle).

## What This Is

An opinionated framework for running AI agents that:
- **Persist across sessions** — state files, memory systems, narrative continuity
- **Enforce quality** — mandatory quality gates, input meta-checks, weekly audits
- **Dual-write** — every change reflects in both workspace files and the database
- **Log everything** — full interaction history, decisions, corrections
- **Compound knowledge** — the agent gets smarter every session

## Quick Start

1. Copy `BOOTSTRAP.md` into your agent's workspace
2. Fill in the variables (agent name, domain, DB details, team)
3. Run the bootstrap prompt in a new Claude Code session
4. The agent will create its own state files, protocols, and memory structure

## Repository Structure

```
agent-os-framework/
  README.md                     <- You are here
  BOOTSTRAP.md                  <- The master bootstrap prompt template
  templates/
    CLAUDE.md                   <- Agent ops manual template
    soul.md                     <- Agent identity template
    shorttermmemory.md          <- Session state template
    protocols/
      session-protocol.md       <- Startup/during/shutdown sequences
      enforcement.md            <- 5 enforcement mechanisms
      input-routing.md          <- Input classification and routing
      agent-coordination.md     <- State management + agent dispatch
      learning-loop.md          <- Progressive knowledge accumulation
    state/
      current-task.json         <- Active task state schema
      context-snapshot.json     <- Domain context snapshot schema
      outbox.json               <- Cross-agent messaging schema
    memory/
      MEMORY.md                 <- Memory index template
  migrations/
    001_interaction_log.sql     <- Interaction logging table
    002_decisions.sql           <- Decision log table
    003_lab_sessions.sql        <- Session tracking table (optional)
  examples/
    searchos.md                 <- How SearchOS implements the framework
    sovereignos.md              <- How SovereignOS implements the framework
```

## Core Concepts

### Three-File State System
Machine-parseable JSON files that survive across sessions:
- **`current-task.json`** — What the agent is working on right now
- **`context-snapshot.json`** — Current state of the domain (refreshed daily)
- **`outbox.json`** — Cross-agent messages (for multi-agent setups)

### Memory Framework
Persistent markdown files indexed by `MEMORY.md`:
- Agent-specific memory files (domain knowledge, inventory, history)
- `bay-preferences.md` (or `{manager}-preferences.md`) — corrections and style guidance
- `decisions.md` — key decisions with rationale
- `shorttermmemory.md` — active session narrative

### Enforcement Framework
Five mandatory mechanisms — hard rules, not guidelines:

| Layer | Mechanism | Frequency |
|-------|-----------|-----------|
| 1 | Session Quality Gate | Every session close |
| 2 | Input Processing Discipline | Every message from manager |
| 3 | Weekly Audit | Every Monday |
| 4 | Dual-Write Rule | Every operational change |
| 5 | Interaction Log | Every exchange |

### Session Protocol
Structured startup/during/shutdown sequences:
- **Startup:** Load identity, recover state, check messages, greet manager
- **During:** Meta-check every input, dual-write, track state changes
- **Shutdown:** Quality gate checklist, persist all state, report to manager

## Production Instances

| Instance | Agent | Domain | Manager |
|----------|-------|--------|---------|
| **SearchOS** | Jared | Business operations (SVT) | Bay Purcell |
| **SovereignOS** | Gilfoyle | Hardware R&D lab (Sovereign Labs) | Bay Purcell |

## License

MIT
