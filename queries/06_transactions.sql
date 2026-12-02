-- Transactions and isolation levels

USE hcl_sql_assessment3;

-- Set initial balances
UPDATE Account SET Balance = 20000.00 WHERE Account_ID = 'A';
UPDATE Account SET Balance = 10000.00 WHERE Account_ID = 'B';

-- Check balances
SELECT * FROM Account ORDER BY Account_ID;

-- Transfer 5000 from A to B with COMMIT
START TRANSACTION;

UPDATE Account
SET Balance = Balance - 5000.00
WHERE Account_ID = 'A' AND Balance >= 5000.00;

UPDATE Account
SET Balance = Balance + 5000.00
WHERE Account_ID = 'B';

COMMIT;

-- Verify committed balances
SELECT * FROM Account ORDER BY Account_ID;

-- Rollback demonstration
START TRANSACTION;

UPDATE Account
SET Balance = Balance - 4000.00
WHERE Account_ID = 'A';

-- Check uncommitted balance
SELECT Account_ID, Balance AS Uncommitted_Balance
FROM Account
ORDER BY Account_ID;

-- Undo transaction changes
ROLLBACK;

-- Verify restored balances
SELECT Account_ID, Balance AS Restored_Balance
FROM Account
ORDER BY Account_ID;

-- Check default isolation level
SELECT @@transaction_isolation AS Default_Isolation_Level;

-- Switch to READ COMMITTED
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT @@transaction_isolation AS Current_Isolation_Level;

-- Switch to SERIALIZABLE
SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;
SELECT @@transaction_isolation AS Current_Isolation_Level;

-- Restore REPEATABLE READ
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SELECT @@transaction_isolation AS Restored_Isolation_Level;
