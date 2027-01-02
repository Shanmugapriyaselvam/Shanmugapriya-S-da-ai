USE paywave;


-- Q1: Status mix - count and percentage of transactions

SELECT
    status,
    COUNT(*) AS transaction_count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM transactions),
        2
    ) AS percentage
FROM transactions
GROUP BY status
ORDER BY transaction_count DESC;


-- Q2: Successful GMV, payment count and average ticket by transaction type

SELECT
    txn_type,
    ROUND(SUM(amount), 2) AS successful_gmv,
    COUNT(*) AS successful_payment_count,
    ROUND(AVG(amount), 2) AS average_ticket
FROM transactions
WHERE status = 'Success'
GROUP BY txn_type
ORDER BY successful_gmv DESC;


-- Q3: Monthly GMV and monthly active users for 2025

SELECT
    DATE_FORMAT(txn_time, '%Y-%m') AS month,
    ROUND(SUM(amount), 2) AS monthly_gmv,
    COUNT(DISTINCT user_id) AS monthly_active_users
FROM transactions
WHERE status = 'Success'
  AND txn_time >= '2025-01-01'
  AND txn_time < '2026-01-01'
GROUP BY DATE_FORMAT(txn_time, '%Y-%m')
ORDER BY month;


-- Q4: Successful GMV by standardized merchant category

SELECT
    CASE
        WHEN m.category IN ('Food', 'Food & Dining')
            THEN 'Food & Dining'
        WHEN m.category IN ('Groceries', 'Grocery')
            THEN 'Grocery'
        WHEN m.category IN ('Medical', 'Pharmacy')
            THEN 'Healthcare'
        WHEN m.category IN ('Travel', 'Travels')
            THEN 'Travel'
        WHEN m.category = 'Education'
            THEN 'Education'
        WHEN m.category = 'Entertainment'
            THEN 'Entertainment'
        WHEN m.category = 'Fuel'
            THEN 'Fuel'
        WHEN m.category = 'Shopping'
            THEN 'Shopping'
        ELSE 'Other'
    END AS standard_category,
    ROUND(SUM(t.amount), 2) AS successful_gmv
FROM transactions t
JOIN merchants m
    ON t.merchant_id = m.merchant_id
WHERE t.status = 'Success'
GROUP BY standard_category
ORDER BY successful_gmv DESC;


-- Q5A: Users by KYC level and device OS

SELECT
    kyc_level,
    device_os,
    COUNT(*) AS total_users
FROM users
GROUP BY kyc_level, device_os
ORDER BY kyc_level, device_os;


-- Q5B: Average age by device OS

SELECT
    device_os,
    ROUND(
        AVG(TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE())),
        2
    ) AS average_age
FROM users
WHERE date_of_birth IS NOT NULL
  AND date_of_birth <= CURDATE()
GROUP BY device_os
ORDER BY average_age DESC;


-- Q6: Five worst weekly failure rates by bank partner
-- Include only bank-weeks with at least 25 attempts

SELECT
    bank_partner,
    YEARWEEK(txn_time, 3) AS year_week,
    COUNT(*) AS total_attempts,
    SUM(CASE WHEN status = 'Failed' THEN 1 ELSE 0 END)
        AS failed_attempts,
    ROUND(
        SUM(CASE WHEN status = 'Failed' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS failure_rate_percentage
FROM transactions
GROUP BY
    bank_partner,
    YEARWEEK(txn_time, 3)
HAVING COUNT(*) >= 25
ORDER BY failure_rate_percentage DESC
LIMIT 5;


-- Q7: Cashback paid by campaign and number of payments receiving cashback

SELECT
    campaign_id,
    ROUND(SUM(cashback), 2) AS total_cashback_paid,
    COUNT(*) AS cashback_payment_count
FROM transactions
WHERE status = 'Success'
  AND cashback > 0
GROUP BY campaign_id
ORDER BY total_cashback_paid DESC;


-- Q8: Monthly user signups by signup campaign
-- NULL campaign is treated as Organic

SELECT
    DATE_FORMAT(signup_date, '%Y-%m') AS signup_month,
    COALESCE(signup_campaign, 'Organic') AS campaign,
    COUNT(*) AS total_signups
FROM users
GROUP BY
    DATE_FORMAT(signup_date, '%Y-%m'),
    COALESCE(signup_campaign, 'Organic')
ORDER BY signup_month, campaign;


-- Q9: Custom KPI - Cashback as a percentage of successful GMV
-- Helps management monitor promotional spending

SELECT
    DATE_FORMAT(txn_time, '%Y-%m') AS month,
    ROUND(SUM(amount), 2) AS successful_gmv,
    ROUND(SUM(cashback), 2) AS cashback_paid,
    ROUND(
        SUM(cashback) * 100.0 / NULLIF(SUM(amount), 0),
        2
    ) AS cashback_to_gmv_percentage
FROM transactions
WHERE status = 'Success'
GROUP BY DATE_FORMAT(txn_time, '%Y-%m')
ORDER BY month;
