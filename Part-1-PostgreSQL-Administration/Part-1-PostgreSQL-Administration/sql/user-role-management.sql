-- Part 1: PostgreSQL Administration
-- User and Role Management

-- 1. Check maximum server connections
SHOW max_connections;

-- 2. Create backup operator user
CREATE USER backup_operator;

-- 3. Create backup role
CREATE ROLE backup;

-- 4. Grant database connection privilege
GRANT CONNECT ON DATABASE tolldata TO backup;

-- 5. Grant SELECT privileges on all tables
-- in the toll schema
GRANT SELECT ON ALL TABLES IN SCHEMA toll TO backup;

-- 6. Grant backup role to backup operator
GRANT backup TO backup_operator;
