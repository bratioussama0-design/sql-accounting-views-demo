-- Duplicates
SELECT tx_date, client_code, amount, COUNT(*) AS cnt
FROM demo_acct.transactions
GROUP BY tx_date, client_code, amount
HAVING COUNT(*) > 1;

-- Zero / negative amounts
SELECT *
FROM demo_acct.transactions
WHERE amount <= 0;

-- Raw vs posted total
SELECT
    SUM(amount) AS raw_total,
    SUM(CASE WHEN tx_status = 'Posted' THEN amount ELSE 0 END) AS posted_total
FROM demo_acct.transactions;
