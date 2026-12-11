/*=========================================
    TRANSACTIONS IN SQL SERVER
    BEGIN TRANSACTION
    COMMIT
    ROLLBACK
=========================================*/

-- Create Table
CREATE TABLE BankAccounts
(
    AccountID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    Balance DECIMAL(10,2)
);

-- Insert Data
INSERT INTO BankAccounts
VALUES
(1, 'Rahul', 10000),
(2, 'Priya', 5000);

---------------------------------------------------
-- View Initial Data
---------------------------------------------------
SELECT * FROM BankAccounts;

---------------------------------------------------
-- BEGIN TRANSACTION + COMMIT
---------------------------------------------------
BEGIN TRANSACTION;

UPDATE BankAccounts
SET Balance = Balance - 1000
WHERE AccountID = 1;

UPDATE BankAccounts
SET Balance = Balance + 1000
WHERE AccountID = 2;

COMMIT;

---------------------------------------------------
-- Data After COMMIT
---------------------------------------------------
SELECT * FROM BankAccounts;

---------------------------------------------------
-- BEGIN TRANSACTION + ROLLBACK
---------------------------------------------------
BEGIN TRANSACTION;

UPDATE BankAccounts
SET Balance = Balance - 500
WHERE AccountID = 1;

UPDATE BankAccounts
SET Balance = Balance + 500
WHERE AccountID = 2;

ROLLBACK;

---------------------------------------------------
-- Data After ROLLBACK
---------------------------------------------------
SELECT * FROM BankAccounts;