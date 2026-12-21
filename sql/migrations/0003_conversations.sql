CREATE TABLE conversations (
    conversation_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id text NOT NULL REFERENCES tenants (tenant_id),
    platform text NOT NULL CHECK (platform IN ('messenger', 'instagram')),
    psid text NOT NULL,
    state text NOT NULL DEFAULT 'bot' CHECK (state IN ('bot', 'human', 'blocked')),
    stage text NOT NULL DEFAULT 'new' CHECK (stage IN ('new', 'quoted', 'details_collected', 'reserved', 'confirmed', 'completed', 'lost')),
    name text,
    created_at timestamptz NOT NULL DEFAULT now(),
    update_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (tenant_id, platform, psid)
);