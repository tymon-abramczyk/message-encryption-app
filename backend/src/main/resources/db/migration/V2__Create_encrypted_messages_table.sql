-- V2__Create_encrypted_messages_table.sql
-- Second migration: Create the encrypted_messages table for storing encrypted user messages

CREATE TABLE IF NOT EXISTS encrypted_messages (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    encrypted_content TEXT NOT NULL,
    encryption_algorithm VARCHAR(50) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_encrypted_messages_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Create index on user_id for faster queries when fetching user's messages
CREATE INDEX IF NOT EXISTS idx_encrypted_messages_user_id ON encrypted_messages(user_id);

-- Create composite index on (user_id, created_at DESC) for optimized retrieval of user messages ordered by date
CREATE INDEX IF NOT EXISTS idx_encrypted_messages_user_created ON encrypted_messages(user_id, created_at DESC);

-- Add comments to document table purpose
COMMENT ON TABLE encrypted_messages IS 'Stores encrypted messages for each user. Foreign key ensures referential integrity.';
COMMENT ON COLUMN encrypted_messages.user_id IS 'Foreign key reference to the user who owns this message';
COMMENT ON COLUMN encrypted_messages.encrypted_content IS 'The encrypted message content (stored as TEXT to support various sizes)';
COMMENT ON COLUMN encrypted_messages.encryption_algorithm IS 'Algorithm used to encrypt the message (e.g., AES, RSA for extensibility)';
COMMENT ON COLUMN encrypted_messages.created_at IS 'Message creation timestamp (auto-set, used for message ordering)';
COMMENT ON CONSTRAINT fk_encrypted_messages_user ON encrypted_messages IS 'Cascading delete: removing a user removes all their messages';
