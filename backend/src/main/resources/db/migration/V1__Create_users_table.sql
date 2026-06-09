-- V1__Create_users_table.sql
-- Initial migration: Create the users table for authentication and user management

CREATE TABLE IF NOT EXISTS users (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    logged_in_at TIMESTAMP
);

-- Create index on email for faster lookups during login and registration
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);

-- Add comment to document table purpose
COMMENT ON TABLE users IS 'Stores user account information for authentication and authorization';
COMMENT ON COLUMN users.email IS 'User email address (unique, used as login identifier)';
COMMENT ON COLUMN users.password_hash IS 'BCrypt-hashed password (never store plain passwords)';
COMMENT ON COLUMN users.created_at IS 'Account creation timestamp (auto-set)';
COMMENT ON COLUMN users.logged_in_at IS 'Last login timestamp (updated on each login)';
