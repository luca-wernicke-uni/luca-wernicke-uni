-- ============================================================
-- Gym Management System - API access
-- ============================================================
-- PostgREST switches to one of these roles per request:
--   ${role_anonymous}: requests without a token
--   ${role_admin}:     logged-in users (once authentication is added)
--
-- Authentication is not built yet, so for now the anonymous role
-- may read and change every table. Narrow this down per role
-- (US-02) in a later migration once logins exist.

GRANT USAGE ON SCHEMA ${schema_fitpoint} TO ${role_anonymous}, ${role_admin};

GRANT SELECT, INSERT, UPDATE, DELETE
    ON ALL TABLES IN SCHEMA ${schema_fitpoint}
    TO ${role_anonymous}, ${role_admin};

-- Needed to insert rows into tables with an identity column
GRANT USAGE ON ALL SEQUENCES IN SCHEMA ${schema_fitpoint}
    TO ${role_anonymous}, ${role_admin};

-- Tell PostgREST to reload its schema cache
NOTIFY pgrst, 'reload schema';
