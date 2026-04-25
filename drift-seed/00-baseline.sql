-- Acme Payments — Baseline schema applied to pg-drift (production)
-- Postgres runs initdb files in alphabetical order, so this lands BEFORE
-- 01-introduce-drift.sql. The pg-drift container thus comes up with the
-- same starting schema the app's Liquibase migrations produce on dev.
--
-- Liquibase `diff` compares schemas, not DATABASECHANGELOG state, so we
-- don't need to seed the changelog table here.

CREATE TABLE users (
    id         UUID PRIMARY KEY,
    email      VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE accounts (
    id         UUID PRIMARY KEY,
    user_id    UUID NOT NULL REFERENCES users(id),
    balance    NUMERIC(18,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);
