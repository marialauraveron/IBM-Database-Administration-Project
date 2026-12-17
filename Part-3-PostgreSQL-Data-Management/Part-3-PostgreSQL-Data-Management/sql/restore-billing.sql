-- Part 3: PostgreSQL Data Management
-- Billing Data Restoration

-- 1. Verify the number of imported records
SELECT COUNT(*)
FROM billing;

-- 2. Preview the imported billing data
SELECT *
FROM billing
LIMIT 10;
