```sql
USE paywave;

-- 1. WHERE: Transactions above ₹5,000
SELECT *
FROM transactions
WHERE amount > 5000;


-- 2. WHERE: Transactions with cashback
SELECT *
FROM transactions
WHERE cashback > 0;


-- 3. WHERE: Transactions between ₹1,000 and ₹5,000
SELECT *
FROM transactions
WHERE amount BETWEEN 1000 AND 5000;


-- 4. WHERE: Refunds above ₹500
SELECT *
FROM refunds
WHERE refund_amount > 500;


-- 5. ORDER BY + LIMIT: Top 10 highest transactions
SELECT *
FROM transactions
ORDER BY amount DESC
LIMIT 10;


-- 6. ORDER BY + LIMIT: Latest 10 transactions
SELECT *
FROM transactions
ORDER BY txn_time DESC
LIMIT 10;


-- 7. DISTINCT: Unique merchant cities
SELECT DISTINCT city
FROM merchants;


-- 8. DISTINCT: Unique bank partners
SELECT DISTINCT bank_partner
FROM transactions;


-- 9. CASE WHEN: Classify transactions by amount
SELECT
    txn_id,
    amount,
    CASE
        WHEN amount >= 10000 THEN 'High Value'
        WHEN amount >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS transaction_category
FROM transactions;


-- 10. DATE FUNCTION: Count transactions by year
SELECT
    YEAR(txn_time) AS transaction_year,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY YEAR(txn_time)
ORDER BY transaction_year;
```
