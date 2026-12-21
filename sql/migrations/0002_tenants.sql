CREATE TABLE tenants (
    tenant_id text PRIMARY KEY,
    salon_name text NOT NULL,
    active boolean NOT NULL DEFAULT true,
    timezone text NOT NULL,
    page_id text UNIQUE,
    ig_id text UNIQUE,
    created_at timestamptz NOT NULL DEFAULT now()
);