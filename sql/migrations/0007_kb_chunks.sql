CREATE TABLE kb_chunks (
    chunk_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id text NOT NULL REFERENCES tenants (tenant_id),
    title text NOT NULL,
    content text NOT NULL,
    embedding vector(1536) NOT NULL,
    created_at timestamp NOT NULL DEFAULT now(),
    UNIQUE (tenant_id, title)
);