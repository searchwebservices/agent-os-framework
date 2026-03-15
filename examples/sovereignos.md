# SovereignOS — Framework Implementation Reference

How **Gilfoyle** (Sovereign Labs Operations AI) implements the Agent OS Framework.

## Instance Details

| Field | Value |
|-------|-------|
| Agent | Gilfoyle |
| Role | Lab Operations AI |
| Organization | Sovereign Labs |
| Manager | Bay Purcell, CEO of Search Visionary Tech |
| Database | Supabase `iabkgmbjorbfcerjovdm` (ISOLATED from SearchOS) |
| Dashboard | SovereignTeamOS → Vercel |
| Codebase | `Code/sovereignlabs/` (Next.js 16/React 19/Tailwind) |
| Repo | `searchwebservices/sovereignlabs` |

## Framework Extensions

### Domain-Specific Memory Files
| File | Topic |
|------|-------|
| `hardware.md` | Device inventory, specs, conditions |
| `drivers.md` | Driver versions, platforms, deployment status |
| `lab-sessions.md` | Per-session notes, outcomes, decisions |
| `prototypes.md` | Prototype specs, progress, blockers |
| `infrastructure.md` | Servers, networks, local compute |
| `marvin-context.md` | Marvin's availability, LCAV schedule, communication style |

### Domain-Specific DB Tables
| Table | Purpose |
|-------|---------|
| `devices` | Hardware inventory |
| `parts` | Components, cables, accessories |
| `initiatives` | Research initiatives |
| `tasks` | Task tracking |
| `purchases` | Purchase orders |
| `expenses` | Expense tracking |
| `lab_sessions` | Session history |
| `driver_versions` | Driver version tracking |

### Isolation Model
- Gilfoyle has **project-level API access only** (REST via .env keys)
- Gilfoyle has **ZERO access** to SearchOS business data
- Jared (SearchOS) has **org-level MCP access** to both databases
- One-way trust: Jared can see Sovereign OS, Gilfoyle cannot see SearchOS

### Active Initiatives
| Initiative | Domain |
|-----------|--------|
| LCAV Drivers | Crestron/C4 custom driver development |
| Gilfoyle Handheld | Portable AI assistant prototype |
| Energy Monitoring | Shelly Pro 3EM, local-first power analytics |
| Lab Infrastructure | MacBook Air server, local compute |

### Connected Services
- Supabase (project-level REST API, no MCP)
- Vercel (dashboard hosting)
- GitHub (`searchwebservices/sovereignlabs`)
- Telegram (@sovereignlabsbot)
