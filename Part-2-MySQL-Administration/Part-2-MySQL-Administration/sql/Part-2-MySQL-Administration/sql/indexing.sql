-- Part 2: MySQL Administration
-- Indexing and Query Performance

-- 1. Baseline query
SELECT *
FROM billdata
WHERE billedamount > 19999;

-- 2. Create an index on billedamount
CREATE INDEX idx_billdata_billedamount
ON billdata(billedamount);

-- 3. Execute the query again after indexing
SELECT *
FROM billdata
WHERE billedamount > 19999;

-- 4. Check supported storage engines
SHOW ENGINES;

-- 5. Inspect the storage engine of billdata
SHOW TABLE STATUS
FROM billing
LIKE 'billdata';
