-- Part 3: PostgreSQL Data Management
-- Indexing and Query Performance

-- 1. Baseline query
SELECT *
FROM billing
WHERE billedamount = 19929;

-- 2. Create an index on billedamount
CREATE INDEX billingamount
ON billing(billedamount);

-- 3. Execute the query again after indexing
SELECT *
FROM billing
WHERE billedamount = 19929;

-- 4. Analyze the query execution plan
EXPLAIN ANALYZE
SELECT *
FROM billing
WHERE billedamount = 19929;
