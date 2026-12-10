# ULO 1.2: FitPoint Venlo REST API

A relational database for the FitPoint Venlo case, exposed as a REST API by [PostgREST](https://postgrest.org/).

- [User stories](fitpoint-venlo-user-stories.md)
- [Test scenarios](fitpoint-venlo-test-scenarios.md)

## Architecture

```text
HTTP client ──REST──► PostgREST :3001 ──SQL──► PostgreSQL :5434
                                                   ▲
                                    Flyway ────────┘ runs migrations/ on start-up
```

Everything runs in Docker. The setup is based on the ULO 1.2 course template, without Swagger UI. The ports differ from the group project (5433/3000), so both stacks can run at the same time.

## Getting started

```bash
cp .env.example .env        # then replace every change_me_… value
docker compose up -d
curl http://localhost:3001/ # OpenAPI description of the API
```

The first start creates the database roles (`db-setup/01-roles.sh`) and then runs Flyway.

After changing an existing migration, rebuild the database from scratch:

```bash
docker compose down -v && docker compose up -d
```

To apply only new migration files to a running stack, run Flyway again. After DDL changes, end the script with `NOTIFY pgrst, 'reload schema';` so PostgREST picks them up:

```bash
docker compose run --rm flyway
```

## Database roles

| Role | Purpose |
|---|---|
| `postgres` | Superuser; only creates the database and roles |
| `fitpoint_owner` | Owns the database; Flyway runs migrations as this role |
| `postgrest_authenticator` | PostgREST logs in with it, then switches to a role below per request |
| `web_anon` | Requests without a token |
| `fitpoint_admin` | Logged-in users (once authentication is added) |

Migrations never create roles; they only `GRANT` privileges. Refer to roles and the schema through placeholders: `${schema_fitpoint}`, `${role_anonymous}`, `${role_admin}`.

## Migrations to write

Add files to `migrations/` named `V<n>__<description>.sql` (two underscores). Never edit a migration that has already run; add a new one instead.

1. `V1__DDL.sql`: creates schema `${schema_fitpoint}` and the tables from the relational model.
2. `V2__constraints.sql`: adds the check constraints.
3. `V3__grants.sql`: grants `web_anon` and `fitpoint_admin` access to the schema and tables.
4. `V4__…`: seed data that matches the starting data in the test scenarios.

## Project structure

```text
ulo12/
├── compose.yml          # PostgreSQL, Flyway, PostgREST
├── .env.example         # Keys your local .env needs (the .env itself is not committed)
├── db-setup/
│   └── 01-roles.sh      # Creates the owner and PostgREST roles (first start only)
└── migrations/
    └── flyway.toml      # Flyway settings and shared placeholders
```
