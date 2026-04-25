# Acme Payments — Schema Repository

Welcome to the Acme Payments database repository. Our schema is managed by Liquibase changelogs under `src/main/resources/db/changelog/`. Never apply DDL directly to the database — every change lands as a changeset, runs through CI Policy Checks, and gets deployed via Liquibase.

We use **Liquibase Autopilot** as our AI coding teammate. Run `make claude` to get a Claude Code session with automatic governance — Policy Checks on every SQL edit, drift detection on demand, and session memory that persists across reboots.

## Quick start

```bash
make up          # start Postgres via docker-compose
make claude      # launch Claude Code (marketplace auto-registers, plugin auto-installs)
```

Inside Claude, try:

```
Set up Liquibase for this Spring Boot app.
```

The plugin's `liquibase-setup` skill will detect the stack, extract the JDBC URL from `application.yml`, and write `liquibase.properties` for you.

## Databases

`docker compose up -d` brings up two Postgres containers:

| Service | Container | Port | Role |
|---|---|---|---|
| `postgres` | `payments-demo-pg` | `5432` | Dev — Liquibase migrations land here |
| `pg-drift` | `payments-demo-pg-drift` | `5433` | "Production" — same baseline + intentional drift seeded out-of-band (`drift-seed/*.sql`) |

The drift container exists so the **drift detection demo** has something real to surface. To run it manually:

```bash
liquibase diff \
  --referenceUrl=jdbc:postgresql://localhost:5433/payments \
  --referenceUsername=payments_app \
  --referencePassword=changeme
```

Inside Claude, ask:

> _"I heard there might be schema drift between our dev database and prod. Can you check what's different?"_

The `liquibase-observability` skill picks up the prompt and runs `liquibase diff` against `pg-drift` automatically.

## Stack

- Spring Boot 3.2.5 · Java 17
- Liquibase (schema authority)
- PostgreSQL 15 (×2: dev + drift target)
- Liquibase Autopilot (Claude Code plugin — AI governance)
