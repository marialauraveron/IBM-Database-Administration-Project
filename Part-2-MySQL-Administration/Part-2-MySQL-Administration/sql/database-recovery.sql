-- Part 2: MySQL Administration
-- Database Recovery and Inspection

-- 1. Select the billing database
USE billing;

-- 2. List database tables
SHOW TABLES;

-- 3. Check the size of the billdata table
SELECT
    TABLE_NAME,
    ROUND((DATA_LENGTH + INDEX_LENGTH) / 1024, 2)
        AS total_size_kb
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'billing'
  AND TABLE_NAME = 'billdata';
