-- Agent OS Framework: Interaction Log Table
-- Tracks every manager↔agent exchange for complete session history
-- Enable Realtime on this table for live dashboards

CREATE TABLE IF NOT EXISTS interaction_log (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  session_id TEXT NOT NULL,
  turn_number INTEGER NOT NULL,
  actor TEXT NOT NULL,                    -- manager name or agent name
  direction TEXT NOT NULL CHECK (direction IN ('input', 'output')),
  message_type TEXT NOT NULL DEFAULT 'message' CHECK (message_type IN ('message', 'tool_use', 'agent_dispatch', 'state_change', 'decision')),
  summary TEXT,                           -- concise description
  content TEXT,                           -- full text (manager inputs); concise for agent outputs
  tools_used TEXT[] DEFAULT '{}',         -- array of tool names used
  files_changed TEXT[] DEFAULT '{}',      -- array of file paths modified
  db_changes TEXT[] DEFAULT '{}',         -- array of DB operations performed
  decisions TEXT[] DEFAULT '{}',          -- array of decisions made
  memory_writes TEXT[] DEFAULT '{}',      -- array of memory files written to
  metadata JSONB DEFAULT '{}',            -- extensible metadata
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Indexes for common query patterns
CREATE INDEX IF NOT EXISTS idx_interaction_log_session ON interaction_log(session_id);
CREATE INDEX IF NOT EXISTS idx_interaction_log_actor ON interaction_log(actor);
CREATE INDEX IF NOT EXISTS idx_interaction_log_direction ON interaction_log(direction);
CREATE INDEX IF NOT EXISTS idx_interaction_log_created ON interaction_log(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_interaction_log_type ON interaction_log(message_type);

-- Full-text search on summary and content
CREATE INDEX IF NOT EXISTS idx_interaction_log_search ON interaction_log USING gin(to_tsvector('english', coalesce(summary, '') || ' ' || coalesce(content, '')));

-- Enable RLS (adjust policies per your auth model)
ALTER TABLE interaction_log ENABLE ROW LEVEL SECURITY;

-- Example policy: allow all for service role (agent uses service key)
CREATE POLICY "Service role full access" ON interaction_log
  FOR ALL
  USING (true)
  WITH CHECK (true);

COMMENT ON TABLE interaction_log IS 'Agent OS Framework: Complete record of every manager↔agent exchange';
