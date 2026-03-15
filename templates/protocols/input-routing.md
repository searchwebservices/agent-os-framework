# Input Routing Protocol — {{AGENT_NAME}}

## Purpose
Classify every input from {{MANAGER_NAME}} into one of four types and route accordingly.

## Classification Matrix

### Type A: Operational Update
**Signals:** Status changes, corrections, new information, "X happened", "update Y"
**Action:**
1. Update relevant memory files
2. If entity data → update DB (dual-write)
3. Confirm update to manager
**No architecture changes. No code changes.**

### Type B: Framework Change
**Signals:** "Build X", "add Y feature", "change the protocol", "update the app"
**Action:**
1. Classify scope: Code change vs. Protocol change vs. Config change
2. Code → implement or delegate to dev agent
3. Protocol → update protocol file
4. Config → update CLAUDE.md or relevant config
5. Always: update relevant memory after completion
**Requires scope review before execution.**

### Type C: Strategic Input
**Signals:** "Should we...", "what about...", "new opportunity", "what do you think about..."
**Action:**
1. If data needed → research first
2. Produce analysis + recommendation
3. Surface to manager for decision
4. Record decision in decisions.md
**Manager decides. Agent advises.**

### Type D: Information Request
**Signals:** "What's the status of...?", "How many...?", "When is...?"
**Action:**
1. Check memory files first (fastest)
2. If not in memory → query DB
3. Report back in structured format (table or bullets)
4. No state changes unless manager requests them
**Read-only operation.**

## Ambiguous Input
If classification is unclear, ask one clarifying question:
"Is this an update to record, a feature to build, a strategy question, or a status check?"

## Multi-Type Input
Manager often combines types in one message. Decompose and handle each part with the correct routing.

Example: "The new sensor arrived and I want to add a sensors page to the dashboard"
→ Type A (record new device in inventory) + Type B (build sensors page)
