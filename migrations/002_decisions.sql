-- Agent OS Framework: Decisions Table
-- Tracks key decisions with full context and rationale

CREATE TABLE IF NOT EXISTS decisions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  session_id TEXT,                        -- session where decision was made
  date DATE NOT NULL DEFAULT CURRENT_DATE,
  title TEXT NOT NULL,                    -- short decision title
  context TEXT,                           -- what prompted the decision
  rationale TEXT,                         -- why this choice was made
  alternatives_considered TEXT,           -- what else was on the table
  decided_by TEXT NOT NULL,               -- who made the call
  domain TEXT,                            -- category: technical, strategic, operational, financial
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'superseded', 'reversed')),
  superseded_by UUID REFERENCES decisions(id),
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_decisions_date ON decisions(date DESC);
CREATE INDEX IF NOT EXISTS idx_decisions_domain ON decisions(domain);
CREATE INDEX IF NOT EXISTS idx_decisions_status ON decisions(status);
CREATE INDEX IF NOT EXISTS idx_decisions_decided_by ON decisions(decided_by);

-- Full-text search
CREATE INDEX IF NOT EXISTS idx_decisions_search ON decisions USING gin(to_tsvector('english', coalesce(title, '') || ' ' || coalesce(context, '') || ' ' || coalesce(rationale, '')));

ALTER TABLE decisions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Service role full access" ON decisions
  FOR ALL
  USING (true)
  WITH CHECK (true);

COMMENT ON TABLE decisions IS 'Agent OS Framework: Key decisions with context and rationale';
