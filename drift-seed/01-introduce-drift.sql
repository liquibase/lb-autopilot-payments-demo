-- Acme Payments — Drift Seed (production-side)
-- Runs ONLY on the pg-drift container (the "production" database).
-- Introduces manual changes Liquibase does NOT know about, so
-- `liquibase diff` surfaces real drift during the demo.

-- The baseline (001-users.sql + 002-accounts.sql) ran on this container
-- via the application's Liquibase migration before this seed executes.
-- Seeds below mutate the resulting schema out-of-band.

-- DRIFT 1: Out-of-band table — someone (an SRE? a legacy script?) created
-- a notifications table directly against prod. No matching changeset.
CREATE TABLE IF NOT EXISTS notifications (
    id           UUID PRIMARY KEY,
    user_id      UUID,
    channel      VARCHAR(40),
    payload      JSONB,
    delivered_at TIMESTAMP
);

-- DRIFT 2: Out-of-band table — an audit_log table appeared in prod.
-- Common compliance retrofit, but not in source control.
CREATE TABLE IF NOT EXISTS audit_log (
    id           BIGSERIAL PRIMARY KEY,
    table_name   VARCHAR(100),
    action       VARCHAR(20),
    actor        VARCHAR(255),
    changed_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- DRIFT 3: Column type silently widened — accounts.balance went from
-- NUMERIC(18,2) to NUMERIC(20,4) directly against prod, presumably to
-- support FX precision. Not in any changeset.
ALTER TABLE accounts ALTER COLUMN balance TYPE NUMERIC(20,4);
