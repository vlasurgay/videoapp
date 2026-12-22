DO $$
BEGIN
    IF NOT EXISTS (
       SELECT 1 FROM pg_roles WHERE rolname = 'videoapp'
    ) THEN
       CREATE ROLE videoapp LOGIN;
    END IF;

    IF EXISTS (
       SELECT 1 FROM pg_roles WHERE rolname = 'rds_iam'
    ) THEN
       GRANT rds_iam TO videoapp;
    END IF;
END
$$;

GRANT CONNECT ON DATABASE videoapp TO videoapp;
GRANT USAGE ON SCHEMA public TO videoapp;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO videoapp;
GRANT USAGE, SELECTON ALL SEQUENCES IN SCHEMA public TO videoapp;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
      GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO videoapp;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
      GRANT USAGE, SELECT ON SEQUENCES TO videoapp;