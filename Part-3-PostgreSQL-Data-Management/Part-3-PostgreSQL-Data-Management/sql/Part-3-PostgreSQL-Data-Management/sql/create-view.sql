-- Part 3: PostgreSQL Data Management
-- SQL View Creation

-- Create a view with selected billing details
CREATE VIEW basicbilldetails AS
SELECT
    customerid,
    month,
    billedamount
FROM billing;

-- Retrieve records from the view
SELECT *
FROM basicbilldetails
LIMIT 10;
