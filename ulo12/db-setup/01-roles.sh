#!/bin/bash
# Local database setup: runs once, when the Postgres container creates its data
# volume. It does what the platform does for every team in production:
#   - a database owner that is NOT a superuser (Flyway runs your migrations as it)
#   - the roles PostgREST uses, and which role may switch to which
#   - the secret used to sign JWT tokens, as database setting app.jwt_secret
# Your migrations only grant privileges to these roles; they never create roles.
set -euo pipefail

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" \
  -v db="$POSTGRES_DB" -v jwt_secret="$JWT_SECRET" \
  -v owner="$DB_OWNER" -v owner_password="$DB_OWNER_PASSWORD" \
  -v anon="$ROLE_ANONYMOUS" -v app_admin="$ROLE_APP_ADMIN" \
  -v authenticator="$PGRST_DB_USER" -v authenticator_password="$PGRST_DB_PASSWORD" <<'SQL'
-- Owner of the database; runs the migrations
CREATE ROLE :"owner" LOGIN PASSWORD :'owner_password';
ALTER DATABASE :"db" OWNER TO :"owner";

-- Role for unauthenticated API requests
CREATE ROLE :"anon" NOLOGIN;

-- Role for logged-in API users (used once authentication is activated)
CREATE ROLE :"app_admin" NOLOGIN;

-- Login role PostgREST connects with; it switches to one of the roles above per request
CREATE ROLE :"authenticator" LOGIN NOINHERIT PASSWORD :'authenticator_password';
GRANT :"anon", :"app_admin" TO :"authenticator";

-- Only the owner and PostgREST may connect to the database
REVOKE CONNECT ON DATABASE :"db" FROM PUBLIC;
GRANT CONNECT ON DATABASE :"db" TO :"owner", :"authenticator";

-- Secret for signing JWT tokens (same value as PostgREST's PGRST_JWT_SECRET)
ALTER DATABASE :"db" SET app.jwt_secret TO :'jwt_secret';
SQL
