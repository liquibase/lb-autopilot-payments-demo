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

## Stack

- Spring Boot 3.2.5 · Java 17
- Liquibase (schema authority)
- PostgreSQL 15
- Liquibase Autopilot (Claude Code plugin — AI governance)
