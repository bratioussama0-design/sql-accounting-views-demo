-- 1. Database
IF DB_ID('AccountingDemoDB') IS NULL
    CREATE DATABASE AccountingDemoDB;
GO

USE AccountingDemoDB;
GO

-- 2. Schema (DDL)
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'demo_acct')
    EXEC('CREATE SCHEMA demo_acct');
GO

-- 3. Table (DDL)
IF OBJECT_ID('demo_acct.transactions', 'U') IS NOT NULL
    DROP TABLE demo_acct.transactions;
GO

CREATE TABLE demo_acct.transactions (
    tx_id       INT PRIMARY KEY,
    tx_date     DATE NOT NULL,
    client_code VARCHAR(20) NOT NULL,
    amount      DECIMAL(12,2) NOT NULL,
    tx_status   VARCHAR(20) NOT NULL
);
GO

-- 4. Synthetic demo data
INSERT INTO demo_acct.transactions (tx_id, tx_date, client_code, amount, tx_status) VALUES
    (1, '2026-10-05', 'CL_01', 1200.00, 'Posted'),
    (2, '2026-10-19', 'CL_01',  850.00, 'Posted'),
    (3, '2026-11-03', 'CL_02', 2400.00, 'Posted'),
    (4, '2026-11-18', 'CL_02',  400.00, 'Refunded'),
    (5, '2026-12-02', 'CL_01', 3100.00, 'Posted'),
    (6, '2026-12-10', 'CL_03',  250.00, 'Pending');
GO

-- 5. View 1: Monthly revenue summary
CREATE OR ALTER VIEW demo_acct.vw_monthly_revenue AS
SELECT
    CONVERT(CHAR(7), tx_date, 120) AS year_month,
    COUNT(*) AS total_rows,
    SUM(CASE WHEN tx_status = 'Posted' THEN amount ELSE 0 END) AS posted_revenue
FROM demo_acct.transactions
GROUP BY CONVERT(CHAR(7), tx_date, 120);
GO

-- 6. View 2: Exceptions / review queue
CREATE OR ALTER VIEW demo_acct.vw_exceptions AS
SELECT
    tx_id,
    tx_date,
    client_code,
    tx_status,
    amount
FROM demo_acct.transactions
WHERE tx_status <> 'Posted';
GO

-- 7. Checks
SELECT * FROM demo_acct.transactions ORDER BY tx_id;
SELECT * FROM demo_acct.vw_monthly_revenue ORDER BY year_month;
SELECT * FROM demo_acct.vw_exceptions ORDER BY tx_date;
