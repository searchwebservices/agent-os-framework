-- Agent OS Framework: Sessions Table (Optional)
-- Tracks agent sessions with summaries and quality gate results

CREATE TABLE IF NOT EXISTS agent_sessions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  session_id TEXT UNIQUE NOT NULL,        -- e.g., "session-010"
  agent_name TEXT NOT NULL,               -- which agent ran this session
  started_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  ended_at TIMESTAMPTZ,
  duration_minutes INTEGER,
  summary TEXT,                           -- what was accomplished
  quality_gate JSONB,                     -- quality gate checklist results
  tasks_completed TEXT[] DEFAULT '{}',
  tasks_blocked TEXT[] DEFAULT '{}',
  decisions_made TEXT[] DEFAULT '{}',
  memory_writes TEXT[] DEFAULT '{}',
  files_changed TEXT[] DEFAULT '{}',
  interaction_count INTEGER DEFAULT 0,    -- number of exchanges
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_sessions_agent ON agent_sessions(agent_name);
CREATE INDEX IF NOT EXISTS idx_sessions_started ON agent_sessions(started_at DESC);
CREATE INDEX IF NOT EXISTS idx_sessions_session_id ON agent_sessions(session_id);

ALTER TABLE agent_sessions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Service role full access" ON agent_sessions
  FOR ALL
  USING (true)
  WITH CHECK (true);

COMMENT ON TABLE agent_sessions IS 'Agent OS Framework: Session summaries and quality gate results';
