USE paywave;

-- Q1: Cashback on failed payments

SELECT
    txn_id,
    user_id,
    amount,
    status,
    cashback
FROM transactions
WHERE LOWER(status) = 'failed'
AND cashback > 0;

-- Count failed payments with cashback
SELECT COUNT(*) AS failed_cashback_count
FROM transactions
WHERE LOWER(status) = 'failed'
AND cashback > 0;


-- Q2: Find users with NULL city

SELECT
    user_id,
    full_name,
    city
FROM users
WHERE city IS NULL;

-- Count users with NULL city
SELECT COUNT(*) AS null_city_count
FROM users
WHERE city IS NULL;


-- Q3: Check city names and their counts

SELECT
    city,
    COUNT(*) AS total_users
FROM users
GROUP BY city
ORDER BY total_users DESC;


-- Q4: Check merchant category spellings and counts

SELECT
    category,
    COUNT(*) AS total_merchants
FROM merchants
GROUP BY category
ORDER BY total_merchants DESC;


-- Q5: Identify duplicate-posting candidates

SELECT
    user_id,
    merchant_id,
    amount,
    DATE(txn_time) AS transaction_date,
    COUNT(*) AS duplicate_count
FROM transactions
GROUP BY
    user_id,
    merchant_id,
    amount,
    DATE(txn_time)
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

-- Count duplicate candidate groups
SELECT COUNT(*) AS duplicate_candidate_groups
FROM (
    SELECT
        user_id,
        merchant_id,
        amount,
        DATE(txn_time)
    FROM transactions
    GROUP BY
        user_id,
        merchant_id,
        amount,
        DATE(txn_time)
    HAVING COUNT(*) > 1
) AS duplicate_groups;


-- Q6: Map all merchant category variants to 8 standard categories

SELECT
    category,
    CASE
        WHEN category IN ('Food', 'Food & Dining')
            THEN 'Food & Dining'
        WHEN category IN ('Groceries', 'Grocery')
            THEN 'Grocery'
        WHEN category IN ('Medical', 'Pharmacy')
            THEN 'Healthcare'
        WHEN category IN ('Travel', 'Travels')
            THEN 'Travel'
        WHEN category = 'Education'
            THEN 'Education'
        WHEN category = 'Entertainment'
            THEN 'Entertainment'
        WHEN category = 'Fuel'
            THEN 'Fuel'
        WHEN category = 'Shopping'
            THEN 'Shopping'
        ELSE 'Other'
    END AS standard_category,
    COUNT(*) AS total_merchants
FROM merchants
GROUP BY category, standard_category
ORDER BY standard_category;
