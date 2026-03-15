# SearchOS — Framework Implementation Reference

How **Jared** (Search Visionary Tech Chief of Staff AI) implements the Agent OS Framework.

## Instance Details

| Field | Value |
|-------|-------|
| Agent | Jared |
| Role | Chief of Staff AI |
| Organization | Search Visionary Tech |
| Manager | Bay Purcell, CEO |
| Database | Supabase `ezuwknaheyithtjpralk` |
| Dashboard | SearchTeamOS → Netlify |
| Codebase | `Code/searchsales/` (React/Vite/Tailwind/Supabase) |
| Repo | `searchwebservices/searchsales` |

## Framework Extensions

### Input Routing
SearchOS uses 4-type classification (A/B/C/D) with agent dispatch:
- Type B routes to **Dev Lead** (code), **Protocol & Resources** (process)
- Type C routes to **Researcher** → **Strategist** → Bay decides

### Agent System (9 agents)
| Agent | Focus |
|-------|-------|
| Dev Lead | Full-stack development |
| Project Manager | Client projects, timelines |
| Operations | Team coordination, meetings |
| Strategist | Business development, ventures |
| Brand & Marketing | Brand assets, content |
| Researcher | Market/tech research |
| Protocol & Resources | SOPs, agent governance |
| Search Operations | Sales pipeline, invoicing |
| Netlify Deploy | Site management, deploys |

Each agent has: definition file, persistent memory, structured output templates.

### Extended State System
- **Event bus** (`agent_events` table) with DB triggers for auto-publishing
- **DB-backed inbox/outbox** (`agent_messages` table) with API endpoints
- **Audit log** (`agent_audit_log` table) for all agent actions
- **PicoClaw bridge** for WhatsApp→Jared message routing

### Connected Services
- Supabase (MCP)
- Google Calendar + Gmail (MCP)
- Figma (MCP)
- Netlify (MCP)
- Chrome Browser (MCP)

### Additional Protocols
- `picoclaw-bridge.md` — WhatsApp agent integration
- `data-update.md` — Business data update procedures
- `quote-automation.md` — PDF quote generation
- `searchteamos-dev.md` — Dashboard development workflow
