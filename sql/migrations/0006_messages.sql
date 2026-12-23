CREATE TABLE messages (
    message_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    conversation_id bigint NOT NULL REFERENCES conversations (conversation_id),
    role    text NOT NULL CHECK (role IN ('customer', 'bot', 'staff')),
    body text NOT NULL,
    created_at   timestamptz NOT NULL DEFAULT now()
);